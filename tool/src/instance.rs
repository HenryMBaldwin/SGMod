//! Writes a weapon's instance class as a cooked asset: which actor the game spawns for it and how the player holds it.

use std::io::Cursor;

use anyhow::{Context, Result, bail};
use retoc::legacy_asset::{FLegacyPackageHeader, FObjectImport, FPackageNameMap};
use retoc::logging::Log;
use retoc::version::EngineVersion;
use retoc::zen::FPackageIndex;
use serde::Deserialize;

use crate::effect::Asset;

const STANCES: &str = include_str!("../../gamedata/capture/weapon_stances.tsv");
const TEMPLATE_HEADER: &[u8] = include_bytes!("../assets/instance.uasset");
const TEMPLATE_EXPORTS: &[u8] = include_bytes!("../assets/instance.uexp");
const PACKAGE_TAG: [u8; 4] = [0xc1, 0x83, 0x2a, 0x9e];
const ENGINE: EngineVersion = EngineVersion::UE5_7;
const CLASS_EXPORT_END: usize = 0x68;

const SOCKET_NAME: usize = 3;
const CLASS_NAME: usize = 5;
const DEFAULTS_NAME: usize = 6;
const PACKAGE_NAME: usize = 7;

/// The template's imports that the class needs, by position.
const PARENT_CLASS: usize = 5;
const CLASS_DEFAULTS: usize = 7;
const PARENT_DEFAULTS: usize = 8;
const OBJECT_CLASS: usize = 12;
const CLASS_CLASS: usize = 13;
const KEPT_IMPORTS: usize = 14;
/// The template's imports of one game weapon's assets, whose places this asset's imports take.
const FREE_IMPORTS: [usize; 9] = [0, 1, 2, 3, 4, 6, 9, 10, 11];
const PARENT_PACKAGE: &str = "/Game/GameplayAbilitySystem/Trees/BP_TreeInstanceBase";

/// The first of the instance class's properties this writes, by its place among the class's properties.
const FIRST_PROPERTY: usize = 4;

/// How a weapon is held: the socket and transform of its actor, and the animations the player uses with it.
#[derive(Debug, Clone, PartialEq)]
pub struct Stance {
    pub socket: String,
    /// A quaternion as X, Y, Z, W.
    pub rotation: [f64; 4],
    pub translation: [f64; 3],
    pub scale: [f64; 3],
    pub equip: String,
    pub unequip: String,
    pub heavy_landing: String,
    pub equipped_layer: String,
    pub default_layer: String,
}

/// The stance of one of the game's weapons by its id, such as "Warhammer".
pub fn stance(weapon: &str) -> Option<Stance> {
    let numbers = |text: &str| -> Vec<f64> {
        text.split(' ')
            .filter_map(|number| number.parse().ok())
            .collect()
    };
    STANCES.lines().skip(1).find_map(|line| {
        let cells: Vec<&str> = line.split('\t').collect();
        if cells.len() != 10 || cells[0] != weapon {
            return None;
        }
        Some(Stance {
            socket: cells[1].to_string(),
            rotation: numbers(cells[2]).try_into().ok()?,
            translation: numbers(cells[3]).try_into().ok()?,
            scale: numbers(cells[4]).try_into().ok()?,
            equip: cells[5].to_string(),
            unequip: cells[6].to_string(),
            heavy_landing: cells[7].to_string(),
            equipped_layer: cells[8].to_string(),
            default_layer: cells[9].to_string(),
        })
    })
}

/// A weapon's model in content.json: one of the game's weapons, or the mod's own actor held like one of them.
#[derive(Debug, Deserialize)]
#[serde(untagged)]
pub enum ContentModel {
    Weapon(#[allow(dead_code)] String),
    Own(OwnModel),
}

#[derive(Debug, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct OwnModel {
    /// The full path of a weapon actor class, such as "/Game/Mods/MyMod/BP_Blade.BP_Blade_C".
    pub actor: String,
    /// The game weapon whose stance it has, as "weapon:<id>".
    pub stance: String,
    pub socket: Option<String>,
    pub translation: Option<[f64; 3]>,
    /// Pitch, yaw and roll in degrees.
    pub rotation: Option<[f64; 3]>,
    pub scale: Option<f64>,
}

