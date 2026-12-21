//! Writes a gameplay effect class for an item as a cooked asset, with no Unreal install.

use std::collections::HashMap;
use std::io::Cursor;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use retoc::iostore_writer::IoStoreWriter;
use retoc::legacy_asset::{
    FLegacyPackageHeader, FMinimalName, FPackageNameMap, FSerializedAssetBundle,
};
use retoc::logging::Log;
use retoc::version::EngineVersion;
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

const CLASS_EXPORT_END: usize = 0x68;
const MODIFIERS_START: usize = 0x6e;
const MAGNITUDE_START: usize = 0x96;
const VALUE_START: usize = 0x9b;
const VALUE_END: usize = 0x9f;
const MODIFIER_END: usize = 0x14b;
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
    pub value: f32,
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

/// Builds the effect class `<item>_Effect_C` in its own package.
///
/// # Errors
///
/// Fails when there are no modifiers or the game has no attribute of a modifier's name.
pub fn asset(mod_name: &str, item: &str, modifiers: &[Modifier]) -> Result<Asset> {
    if modifiers.is_empty() {
        bail!("the effect of {item} has no modifiers");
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
    }
    let mut header = FLegacyPackageHeader::deserialize(
        &mut Cursor::new(TEMPLATE_HEADER),
        Some(ENGINE.package_file_version()),
    )
    .context("reading the effect template")?;
    let player_set_import = header.imports.len();
    let set_import = |set: &str| {
        let import = if set == PLAYER_SET {
            player_set_import
        } else {
            SHARED_SET_IMPORT
        };
        -(import as i32) - 1
    };
    let name_index = |attribute: &str| {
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

    let mut exports = TEMPLATE_EXPORTS[..MODIFIERS_START - 4].to_vec();
    exports.extend((modifiers.len() as i32).to_le_bytes());
    for (modifier, set) in modifiers.iter().zip(&sets) {
        let additive = modifier.operation == Operation::Add;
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
        exports.extend((name_index(&modifier.attribute) as i32).to_le_bytes());
        exports.extend(0i32.to_le_bytes());
        exports.extend(set_import(set).to_le_bytes());
        exports.extend(set_import(set).to_le_bytes());
        if !additive {
            exports.push(modifier.operation.byte());
        }
        exports.extend(&TEMPLATE_EXPORTS[MAGNITUDE_START..VALUE_START]);
        exports.extend(modifier.value.to_le_bytes());
        exports.extend(&TEMPLATE_EXPORTS[VALUE_END..MODIFIER_END]);
    }
    let defaults_end = exports.len() + 4;
    exports.extend(&TEMPLATE_EXPORTS[MODIFIER_END..]);

    let package = package_path(mod_name, item);
    let added = attributes.len() - 1;
    let mut names = header.name_map.copy_raw_names();
    names[ATTRIBUTE_NAME] = attributes[0].to_string();
    names[CLASS_NAME] = format!("{item}_Effect_C");
    names[DEFAULTS_NAME] = format!("Default__{item}_Effect_C");
    names[PACKAGE_NAME] = package.clone();
    for (offset, attribute) in attributes[1..].iter().enumerate() {
        names.insert(FIRST_IMPORT_NAME + offset, attribute.to_string());
    }
    header.name_map = FPackageNameMap::create_from_names(names);
    let moved = |name: &mut FMinimalName| {
        if name.index as usize >= FIRST_IMPORT_NAME {
            name.index += added as i32;
        }
    };
    for import in &mut header.imports {
        moved(&mut import.class_package);
        moved(&mut import.class_name);
        moved(&mut import.object_name);
    }
    if sets.contains(&PLAYER_SET) {
        let mut import = header.imports[SHARED_SET_IMPORT].clone();
        import.object_name = header.name_map.store(PLAYER_SET);
        header.imports.push(import);
    }
    header.summary.package_name = package;
    header.summary.names_referenced_from_export_data_count += added as i32;

    header.exports[0].serial_offset = 0;
    header.exports[0].serial_size = CLASS_EXPORT_END as i64;
    header.exports[1].serial_offset = CLASS_EXPORT_END as i64;
    header.exports[1].serial_size = (defaults_end - CLASS_EXPORT_END) as i64;
    let mut written = Cursor::new(Vec::new());
    header
        .serialize(&mut written, None, &Log::no_log())
        .context("writing the effect's header")?;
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
    effect: Option<ContentEffect>,
}

/// An item's effect in content.json: the path of a class the mod brings, or modifiers to generate one from.
#[derive(Deserialize)]
#[serde(untagged)]
enum ContentEffect {
    #[allow(dead_code)]
    Class(String),
    Declared {
        modifiers: Vec<ContentModifier>,
    },
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ContentModifier {
    attribute: String,
    add: Option<f32>,
    multiply: Option<f32>,
    multiply_compound: Option<f32>,
    #[serde(rename = "override")]
    replace: Option<f32>,
    add_final: Option<f32>,
}

impl ContentModifier {
    fn modifier(&self, item: &str) -> Result<Modifier> {
        let given = [
            (Operation::Add, self.add),
            (Operation::Multiply, self.multiply),
            (Operation::MultiplyCompound, self.multiply_compound),
            (Operation::Override, self.replace),
            (Operation::AddFinal, self.add_final),
        ];
        let mut values = given
            .iter()
            .filter_map(|(operation, value)| value.map(|value| (*operation, value)));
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
    let mut assets = Vec::new();
    if content_path.is_file() {
        let text = std::fs::read_to_string(&content_path)
            .with_context(|| format!("could not read {}", content_path.display()))?;
        let content: Content = serde_json::from_str(&text)
            .with_context(|| format!("{} is not valid content", content_path.display()))?;
        for item in &content.items {
            if let Some(ContentEffect::Declared { modifiers }) = &item.effect {
                let modifiers = modifiers
                    .iter()
                    .map(|modifier| modifier.modifier(&item.id))
                    .collect::<Result<Vec<_>>>()
                    .with_context(|| content_path.display().to_string())?;
                let built = asset(name, &item.id, &modifiers)
                    .with_context(|| content_path.display().to_string())?;
                assets.push((package_path(name, &item.id), built));
            }
        }
    }
    let effects = assets.len();
    let mut changed = false;
    if assets.is_empty() {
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
            changed,
        });
    }
    let staging = std::env::temp_dir().join(format!("sgmod-effects-{}-{name}", std::process::id()));
    std::fs::create_dir_all(&staging)
        .with_context(|| format!("could not create {}", staging.display()))?;
    let staged = staging.join(container.file_name().unwrap_or_default());
    let copied = write_container(&staged, &assets).and_then(|()| {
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
    let _ = std::fs::remove_dir_all(&staging);
    copied?;
    Ok(Generated {
        container,
        effects,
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
    let pak = std::fs::File::create(utoc.with_extension("pak"))?;
    repak::PakBuilder::new()
        .writer(
            &mut std::io::BufWriter::new(pak),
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

    fn crit(operation: Operation) -> Modifier {
        Modifier {
            attribute: "CritChance".to_string(),
            operation,
            value: 7.0,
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
                value: 1.5,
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
            value: 1.0,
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
            value: 2.0,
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
    fn writes_a_container_with_its_pak() {
        let folder = tempfile::tempdir().unwrap();
        let utoc = folder.path().join("MyMod_Generated_P.utoc");
        let built = asset("MyMod", "Gale", &[crit(Operation::Add)]).unwrap();
        write_container(
            &utoc,
            &[("/Game/Mods/MyMod/Generated/Gale_Effect".to_string(), built)],
        )
        .unwrap();
        for extension in ["utoc", "ucas", "pak"] {
            assert!(
                utoc.with_extension(extension).metadata().unwrap().len() > 0,
                "{extension}"
            );
        }
    }
}
