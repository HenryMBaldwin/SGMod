//! Writes a gameplay effect class for an item as a cooked asset, with no Unreal install.

use std::collections::HashMap;
use std::io::Cursor;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use retoc::iostore_writer::IoStoreWriter;
use retoc::legacy_asset::{
    FLegacyPackageHeader, FMinimalName, FObjectImport, FPackageNameMap, FSerializedAssetBundle,
};
use retoc::logging::Log;
use retoc::version::EngineVersion;
use retoc::zen::FPackageIndex;
use retoc::{UEPath, build_verse_cell_store, zen_asset_conversion};
use serde::Deserialize;

use crate::project::Project;

const CONTENT_FILE: &str = "content.json";
/// Each of the game's attributes with the attribute set that has it, from tools/gen_attributes.py.
const ATTRIBUTES: &str = include_str!("../assets/attributes.tsv");
const SHARED_SET: &str = "NG_SharedAttributeSet";
const PLAYER_SET: &str = "NG_PlayerAttributeSet";
const CONTAINER_EXTENSIONS: [&str; 3] = ["utoc", "ucas", "pak"];

const TEMPLATE_HEADER: &[u8] = include_bytes!("../assets/effect.uasset");
const TEMPLATE_EXPORTS: &[u8] = include_bytes!("../assets/effect.uexp");
const CURVES_HEADER: &[u8] = include_bytes!("../assets/curves.uasset");
const PACKAGE_TAG: [u8; 4] = [0xc1, 0x83, 0x2a, 0x9e];

const CLASS_EXPORT_END: usize = 0x68;
const MAGNITUDE_START: usize = 0x96;
const VALUE_START: usize = 0x9b;
const VALUE_END: usize = 0x9f;
/// The end of the magnitude's empty curve reference, which follows its value.
const CURVE_END: usize = 0xa2;
const MODIFIER_END: usize = 0x14b;
const SUPER_IMPORT: usize = 3;
const SHARED_SET_IMPORT: usize = 4;

const ATTRIBUTE_NAME: usize = 1;
const CLASS_NAME: usize = 4;
const DEFAULTS_NAME: usize = 5;
const PACKAGE_NAME: usize = 6;
/// Names from here on are the template's imports, which export data never names.
const FIRST_IMPORT_NAME: usize = 7;

const ENGINE: EngineVersion = EngineVersion::UE5_7;
const MOUNT_POINT: &str = "../../../";

/// How a modifier's value combines with the attribute.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Operation {
    Add,
    Multiply,
    Override,
    MultiplyCompound,
    AddFinal,
}

impl Operation {
    fn byte(self) -> u8 {
        match self {
            Operation::Add => 0,
            Operation::Multiply => 1,
            Operation::Override => 3,
            Operation::MultiplyCompound => 4,
            Operation::AddFinal => 5,
        }
    }
}

/// One change an effect makes to an attribute of whoever has the item.
#[derive(Debug, Clone, PartialEq)]
pub struct Modifier {
    pub attribute: String,
    pub operation: Operation,
    pub value: Magnitude,
}

/// A modifier's number: one for every level of the item, one per level from level 1, or a share of an attribute.
#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(untagged)]
pub enum Magnitude {
    Fixed(f32),
    PerLevel(Vec<f32>),
    Scaled(Scaling),
}

/// A number that is `times` the attribute `of` of whoever has the item.
#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Scaling {
    pub of: String,
    pub times: f32,
}

impl From<f32> for Magnitude {
    fn from(value: f32) -> Self {
        Magnitude::Fixed(value)
    }
}

/// A cooked asset as its header file and exports file.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Asset {
    pub header: Vec<u8>,
    pub exports: Vec<u8>,
}

/// The game path of the effect class generated for `item` of `mod_name`.
pub fn class_path(mod_name: &str, item: &str) -> String {
    let package = package_path(mod_name, item);
    format!("{package}.{item}_Effect_C")
}

fn package_path(mod_name: &str, item: &str) -> String {
    format!("/Game/Mods/{mod_name}/Generated/{item}_Effect")
}

/// What an item's generated effect does to whoever has the item.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Effect {
    pub modifiers: Vec<Modifier>,
    /// Full paths of gameplay ability classes the effect grants, such as "/Game/A/GA_Dash.GA_Dash_C".
    pub abilities: Vec<String>,
    /// Gameplay tags the effect grants.
    pub tags: Vec<String>,
    /// Gameplay tags the effect itself carries.
    pub asset_tags: Vec<String>,
}

const ABILITIES_COMPONENT: &str = "AbilitiesGameplayEffectComponent";
const TAGS_COMPONENT: &str = "TargetTagsGameplayEffectComponent";
const ASSET_TAGS_COMPONENT: &str = "AssetTagsGameplayEffectComponent";
/// The tag every weapon effect of the game carries.
pub const WEAPON_EFFECT_TAG: &str = "Effect.Type.Weapon";
/// Where the magnitude's stat-scaling coefficient and its empty backing attribute sit after CURVE_END.
const COEFFICIENT_START: usize = 9;
const COEFFICIENT_END: usize = 13;
const BACKING_START: usize = 40;
const BACKING_END: usize = 55;
const ABILITIES_PACKAGE: &str = "/Script/GameplayAbilities";
const CLASS_IMPORT: usize = 2;
const DEFAULTS_TEMPLATE_IMPORT: usize = 5;
const CORE_PACKAGE_IMPORT: usize = 6;
/// RF_Public, RF_Transactional and RF_ArchetypeObject.
const COMPONENT_FLAGS: u32 = 0x29;
const CLASS_EXPORT: i32 = 1;
const DEFAULTS_EXPORT: i32 = 2;

/// A name as the engine stores it: without a trailing `_<number>`, and that number plus one, or zero.
fn split_number(name: &str) -> (&str, i32) {
    if let Some((base, digits)) = name.rsplit_once('_')
        && !digits.is_empty()
        && digits.bytes().all(|byte| byte.is_ascii_digit())
        && (digits == "0" || !digits.starts_with('0'))
        && let Ok(number) = digits.parse::<i32>()
    {
        return (base, number + 1);
    }
    (name, 0)
}