impl OwnModel {
    /// The stance the model names, with the model's own socket and transform in place of the stance's.
    pub fn stance(&self, item: &str) -> Result<Stance> {
        let id = self.stance.strip_prefix("weapon:").unwrap_or(&self.stance);
        let Some(mut stance) = stance(id) else {
            bail!(
                "{item}: the model's stance names {:?}, which is not one of the game's weapons, such as \"weapon:Warhammer\"",
                self.stance
            );
        };
        if let Some(socket) = &self.socket {
            stance.socket = socket.clone();
        }
        if let Some(translation) = self.translation {
            stance.translation = translation;
        }
        if let Some([pitch, yaw, roll]) = self.rotation {
            stance.rotation = quaternion(pitch, yaw, roll);
        }
        if let Some(scale) = self.scale {
            stance.scale = [scale; 3];
        }
        Ok(stance)
    }
}

/// Unreal's quaternion for a rotation of pitch, yaw and roll in degrees.
fn quaternion(pitch: f64, yaw: f64, roll: f64) -> [f64; 4] {
    let (sp, cp) = (pitch.to_radians() / 2.0).sin_cos();
    let (sy, cy) = (yaw.to_radians() / 2.0).sin_cos();
    let (sr, cr) = (roll.to_radians() / 2.0).sin_cos();
    [
        cr * sp * sy - sr * cp * cy,
        -cr * sp * cy - sr * cp * sy,
        cr * cp * sy - sr * sp * cy,
        cr * cp * cy + sr * sp * sy,
    ]
}

/// The path of the instance class generated for a mod's weapon, which the game loads by this name.
pub fn class_path(mod_name: &str, item: &str) -> String {
    format!("{0}.{1}_Instance_C", package_path(mod_name, item), item)
}

fn package_path(mod_name: &str, item: &str) -> String {
    format!("/Game/Mods/{mod_name}/Generated/{item}_Instance")
}

/// An asset path such as "/Game/A/B.C" as its package and its object.
fn split(path: &str, item: &str, what: &str) -> Result<(String, String)> {
    path.rsplit_once('.')
        .filter(|(package, object)| package.starts_with('/') && !object.is_empty())
        .map(|(package, object)| (package.to_string(), object.to_string()))
        .with_context(|| {
            format!("{item}: {what} {path:?} is not a full path such as \"/Game/A/B.B_C\"")
        })
}