/// Builds the effect class `<item>_Effect_C` in its own package, and a curve table beside it when a modifier has a
/// number per level; each comes with its package path.
///
/// # Errors
///
/// Fails when the effect does nothing, the game has no attribute of a modifier's name, a list of numbers is empty,
/// or an ability is not a class path.
pub fn assets(mod_name: &str, item: &str, effect: &Effect) -> Result<Vec<(String, Asset)>> {
    let modifiers = &effect.modifiers;
    if modifiers.is_empty() && effect.abilities.is_empty() && effect.tags.is_empty() {
        bail!("the effect of {item} has no modifiers, abilities or tags");
    }
    let curves: Vec<&[f32]> = modifiers
        .iter()
        .filter_map(|modifier| match &modifier.value {
            Magnitude::PerLevel(values) => Some(values.as_slice()),
            Magnitude::Fixed(_) | Magnitude::Scaled(_) => None,
        })
        .collect();
    if curves.iter().any(|values| values.is_empty()) {
        bail!("the effect of {item} has a modifier with an empty list of numbers");
    }
    let mut attributes: Vec<&str> = Vec::new();
    let mut sets = Vec::new();
    for modifier in modifiers {
        let name = modifier.attribute.as_str();
        let Some(set) = attribute_set(name) else {
            bail!("the effect of {item} names {name:?}, which is not one of the game's attributes");
        };
        sets.push(set);
        if !attributes.contains(&name) {
            attributes.push(name);
        }
        if let Magnitude::Scaled(Scaling { of, .. }) = &modifier.value {
            if attribute_set(of).is_none() {
                bail!(
                    "the effect of {item} scales with {of:?}, which is not one of the game's attributes"
                );
            }
            if !attributes.contains(&of.as_str()) {
                attributes.push(of);
            }
        }
    }
    let mut abilities = Vec::new();
    for path in &effect.abilities {
        let split = path
            .rsplit_once('.')
            .filter(|(package, class)| package.starts_with('/') && !class.is_empty());
        let Some((package, class)) = split else {
            bail!(
                "the effect of {item} grants {path:?}, which is not a class path such as \"/Game/A/GA_Dash.GA_Dash_C\""
            );
        };
        abilities.push((package, class));
    }
    let mut tag_names: Vec<&str> = Vec::new();
    for tag in effect.tags.iter().chain(&effect.asset_tags) {
        let base = split_number(tag).0;
        if tag.is_empty() {
            bail!("the effect of {item} has an empty tag");
        }
        if !tag_names.contains(&base) {
            tag_names.push(base);
        }
    }

    let mut header = FLegacyPackageHeader::deserialize(
        &mut Cursor::new(TEMPLATE_HEADER),
        Some(ENGINE.package_file_version()),
    )
    .context("reading the effect template")?;

    // Names that export data uses come first: the template's, then the other attributes, the curve rows and the tags.
    let other_attributes = attributes.len().saturating_sub(1);
    let first_row_name = FIRST_IMPORT_NAME + other_attributes;
    let first_tag_name = first_row_name + curves.len();
    let added = other_attributes + curves.len() + tag_names.len();
    let package = package_path(mod_name, item);
    let mut names = header.name_map.copy_raw_names();
    if let Some(first) = attributes.first() {
        names[ATTRIBUTE_NAME] = first.to_string();
    }
    names[CLASS_NAME] = format!("{item}_Effect_C");
    names[DEFAULTS_NAME] = format!("Default__{item}_Effect_C");
    names[PACKAGE_NAME] = package.clone();
    let front = attributes
        .iter()
        .skip(1)
        .map(|attribute| attribute.to_string())
        .chain((0..curves.len()).map(row_name))
        .chain(tag_names.iter().map(|tag| tag.to_string()));
    for (offset, name) in front.enumerate() {
        names.insert(FIRST_IMPORT_NAME + offset, name);
    }
    header.name_map = FPackageNameMap::create_from_names(names);
    for import in &mut header.imports {
        for name in [
            &mut import.class_package,
            &mut import.class_name,
            &mut import.object_name,
        ] {
            if name.index as usize >= FIRST_IMPORT_NAME {
                name.index += added as i32;
            }
        }
    }
    header.summary.package_name = package.clone();
    header.summary.names_referenced_from_export_data_count += added as i32;
    let attribute_name = |attribute: &str| {
        let position = attributes
            .iter()
            .position(|name| *name == attribute)
            .unwrap_or(0);
        if position == 0 {
            ATTRIBUTE_NAME
        } else {
            FIRST_IMPORT_NAME + position - 1
        }
    };

    // Each import is added once and named by its index as export data writes it.
    let core = header.imports[CORE_PACKAGE_IMPORT].class_package;
    let package_class = header.imports[CORE_PACKAGE_IMPORT].class_name;
    let class_class = header.imports[CLASS_IMPORT].class_name;
    let import = |header: &mut FLegacyPackageHeader,
                  class_package: FMinimalName,
                  class_name: FMinimalName,
                  outer: i32,
                  name: &str| {
        let object_name = header.name_map.store(name);
        header.imports.push(FObjectImport {
            class_package,
            class_name,
            outer_index: FPackageIndex { index: outer },
            object_name,
            is_optional: false,
        });
        -(header.imports.len() as i32)
    };
    let shared_set = -(SHARED_SET_IMPORT as i32) - 1;
    let scales_with_player_set = modifiers.iter().any(|modifier| {
        matches!(&modifier.value, Magnitude::Scaled(scaling) if attribute_set(&scaling.of) == Some(PLAYER_SET))
    });
    let player_set = if sets.contains(&PLAYER_SET) || scales_with_player_set {
        let outer = header.imports[SHARED_SET_IMPORT].outer_index.index;
        import(&mut header, core, class_class, outer, PLAYER_SET)
    } else {
        0
    };
    let curves_package = format!("/Game/Mods/{mod_name}/Generated/{item}_Curves");
    let curves_import = if curves.is_empty() {
        0
    } else {
        let outer = import(&mut header, core, package_class, 0, &curves_package);
        let engine = header.name_map.store("/Script/Engine");
        let class = header.name_map.store("CurveTable");
        import(&mut header, engine, class, outer, &format!("{item}_Curves"))
    };
    let mut component_imports = Vec::new();
    let mut ability_imports = Vec::new();
    if !abilities.is_empty() || !tag_names.is_empty() {
        let library = import(&mut header, core, package_class, 0, ABILITIES_PACKAGE);
        let library_name = header.name_map.store(ABILITIES_PACKAGE);
        let component = |header: &mut FLegacyPackageHeader, name: &str| {
            let class = import(header, core, class_class, library, name);
            let class_name = header.name_map.store(name);
            let defaults = import(
                header,
                library_name,
                class_name,
                library,
                &format!("Default__{name}"),
            );
            (class, defaults)
        };
        if !abilities.is_empty() {
            component_imports.push((
                ABILITIES_COMPONENT,
                component(&mut header, ABILITIES_COMPONENT),
            ));
        }
        if !effect.tags.is_empty() {
            component_imports.push((TAGS_COMPONENT, component(&mut header, TAGS_COMPONENT)));
        }
        if !effect.asset_tags.is_empty() {
            component_imports.push((
                ASSET_TAGS_COMPONENT,
                component(&mut header, ASSET_TAGS_COMPONENT),
            ));
        }
        for (ability_package, class) in &abilities {
            let script = ability_package.starts_with("/Script/");
            let outer = import(&mut header, core, package_class, 0, ability_package);
            let (class_package, class_name) = if script {
                (core, class_class)
            } else {
                (
                    header.name_map.store("/Script/Engine"),
                    header.name_map.store("BlueprintGeneratedClass"),
                )
            };
            ability_imports.push(import(&mut header, class_package, class_name, outer, class));
        }
    }

    let mut exports = TEMPLATE_EXPORTS[..CLASS_EXPORT_END].to_vec();
    let has_components = !component_imports.is_empty();
    exports.extend(match (modifiers.is_empty(), has_components) {
        (false, false) => &[0x06, 0x03][..],
        (false, true) => &[0x06, 0x02, 0x1e, 0x03][..],
        (true, _) => &[0x25, 0x03][..],
    });
    if !modifiers.is_empty() {
        exports.extend((modifiers.len() as i32).to_le_bytes());
    }
    let mut row = 0;
    for (modifier, set) in modifiers.iter().zip(&sets) {
        let additive = modifier.operation == Operation::Add;
        let set_import = if *set == PLAYER_SET {
            player_set
        } else {
            shared_set
        };
        exports.extend(if additive {
            &[0x80, 0x0d, 0x02][..]
        } else {
            &[0x00, 0x0d][..]
        });
        exports.extend([0x00, 0x07]);
        exports.extend((modifier.attribute.len() as i32 + 1).to_le_bytes());
        exports.extend(modifier.attribute.bytes());
        exports.push(0);
        exports.extend(1i32.to_le_bytes());
        exports.extend((attribute_name(&modifier.attribute) as i32).to_le_bytes());
        exports.extend(0i32.to_le_bytes());
        exports.extend(set_import.to_le_bytes());
        exports.extend(set_import.to_le_bytes());
        if !additive {
            exports.push(modifier.operation.byte());
        }
        let tail = &TEMPLATE_EXPORTS[CURVE_END..MODIFIER_END];
        if let Magnitude::Scaled(Scaling { of, times }) = &modifier.value {
            let of_set = if attribute_set(of) == Some(PLAYER_SET) {
                player_set
            } else {
                shared_set
            };
            exports.extend([0x00, 0x0b, 0x01, 0x80, 0x07, 0x01]);
            exports.extend(&TEMPLATE_EXPORTS[VALUE_END..CURVE_END]);
            exports.extend(&tail[..COEFFICIENT_START]);
            exports.extend(times.to_le_bytes());
            exports.extend(&tail[COEFFICIENT_END..BACKING_START]);
            exports.extend([0x00, 0x07]);
            exports.extend((of.len() as i32 + 1).to_le_bytes());
            exports.extend(of.bytes());
            exports.push(0);
            exports.extend(1i32.to_le_bytes());
            exports.extend((attribute_name(of) as i32).to_le_bytes());
            exports.extend(0i32.to_le_bytes());
            exports.extend(of_set.to_le_bytes());
            exports.extend(of_set.to_le_bytes());
            exports.extend(&tail[BACKING_END..]);
            continue;
        }
        exports.extend(&TEMPLATE_EXPORTS[MAGNITUDE_START..VALUE_START]);
        match &modifier.value {
            Magnitude::Fixed(value) => {
                exports.extend(value.to_le_bytes());
                exports.extend(&TEMPLATE_EXPORTS[VALUE_END..CURVE_END]);
            }
            Magnitude::PerLevel(_) => {
                exports.extend(1f32.to_le_bytes());
                exports.extend([0x00, 0x05]);
                exports.extend(curves_import.to_le_bytes());
                exports.extend(((first_row_name + row) as i32).to_le_bytes());
                exports.extend(0i32.to_le_bytes());
                row += 1;
            }
            Magnitude::Scaled(_) => {}
        }
        exports.extend(tail);
    }
    if has_components {
        exports.extend((component_imports.len() as i32).to_le_bytes());
        for index in 0..component_imports.len() {
            exports.extend((DEFAULTS_EXPORT + 1 + index as i32).to_le_bytes());
        }
    }
    exports.extend([0; 4]);
    let defaults_end = exports.len();

    let mut component_ends = Vec::new();
    for (name, _) in &component_imports {
        if *name == ABILITIES_COMPONENT {
            exports.extend([0x00, 0x03]);
            exports.extend((ability_imports.len() as i32).to_le_bytes());
            for ability in &ability_imports {
                exports.extend([0x80, 0x09, 0x08]);
                exports.extend(ability.to_le_bytes());
                exports.extend([0x00, 0x07]);
                exports.extend(1f32.to_le_bytes());
                exports.extend([0x80, 0x05, 0x03, 0x80, 0x03, 0x01]);
                exports.extend((-1i32).to_le_bytes());
            }
        } else {
            let tags = if *name == TAGS_COMPONENT {
                &effect.tags
            } else {
                &effect.asset_tags
            };
            exports.extend([0x00, 0x03, 0x00, 0x05]);
            for _ in 0..2 {
                exports.extend((tags.len() as i32).to_le_bytes());
                for tag in tags {
                    let (base, number) = split_number(tag);
                    let position = tag_names.iter().position(|name| *name == base).unwrap_or(0);
                    exports.extend(((first_tag_name + position) as i32).to_le_bytes());
                    exports.extend(number.to_le_bytes());
                }
            }
        }
        exports.extend([0; 4]);
        component_ends.push(exports.len());
    }
    exports.extend(PACKAGE_TAG);

    // Per export: what must be serialized and created before it is serialized, then before it is created.
    let template_defaults = header.exports[1].clone();
    let mut dependencies: Vec<[Vec<i32>; 4]> = vec![
        [
            vec![-(SUPER_IMPORT as i32) - 1],
            vec![],
            vec![-(CLASS_IMPORT as i32) - 1, -1],
            vec![],
        ],
        [
            vec![],
            vec![],
            vec![CLASS_EXPORT, -(DEFAULTS_TEMPLATE_IMPORT as i32) - 1],
            vec![],
        ],
    ];
    if curves_import != 0 {
        dependencies[1][1].push(curves_import);
    }
    header.exports[0].serial_offset = 0;
    header.exports[0].serial_size = CLASS_EXPORT_END as i64;
    header.exports[1].serial_offset = CLASS_EXPORT_END as i64;
    header.exports[1].serial_size = (defaults_end - CLASS_EXPORT_END) as i64;
    let mut start = defaults_end;
    for (index, ((name, (class, defaults)), end)) in
        component_imports.iter().zip(&component_ends).enumerate()
    {
        dependencies[1][1].push(DEFAULTS_EXPORT + 1 + index as i32);
        let created_first = if *name == ABILITIES_COMPONENT {
            ability_imports.clone()
        } else {
            vec![]
        };
        dependencies.push([
            vec![DEFAULTS_EXPORT],
            created_first,
            vec![*class, *defaults],
            vec![DEFAULTS_EXPORT],
        ]);
        let mut export = template_defaults.clone();
        export.class_index = FPackageIndex { index: *class };
        export.super_index = FPackageIndex::create_null();
        export.template_index = FPackageIndex { index: *defaults };
        export.outer_index = FPackageIndex {
            index: DEFAULTS_EXPORT,
        };
        export.object_name = header.name_map.store(&format!("{name}_0"));
        export.object_flags = COMPONENT_FLAGS;
        export.serial_offset = start as i64;
        export.serial_size = (*end - start) as i64;
        header.exports.push(export);
        start = *end;
    }
    header.preload_dependencies.clear();
    for (export, lists) in header.exports.iter_mut().zip(&dependencies) {
        export.first_export_dependency_index = header.preload_dependencies.len() as i32;
        export.serialize_before_serialize_dependencies = lists[0].len() as i32;
        export.create_before_serialize_dependencies = lists[1].len() as i32;
        export.serialize_before_create_dependencies = lists[2].len() as i32;
        export.create_before_create_dependencies = lists[3].len() as i32;
        for index in lists.iter().flatten() {
            header
                .preload_dependencies
                .push(FPackageIndex { index: *index });
        }
    }

    let mut written = Cursor::new(Vec::new());
    header
        .serialize(&mut written, None, &Log::no_log())
        .context("writing the effect's header")?;
    let built_effect = Asset {
        header: written.into_inner(),
        exports,
    };
    let mut built = vec![(package, built_effect)];
    if !curves.is_empty() {
        let table = curve_table(&curves_package, item, &curves)?;
        built.push((curves_package, table));
    }
    Ok(built)
}

fn row_name(row: usize) -> String {
    format!("Row{row}")
}

/// A curve table with one row per list in `curves`, each a line through its numbers at levels 1, 2 and so on.
fn curve_table(package: &str, item: &str, curves: &[&[f32]]) -> Result<Asset> {
    const ROW_NAME: usize = 0;
    const TABLE_NAME: usize = 1;
    const TABLE_PACKAGE_NAME: usize = 2;
    const FIRST_TABLE_IMPORT_NAME: usize = 3;
    const RICH_CURVES: u8 = 2;

    let mut exports = vec![0x00, 0x01, 0, 0, 0, 0];
    exports.extend((curves.len() as i32).to_le_bytes());
    exports.push(RICH_CURVES);
    for (row, values) in curves.iter().enumerate() {
        let name = if row == 0 {
            ROW_NAME
        } else {
            FIRST_TABLE_IMPORT_NAME + row - 1
        };
        exports.extend((name as i32).to_le_bytes());
        exports.extend(0i32.to_le_bytes());
        exports.extend([0x00, 0x09]);
        exports.extend((values.len() as i32).to_le_bytes());
        for (index, value) in values.iter().enumerate() {
            exports.extend([0, 0, 0]);
            exports.extend((index as f32 + 1.0).to_le_bytes());
            exports.extend(value.to_le_bytes());
            exports.extend([0; 16]);
        }
        exports.extend(f32::MAX.to_le_bytes());
        exports.extend([0x04, 0x03]);
    }
    let table_end = exports.len();
    exports.extend(PACKAGE_TAG);

    let mut header = FLegacyPackageHeader::deserialize(
        &mut Cursor::new(CURVES_HEADER),
        Some(ENGINE.package_file_version()),
    )
    .context("reading the curve table template")?;
    let added = curves.len() - 1;
    let mut names = header.name_map.copy_raw_names();
    names[ROW_NAME] = row_name(0);
    names[TABLE_NAME] = format!("{item}_Curves");
    names[TABLE_PACKAGE_NAME] = package.to_string();
    for row in 1..curves.len() {
        names.insert(FIRST_TABLE_IMPORT_NAME + row - 1, row_name(row));
    }
    header.name_map = FPackageNameMap::create_from_names(names);
    for import in &mut header.imports {
        for name in [
            &mut import.class_package,
            &mut import.class_name,
            &mut import.object_name,
        ] {
            if name.index as usize >= FIRST_TABLE_IMPORT_NAME {
                name.index += added as i32;
            }
        }
    }
    header.summary.package_name = package.to_string();
    header.summary.names_referenced_from_export_data_count += added as i32;
    header.exports[0].serial_offset = 0;
    header.exports[0].serial_size = table_end as i64;
    let mut written = Cursor::new(Vec::new());
    header
        .serialize(&mut written, None, &Log::no_log())
        .context("writing the curve table's header")?;
    Ok(Asset {
        header: written.into_inner(),
        exports,
    })
}