/// The instance class of the weapon `item`: its package path and the asset that spawns `actor` held as `stance`.
///
/// # Errors
///
/// Fails when the actor is not a class path.
pub fn asset(mod_name: &str, item: &str, actor: &str, stance: &Stance) -> Result<(String, Asset)> {
    let mut header = FLegacyPackageHeader::deserialize(
        &mut Cursor::new(TEMPLATE_HEADER),
        Some(ENGINE.package_file_version()),
    )
    .context("reading the instance template")?;
    let package = package_path(mod_name, item);
    let mut names = header.name_map.copy_raw_names();
    names[SOCKET_NAME] = stance.socket.clone();
    names[CLASS_NAME] = format!("{item}_Instance_C");
    names[DEFAULTS_NAME] = format!("Default__{item}_Instance_C");
    names[PACKAGE_NAME] = package.clone();
    header.name_map = FPackageNameMap::create_from_names(names);
    header.summary.package_name = package.clone();

    let core = header.imports[OBJECT_CLASS].class_package;
    let engine = header.imports[PARENT_CLASS].class_package;
    let unused = header.imports[OBJECT_CLASS].clone();
    header.imports.truncate(KEPT_IMPORTS);
    let mut free = FREE_IMPORTS.iter().copied();
    for slot in FREE_IMPORTS {
        header.imports[slot] = unused.clone();
    }
    let mut import = |header: &mut FLegacyPackageHeader,
                      class_package,
                      class_name: &str,
                      outer: i32,
                      name: &str| {
        let class_name = header.name_map.store(class_name);
        let object_name = header.name_map.store(name);
        let entry = FObjectImport {
            class_package,
            class_name,
            outer_index: FPackageIndex { index: outer },
            object_name,
            is_optional: false,
        };
        match free.next() {
            Some(slot) => {
                header.imports[slot] = entry;
                -(slot as i32) - 1
            }
            None => {
                header.imports.push(entry);
                -(header.imports.len() as i32)
            }
        }
    };
    let core_package = import(&mut header, core, "Package", 0, "/Script/CoreUObject");
    let engine_package = import(&mut header, core, "Package", 0, "/Script/Engine");
    let parent_package = import(&mut header, core, "Package", 0, PARENT_PACKAGE);
    header.imports[PARENT_CLASS].outer_index.index = parent_package;
    header.imports[PARENT_DEFAULTS].outer_index.index = parent_package;
    header.imports[CLASS_DEFAULTS].outer_index.index = engine_package;
    header.imports[CLASS_CLASS].outer_index.index = engine_package;
    header.imports[OBJECT_CLASS].outer_index.index = core_package;

    // Each reference the defaults hold, in the order of the class's properties after the actors.
    let mut asset_import =
        |header: &mut FLegacyPackageHeader, path: &str, class: &str, what: &str| -> Result<i32> {
            let (asset_package, object) = split(path, item, what)?;
            let outer = import(header, core, "Package", 0, &asset_package);
            Ok(import(header, engine, class, outer, &object))
        };
    let actor_import = asset_import(
        &mut header,
        actor,
        "BlueprintGeneratedClass",
        "the model's actor",
    )?;
    let references = [
        (&stance.equip, "AnimMontage"),
        (&stance.unequip, "AnimMontage"),
        (&stance.heavy_landing, "AnimMontage"),
        (&stance.equipped_layer, "AnimBlueprintGeneratedClass"),
        (&stance.default_layer, "AnimBlueprintGeneratedClass"),
    ];
    let mut present = vec![true];
    let mut reference_imports = Vec::new();
    for (path, class) in references {
        present.push(!path.is_empty());
        if !path.is_empty() {
            reference_imports.push(asset_import(
                &mut header,
                path,
                class,
                "the stance's animation",
            )?);
        }
    }

    let mut exports = TEMPLATE_EXPORTS[..CLASS_EXPORT_END].to_vec();
    exports.extend(property_header(FIRST_PROPERTY, &present));
    exports.extend(1i32.to_le_bytes());
    exports.extend([0x00, 0x07]);
    exports.extend(actor_import.to_le_bytes());
    exports.extend((SOCKET_NAME as i32).to_le_bytes());
    exports.extend(0i32.to_le_bytes());
    exports.extend([0x00, 0x07]);
    for number in stance
        .rotation
        .iter()
        .chain(&stance.translation)
        .chain(&stance.scale)
    {
        exports.extend(number.to_le_bytes());
    }
    for reference in &reference_imports {
        exports.extend(reference.to_le_bytes());
    }
    exports.extend([0; 4]);
    let defaults_end = exports.len();
    exports.extend(PACKAGE_TAG);

    let parent_class = -(PARENT_CLASS as i32) - 1;
    let parent_defaults = -(PARENT_DEFAULTS as i32) - 1;
    let mut created_first = vec![actor_import];
    created_first.extend(&reference_imports);
    let dependencies: [[Vec<i32>; 4]; 2] = [
        [
            vec![parent_class, parent_defaults],
            vec![],
            vec![-(CLASS_CLASS as i32) - 1, -(CLASS_DEFAULTS as i32) - 1],
            vec![parent_class],
        ],
        [vec![], created_first, vec![1, parent_defaults], vec![]],
    ];
    header.exports[0].serial_offset = 0;
    header.exports[0].serial_size = CLASS_EXPORT_END as i64;
    header.exports[1].serial_offset = CLASS_EXPORT_END as i64;
    header.exports[1].serial_size = (defaults_end - CLASS_EXPORT_END) as i64;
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
        .context("writing the instance class's header")?;
    Ok((
        package,
        Asset {
            header: written.into_inner(),
            exports,
        },
    ))
}