fn attribute_set(attribute: &str) -> Option<&'static str> {
    ATTRIBUTES.lines().find_map(|line| {
        let (name, set) = line.split_once('\t')?;
        (name == attribute).then_some(if set == PLAYER_SET {
            PLAYER_SET
        } else {
            SHARED_SET
        })
    })
}

#[derive(Deserialize)]
struct Content {
    #[serde(default)]
    items: Vec<ContentItem>,
}

#[derive(Deserialize)]
struct ContentItem {
    id: String,
    kind: Option<String>,
    from: Option<String>,
    effect: Option<ContentEffect>,
    weapon: Option<ContentWeapon>,
}

#[derive(Deserialize)]
struct ContentWeapon {
    model: Option<crate::instance::ContentModel>,
}

impl ContentItem {
    fn is_weapon(&self) -> bool {
        let copied = self.from.as_deref().and_then(|from| from.split_once(':'));
        self.kind.as_deref() == Some("weapon") || copied.is_some_and(|(kind, _)| kind == "weapon")
    }
}

/// An item's effect in content.json: the path of a class the mod brings, or modifiers to generate one from.
#[derive(Deserialize)]
#[serde(untagged)]
enum ContentEffect {
    #[allow(dead_code)]
    Class(String),
    Declared(ContentDeclared),
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ContentDeclared {
    #[serde(default)]
    modifiers: Vec<ContentModifier>,
    #[serde(default)]
    abilities: Vec<String>,
    #[serde(default)]
    tags: Vec<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ContentModifier {
    attribute: String,
    add: Option<Magnitude>,
    multiply: Option<Magnitude>,
    multiply_compound: Option<Magnitude>,
    #[serde(rename = "override")]
    replace: Option<Magnitude>,
    add_final: Option<Magnitude>,
}

impl ContentModifier {
    fn modifier(&self, item: &str) -> Result<Modifier> {
        let given = [
            (Operation::Add, &self.add),
            (Operation::Multiply, &self.multiply),
            (Operation::MultiplyCompound, &self.multiply_compound),
            (Operation::Override, &self.replace),
            (Operation::AddFinal, &self.add_final),
        ];
        let mut values = given.iter().filter_map(|(operation, value)| {
            value.as_ref().map(|value| (*operation, value.clone()))
        });
        match (values.next(), values.next()) {
            (Some((operation, value)), None) => Ok(Modifier {
                attribute: self.attribute.clone(),
                operation,
                value,
            }),
            _ => bail!(
                "{item}: the modifier of {} needs one of add, multiply, multiply_compound, override and add_final",
                self.attribute
            ),
        }
    }
}

/// What generating a project's effects did.
#[derive(Debug, PartialEq, Eq)]
pub struct Generated {
    /// The container's .utoc, whether or not it changed.
    pub container: PathBuf,
    pub effects: usize,
    /// How many weapons got an instance class for a model of the mod's own.
    pub instances: usize,
    pub changed: bool,
}

/// The name of the container that holds the effects generated for `mod_name`, with no extension.
pub fn container_name(mod_name: &str) -> String {
    format!("{mod_name}_Generated_P")
}

/// Writes a gameplay effect class for each item in the project's content.json that declares modifiers, as one
/// container in paks/, and removes the container when no item does.
///
/// # Errors
///
/// Fails when content.json or a modifier in it is not valid, or a file cannot be written.
pub fn generate(project: &Project) -> Result<Generated> {
    let name = project.name();
    let container = project
        .paks_dir()
        .join(container_name(name))
        .with_extension("utoc");
    let content_path = project.root.join(CONTENT_FILE);
    let mut containers = Vec::new();
    let mut effects = 0;
    let mut instances = 0;
    if content_path.is_file() {
        let text = std::fs::read_to_string(&content_path)
            .with_context(|| format!("could not read {}", content_path.display()))?;
        let content: Content = serde_json::from_str(&text)
            .with_context(|| format!("{} is not valid content", content_path.display()))?;
        for item in &content.items {
            if let Some(ContentEffect::Declared(declared)) = &item.effect {
                let modifiers = declared
                    .modifiers
                    .iter()
                    .map(|modifier| modifier.modifier(&item.id))
                    .collect::<Result<Vec<_>>>()
                    .with_context(|| content_path.display().to_string())?;
                let effect = Effect {
                    modifiers,
                    abilities: declared.abilities.clone(),
                    tags: declared.tags.clone(),
                    asset_tags: if item.is_weapon() {
                        vec![WEAPON_EFFECT_TAG.to_string()]
                    } else {
                        vec![]
                    },
                };
                let built = assets(name, &item.id, &effect)
                    .with_context(|| content_path.display().to_string())?;
                effects += 1;
                containers.extend(built);
            }
            let model = item
                .weapon
                .as_ref()
                .and_then(|weapon| weapon.model.as_ref());
            if let Some(crate::instance::ContentModel::Own(model)) = model {
                let built = model
                    .stance(&item.id)
                    .and_then(|stance| {
                        crate::instance::asset(name, &item.id, &model.actor, &stance)
                    })
                    .with_context(|| content_path.display().to_string())?;
                instances += 1;
                containers.push(built);
            }
        }
    }
    let mut changed = false;
    if containers.is_empty() {
        for extension in CONTAINER_EXTENSIONS {
            let file = container.with_extension(extension);
            if file.is_file() {
                std::fs::remove_file(&file)
                    .with_context(|| format!("could not remove {}", file.display()))?;
                changed = true;
            }
        }
        return Ok(Generated {
            container,
            effects,
            instances,
            changed,
        });
    }
    let staging = tempfile::tempdir().context("could not create a temporary folder")?;
    let staged = staging
        .path()
        .join(container.file_name().unwrap_or_default());
    let copied = write_container(&staged, &containers).and_then(|()| {
        std::fs::create_dir_all(project.paks_dir())?;
        for extension in CONTAINER_EXTENSIONS {
            let bytes = std::fs::read(staged.with_extension(extension))?;
            let target = container.with_extension(extension);
            if std::fs::read(&target).ok().as_deref() != Some(bytes.as_slice()) {
                std::fs::write(&target, bytes)
                    .with_context(|| format!("could not write {}", target.display()))?;
                changed = true;
            }
        }
        Ok(())
    });
    copied?;
    Ok(Generated {
        container,
        effects,
        instances,
        changed,
    })
}

/// Writes `assets`, each with its package path, as the container `utoc` with its `.ucas` and `.pak` beside it.
///
/// # Errors
///
/// Fails when an asset does not convert or a file cannot be written.
pub fn write_container(utoc: &Path, assets: &[(String, Asset)]) -> Result<()> {
    let mount_point = UEPath::new(MOUNT_POINT);
    let header_version = ENGINE.container_header_version();
    let mut writer = IoStoreWriter::new(
        utoc,
        ENGINE.toc_version(),
        Some(header_version),
        mount_point.into(),
    )?;
    let log = Log::no_log();
    let cells = build_verse_cell_store(&Vec::new());
    for (package, asset) in assets {
        let relative = package
            .strip_prefix("/Game/")
            .with_context(|| format!("{package} is not under /Game"))?;
        let path = mount_point.join(format!("NinjaGarden/Content/{relative}.uasset"));
        let bundle = FSerializedAssetBundle {
            asset_file_buffer: asset.header.clone(),
            exports_file_buffer: asset.exports.clone(),
            bulk_data_buffer: None,
            optional_bulk_data_buffer: None,
            memory_mapped_bulk_data_buffer: None,
        };
        let mut converted = zen_asset_conversion::build_zen_asset(
            bundle,
            &HashMap::new(),
            &path,
            Some(ENGINE.package_file_version()),
            header_version,
            false,
            None,
            Some(cells.clone()),
            &log,
        )
        .with_context(|| format!("converting {package}"))?;
        converted.write(&mut writer)?;
    }
    writer.finalize()?;
    write_empty_pak(&utoc.with_extension("pak"))
}

/// Writes the pak with no files that the game needs beside a container to mount it.
///
/// # Errors
///
/// Fails when the file cannot be written.
pub fn write_empty_pak(pak: &Path) -> Result<()> {
    let file =
        std::fs::File::create(pak).with_context(|| format!("could not write {}", pak.display()))?;
    repak::PakBuilder::new()
        .writer(
            &mut std::io::BufWriter::new(file),
            repak::Version::V11,
            MOUNT_POINT.to_string(),
            None,
        )
        .write_index()?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn only(modifiers: &[Modifier]) -> Effect {
        Effect {
            modifiers: modifiers.to_vec(),
            ..Effect::default()
        }
    }

    fn asset(mod_name: &str, item: &str, modifiers: &[Modifier]) -> Result<Asset> {
        Ok(assets(mod_name, item, &only(modifiers))?.remove(0).1)
    }

    fn crit(operation: Operation) -> Modifier {
        Modifier {
            attribute: "CritChance".to_string(),
            operation,
            value: Magnitude::Fixed(7.0),
        }
    }

    #[test]
    fn exports_match_the_decoder_for_one_additive_modifier() {
        let built = asset("X", "GE_A", &[crit(Operation::Add)]).unwrap();
        assert_eq!(built.exports, TEMPLATE_EXPORTS);
    }

    #[test]
    fn exports_match_the_decoder_for_a_multiplier() {
        let built = asset("X", "GE_A", &[crit(Operation::Multiply)]).unwrap();
        assert_eq!(
            built.exports,
            include_bytes!("../tests/fixtures/effect_multiply.uexp")
        );
    }

    #[test]
    fn exports_match_the_decoder_for_two_modifiers() {
        let built = asset("X", "GE_A", &[crit(Operation::Add), crit(Operation::Add)]).unwrap();
        assert_eq!(
            built.exports,
            include_bytes!("../tests/fixtures/effect_two.uexp")
        );
    }

    #[test]
    fn header_names_the_package_class_and_each_attribute_once() {
        let modifiers = [
            crit(Operation::Add),
            Modifier {
                attribute: "MaxHealth".to_string(),
                operation: Operation::Multiply,
                value: Magnitude::Fixed(1.5),
            },
            crit(Operation::Override),
        ];
        let built = asset("MyMod", "Gale", &modifiers).unwrap();
        let header = FLegacyPackageHeader::deserialize(
            &mut Cursor::new(&built.header),
            Some(ENGINE.package_file_version()),
        )
        .unwrap();
        let names = header.name_map.copy_raw_names();
        assert_eq!(names[ATTRIBUTE_NAME], "CritChance");
        assert_eq!(names[CLASS_NAME], "Gale_Effect_C");
        assert_eq!(names[FIRST_IMPORT_NAME], "MaxHealth");
        assert_eq!(
            header.summary.package_name,
            "/Game/Mods/MyMod/Generated/Gale_Effect"
        );
        assert_eq!(header.summary.names_referenced_from_export_data_count, 8);
        let template = FLegacyPackageHeader::deserialize(
            &mut Cursor::new(TEMPLATE_HEADER),
            Some(ENGINE.package_file_version()),
        )
        .unwrap();
        for (import, original) in header.imports.iter().zip(&template.imports) {
            assert_eq!(
                header.name_map.get(import.object_name).unwrap(),
                template.name_map.get(original.object_name).unwrap()
            );
        }
        let exports_end = header.exports[1].serial_offset + header.exports[1].serial_size;
        assert_eq!(
            exports_end,
            (built.header.len() + built.exports.len() - 4) as i64
        );
    }

    #[test]
    fn refuses_an_effect_with_no_modifiers_or_an_attribute_the_game_lacks() {
        assert!(asset("MyMod", "Gale", &[]).is_err());
        let unknown = Modifier {
            attribute: "Charm".to_string(),
            operation: Operation::Add,
            value: Magnitude::Fixed(1.0),
        };
        let error = asset("MyMod", "Gale", &[unknown]).unwrap_err().to_string();
        assert!(
            error.contains("\"Charm\", which is not one of the game's attributes"),
            "{error}"
        );
    }

    #[test]
    fn a_player_attribute_imports_the_player_attribute_set() {
        let strength = Modifier {
            attribute: "Strength".to_string(),
            operation: Operation::Add,
            value: Magnitude::Fixed(2.0),
        };
        let built = asset("MyMod", "Might", &[crit(Operation::Add), strength]).unwrap();
        let header = FLegacyPackageHeader::deserialize(
            &mut Cursor::new(&built.header),
            Some(ENGINE.package_file_version()),
        )
        .unwrap();
        let last = header.imports.last().unwrap();
        assert_eq!(header.name_map.get(last.object_name).unwrap(), PLAYER_SET);
        let owner = (-(header.imports.len() as i32)).to_le_bytes();
        let found = built
            .exports
            .windows(8)
            .filter(|window| window[..4] == owner && window[4..] == owner)
            .count();
        assert_eq!(found, 1);
    }

    #[test]
    fn generate_writes_a_container_for_declared_effects_and_removes_it_when_none_are_left() {
        let parent = tempfile::tempdir().unwrap();
        let root = crate::new::create(parent.path(), "MyMod").unwrap();
        let project = Project::find(&root).unwrap();
        let content = project.root.join(CONTENT_FILE);
        std::fs::write(
            &content,
            r#"{ "items": [
                { "id": "Gale", "kind": "seed", "effect": { "modifiers": [
                    { "attribute": "CritChance", "add": 5 }, { "attribute": "MaxHealth", "multiply": 1.5 } ] } },
                { "id": "Own", "kind": "seed", "effect": "/Game/Mods/MyMod/GE_Own.GE_Own_C" },
                { "id": "Plain", "kind": "seed" } ] }"#,
        )
        .unwrap();
        let first = generate(&project).unwrap();
        assert_eq!((first.effects, first.changed), (1, true));
        assert_eq!(
            first.container,
            project.paks_dir().join("MyMod_Generated_P.utoc")
        );
        assert!(
            project
                .pak_files()
                .unwrap()
                .contains(&"MyMod_Generated_P.ucas".to_string())
        );
        let again = generate(&project).unwrap();
        assert_eq!((again.effects, again.changed), (1, false));

        let two_operations = r#"{ "items": [ { "id": "Gale", "kind": "seed", "effect": { "modifiers": [
            { "attribute": "CritChance", "add": 5, "multiply": 2 } ] } } ] }"#;
        std::fs::write(&content, two_operations).unwrap();
        let error = format!("{:#}", generate(&project).unwrap_err());
        assert!(
            error.contains("Gale: the modifier of CritChance needs one of add"),
            "{error}"
        );

        std::fs::write(
            &content,
            r#"{ "items": [ { "id": "Plain", "kind": "seed" } ] }"#,
        )
        .unwrap();
        let removed = generate(&project).unwrap();
        assert_eq!((removed.effects, removed.changed), (0, true));
        assert!(project.pak_files().unwrap().is_empty());
    }

    #[test]
    fn a_number_per_level_becomes_a_curve_table_the_effect_reads() {
        let levels = |attribute: &str, values: &[f32]| Modifier {
            attribute: attribute.to_string(),
            operation: Operation::Add,
            value: Magnitude::PerLevel(values.to_vec()),
        };
        let one = assets(
            "MyMod",
            "Gale",
            &only(&[levels("CritChance", &[0.04, 0.048])]),
        )
        .unwrap();
        assert_eq!(one[1].0, "/Game/Mods/MyMod/Generated/Gale_Curves");
        assert_eq!(
            one[1].1.exports,
            include_bytes!("../tests/fixtures/curves_one.uexp")
        );

        let modifiers = [
            levels("AttackSpeedMultiplier", &[0.04, 0.044]),
            crit(Operation::Add),
            levels("EnergyCostMultiplier", &[0.96, 0.956]),
        ];
        let two = assets("MyMod", "Gale", &only(&modifiers)).unwrap();
        let mut expected = include_bytes!("../tests/fixtures/curves_two.uexp").to_vec();
        expected[0x55] = 3;
        assert_eq!(two[1].1.exports, expected);

        let version = Some(ENGINE.package_file_version());
        let effect =
            FLegacyPackageHeader::deserialize(&mut Cursor::new(&two[0].1.header), version).unwrap();
        let names = effect.name_map.copy_raw_names();
        assert_eq!(
            &names[FIRST_IMPORT_NAME..FIRST_IMPORT_NAME + 4],
            ["CritChance", "EnergyCostMultiplier", "Row0", "Row1"]
        );
        assert_eq!(effect.summary.names_referenced_from_export_data_count, 11);
        let table = effect.imports.last().unwrap();
        assert_eq!(
            effect.name_map.get(table.object_name).unwrap(),
            "Gale_Curves"
        );
        assert_eq!(effect.name_map.get(table.class_name).unwrap(), "CurveTable");
        let package = &effect.imports[(-table.outer_index.index - 1) as usize];
        assert_eq!(
            effect.name_map.get(package.object_name).unwrap(),
            "/Game/Mods/MyMod/Generated/Gale_Curves"
        );
        let table_index = -(effect.imports.len() as i32);
        assert!(
            effect
                .preload_dependencies
                .contains(&FPackageIndex { index: table_index })
        );
        assert_eq!(effect.exports[1].create_before_serialize_dependencies, 1);
        let reference = [&[0x00, 0x05][..], &table_index.to_le_bytes()].concat();
        let found = two[0]
            .1
            .exports
            .windows(6)
            .filter(|window| *window == reference.as_slice())
            .count();
        assert_eq!(found, 2);

        let curves =
            FLegacyPackageHeader::deserialize(&mut Cursor::new(&two[1].1.header), version).unwrap();
        assert_eq!(
            curves.name_map.copy_raw_names()[..4],
            [
                "Row0",
                "Gale_Curves",
                "/Game/Mods/MyMod/Generated/Gale_Curves",
                "Row1"
            ]
        );

        assert!(assets("MyMod", "Gale", &only(&[levels("CritChance", &[])])).is_err());
    }

    #[test]
    fn a_weapon_effect_matches_the_game_s_bytes_for_a_scaled_modifier_and_its_asset_tag() {
        const GAME: &[u8] = include_bytes!("../tests/fixtures/game_weapon_effect.uexp");
        let add = |attribute: &str, value: Magnitude| Modifier {
            attribute: attribute.to_string(),
            operation: Operation::Add,
            value,
        };
        let scaling = Scaling {
            of: "Strength".to_string(),
            times: 0.6,
        };
        let effect = Effect {
            modifiers: vec![
                add("BasePhysicalDamage", 12.0.into()),
                add("BasePhysicalDamage", Magnitude::Scaled(scaling)),
                add("BaseFatigueDamage", 150.0.into()),
            ],
            asset_tags: vec![WEAPON_EFFECT_TAG.to_string()],
            ..Effect::default()
        };
        let built = assets("MyMod", "Maul", &effect).unwrap();
        assert_eq!(built.len(), 1);
        let exports = &built[0].1.exports;
        let header = FLegacyPackageHeader::deserialize(
            &mut Cursor::new(&built[0].1.header),
            Some(ENGINE.package_file_version()),
        )
        .unwrap();
        let names = header.name_map.copy_raw_names();
        let name = |wanted: &str| names.iter().position(|name| name == wanted).unwrap() as i32;
        let import = |wanted: &str| {
            let position = header
                .imports
                .iter()
                .position(|import| names[import.object_name.index as usize] == wanted)
                .unwrap();
            -(position as i32) - 1
        };

        // The game's bytes with its name and import numbers swapped for this asset's.
        let mut modifiers = GAME[0x92..0x351].to_vec();
        let mut put =
            |at: usize, value: i32| modifiers[at..at + 4].copy_from_slice(&value.to_le_bytes());
        let shared = import(SHARED_SET);
        let player = import(PLAYER_SET);
        for owner in [40, 44, 269, 273, 514, 518] {
            put(owner, shared);
        }
        put(261, name("BasePhysicalDamage"));
        put(345, name("Strength"));
        put(353, player);
        put(357, player);
        put(506, name("BaseFatigueDamage"));
        let start = CLASS_EXPORT_END + 8;
        assert_eq!(
            &exports[start..start + modifiers.len()],
            modifiers.as_slice()
        );

        let mut component = GAME[..0x20].to_vec();
        for at in [8, 20] {
            component[at..at + 4].copy_from_slice(&name(WEAPON_EFFECT_TAG).to_le_bytes());
        }
        let end = exports.len() - PACKAGE_TAG.len();
        assert_eq!(&exports[end - component.len()..end], component.as_slice());
        assert_eq!(header.exports.len(), 3);

        let unknown = Effect {
            modifiers: vec![add(
                "MaxHealth",
                Magnitude::Scaled(Scaling {
                    of: "Mana".to_string(),
                    times: 1.0,
                }),
            )],
            ..Effect::default()
        };
        let err = assets("MyMod", "Maul", &unknown).unwrap_err().to_string();
        assert!(err.contains("scales with \"Mana\""), "{err}");
    }

    #[test]
    fn abilities_and_tags_become_components_of_the_effect() {
        let version = Some(ENGINE.package_file_version());
        let ability =
            "/Game/GameplayAbilitySystem/Seeds/ProcSummon/GA_Seed_ProcSummon.GA_Seed_ProcSummon_C";
        let grants = Effect {
            abilities: vec![ability.to_string()],
            ..Effect::default()
        };
        let built = assets("MyMod", "Summoner", &grants).unwrap().remove(0).1;
        let header =
            FLegacyPackageHeader::deserialize(&mut Cursor::new(&built.header), version).unwrap();
        let ability_import = -(header.imports.len() as i32);
        let class = header.imports.last().unwrap();
        assert_eq!(
            header.name_map.get(class.object_name).unwrap(),
            "GA_Seed_ProcSummon_C"
        );
        assert_eq!(
            header.name_map.get(class.class_name).unwrap(),
            "BlueprintGeneratedClass"
        );
        let game = include_bytes!("../tests/fixtures/effect_ability.uexp");
        let mut component = game[..33].to_vec();
        component[9..13].copy_from_slice(&ability_import.to_le_bytes());
        let defaults = [0x25, 0x03, 1, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0];
        assert_eq!(
            built.exports[CLASS_EXPORT_END..],
            [&defaults[..], &component[..], &PACKAGE_TAG[..]].concat()
        );
        assert_eq!(header.exports.len(), 3);
        let export = &header.exports[2];
        assert_eq!(
            header.name_map.get(export.object_name).unwrap(),
            "AbilitiesGameplayEffectComponent_0"
        );
        assert_eq!(
            (export.outer_index.index, export.serial_size),
            (DEFAULTS_EXPORT, 33)
        );
        let first = export.first_export_dependency_index as usize;
        let lists: Vec<i32> = header.preload_dependencies[first..]
            .iter()
            .map(|index| index.index)
            .collect();
        let component_class = export.class_index.index;
        assert_eq!(
            lists,
            [
                DEFAULTS_EXPORT,
                ability_import,
                component_class,
                export.template_index.index,
                DEFAULTS_EXPORT
            ]
        );
        assert_eq!(header.exports[1].create_before_serialize_dependencies, 1);

        let tagged = Effect {
            modifiers: vec![crit(Operation::Add)],
            tags: vec!["Gameplay.Untargetable".to_string()],
            ..Effect::default()
        };
        let built = assets("MyMod", "Ghost", &tagged).unwrap().remove(0).1;
        let header =
            FLegacyPackageHeader::deserialize(&mut Cursor::new(&built.header), version).unwrap();
        assert_eq!(
            header.name_map.copy_raw_names()[FIRST_IMPORT_NAME],
            "Gameplay.Untargetable"
        );
        assert_eq!(
            built.exports[CLASS_EXPORT_END..CLASS_EXPORT_END + 4],
            [0x06, 0x02, 0x1e, 0x03]
        );
        let game = include_bytes!("../tests/fixtures/effect_tag.uexp");
        let mut component = game[0x95..0xb5].to_vec();
        component[8] = FIRST_IMPORT_NAME as u8;
        component[20] = FIRST_IMPORT_NAME as u8;
        let start = (header.exports[2].serial_offset - header.exports[0].serial_offset) as usize;
        assert_eq!(built.exports[start..start + 32], component);

        assert_eq!(split_number("Stage_2"), ("Stage", 3));
        assert_eq!(split_number("Stage_02"), ("Stage_02", 0));
        assert!(assets("MyMod", "Empty", &Effect::default()).is_err());
        let not_a_class = Effect {
            abilities: vec!["GA_Dash".to_string()],
            ..Effect::default()
        };
        assert!(assets("MyMod", "Dash", &not_a_class).is_err());
    }

    #[test]
    fn writes_a_container_with_its_pak() {
        let folder = tempfile::tempdir().unwrap();
        let utoc = folder.path().join("MyMod_Generated_P.utoc");
        let levels = Modifier {
            attribute: "MaxHealth".to_string(),
            operation: Operation::Add,
            value: Magnitude::PerLevel(vec![10.0, 25.0]),
        };
        let effect = Effect {
            modifiers: vec![crit(Operation::Add), levels],
            abilities: vec!["/Game/A/GA_Dash.GA_Dash_C".to_string()],
            tags: vec!["Gameplay.Untargetable".to_string()],
            asset_tags: vec![],
        };
        let built = assets("MyMod", "Gale", &effect).unwrap();
        write_container(&utoc, &built).unwrap();
        for extension in ["utoc", "ucas", "pak"] {
            assert!(
                utoc.with_extension(extension).metadata().unwrap().len() > 0,
                "{extension}"
            );
        }
    }
}