/// The header that says which properties follow: `present[n]` for the property at place `first + n`.
fn property_header(first: usize, present: &[bool]) -> Vec<u8> {
    let mut runs: Vec<(usize, usize)> = Vec::new();
    let mut skipped = first;
    for &given in present {
        match (given, runs.last_mut()) {
            (true, Some(run)) if skipped == 0 => run.1 += 1,
            (true, _) => {
                runs.push((skipped, 1));
                skipped = 0;
            }
            (false, _) => skipped += 1,
        }
    }
    let last = runs.len().saturating_sub(1);
    let mut bytes = Vec::new();
    for (index, (skip, count)) in runs.iter().enumerate() {
        let fragment = *skip as u16 | (u16::from(index == last) << 8) | ((*count as u16) << 9);
        bytes.extend(fragment.to_le_bytes());
    }
    bytes
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_warhammer_s_stance_gives_the_game_s_own_bytes() {
        let stance = stance("Warhammer").unwrap();
        assert_eq!(stance.socket, "hand_weaponslot_r");
        let game_actor = "/Game/GameplayAbilitySystem/Trees/Mace/Weapon_Warhammer/BP_Warhammer_WeaponActor.BP_Warhammer_WeaponActor_C";
        let (package, built) = asset("MyMod", "Maul", game_actor, &stance).unwrap();
        assert_eq!(package, "/Game/Mods/MyMod/Generated/Maul_Instance");
        assert_eq!(
            class_path("MyMod", "Maul"),
            "/Game/Mods/MyMod/Generated/Maul_Instance.Maul_Instance_C"
        );

        let header = FLegacyPackageHeader::deserialize(
            &mut Cursor::new(&built.header),
            Some(ENGINE.package_file_version()),
        )
        .unwrap();
        let names = header.name_map.copy_raw_names();
        let import = |wanted: &str| {
            let position = header
                .imports
                .iter()
                .position(|import| names[import.object_name.index as usize] == wanted)
                .unwrap();
            -(position as i32) - 1
        };
        // The game's Warhammer leaves out the default layer, which its base class gives it.
        let game = &TEMPLATE_EXPORTS[CLASS_EXPORT_END..TEMPLATE_EXPORTS.len() - PACKAGE_TAG.len()];
        assert_eq!(
            property_header(FIRST_PROPERTY, &[true, true, true, false, true]),
            game[..4]
        );
        let mut body = game[4..game.len() - 4].to_vec();
        for (at, name) in [
            (6, "BP_Warhammer_WeaponActor_C"),
            (100, "AM_CurvedSword_Equip"),
            (104, "AM_Katana_Unequip"),
            (108, "ABP_Mace_AnimLayers_C"),
        ] {
            body[at..at + 4].copy_from_slice(&import(name).to_le_bytes());
        }
        let mut expected = vec![0x04, 0x06, 0x01, 0x05];
        expected.extend(body);
        expected.extend(import("ABP_TreeAnimLayers_C").to_le_bytes());
        expected.extend([0; 4]);
        let exports = &built.exports[CLASS_EXPORT_END..built.exports.len() - PACKAGE_TAG.len()];
        assert_eq!(exports, expected.as_slice());
        assert_eq!(
            &built.exports[..CLASS_EXPORT_END],
            &TEMPLATE_EXPORTS[..CLASS_EXPORT_END]
        );
        assert_eq!(
            names[header.imports[PARENT_CLASS].object_name.index as usize],
            "BP_TreeInstanceBase_C"
        );
    }

    #[test]
    fn a_model_takes_a_stance_and_changes_what_it_gives() {
        let model: OwnModel = serde_json::from_str(
            r#"{ "actor": "/Game/Mods/MyMod/BP_Blade.BP_Blade_C", "stance": "weapon:Warhammer",
                 "socket": "hand_r", "translation": [1, 2, 3], "rotation": [0, 90, 0], "scale": 2 }"#,
        )
        .unwrap();
        let stance = model.stance("Blade").unwrap();
        assert_eq!(
            (stance.socket.as_str(), stance.translation, stance.scale),
            ("hand_r", [1.0, 2.0, 3.0], [2.0; 3])
        );
        let half = std::f64::consts::FRAC_1_SQRT_2;
        for (given, wanted) in stance.rotation.iter().zip([0.0, 0.0, half, half]) {
            assert!((given - wanted).abs() < 1e-12, "{:?}", stance.rotation);
        }
        assert!(stance.equip.ends_with("AM_CurvedSword_Equip"));

        let unknown: OwnModel =
            serde_json::from_str(r#"{ "actor": "/Game/A.A_C", "stance": "weapon:Spoon" }"#)
                .unwrap();
        assert!(
            unknown
                .stance("Blade")
                .unwrap_err()
                .to_string()
                .contains("is not one of the game's weapons")
        );
        let err = asset("MyMod", "Blade", "BP_Blade", &stance)
            .unwrap_err()
            .to_string();
        assert!(err.contains("the model's actor"), "{err}");
    }
}
