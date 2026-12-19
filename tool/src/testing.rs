//! Helpers for the library's tests: a mock game and packaged mods.

use crate::game::Game;
use crate::manifest::Manifest;
use crate::project::Project;
use crate::{new, package};

const UE4SS: &str = "NinjaGarden/Binaries/Win64/ue4ss";

/// A mock game with UE4SS's Mods folder and SGMod's item families.
pub fn game() -> (tempfile::TempDir, Game) {
    let folder = tempfile::tempdir().unwrap();
    let generated = folder
        .path()
        .join(UE4SS)
        .join("Mods/shared/sgmod/game/generated");
    std::fs::create_dir_all(&generated).unwrap();
    std::fs::write(generated.join("item_families.json"), r#"{"seed": "Seed"}"#).unwrap();
    let game = Game::locate(Some(folder.path())).unwrap();
    (folder, game)
}

/// The zip sgmod package builds for a new mod with this version and these dependencies, and one item if content.
pub fn packaged(name: &str, version: &str, dependencies: &[&str], content: bool) -> Vec<u8> {
    packaged_with(name, version, dependencies, content, &[])
}

/// packaged, with extra files written into the project first, as (path, contents).
pub fn packaged_with(
    name: &str,
    version: &str,
    dependencies: &[&str],
    content: bool,
    files: &[(&str, &str)],
) -> Vec<u8> {
    let folder = tempfile::tempdir().unwrap();
    let root = new::create(folder.path(), name).unwrap();
    let mut manifest = Manifest::load(&root.join("manifest.json")).unwrap();
    manifest.version_number = version.to_string();
    manifest.dependencies = dependencies.iter().map(|d| d.to_string()).collect();
    std::fs::write(root.join("manifest.json"), manifest.to_json()).unwrap();
    if content {
        std::fs::write(
            root.join("content.json"),
            r#"{ "items": [ { "id": "Fast", "from": "seed:HealStatBuff" } ] }"#,
        )
        .unwrap();
    }
    for (path, contents) in files {
        let path = root.join(path);
        std::fs::create_dir_all(path.parent().unwrap()).unwrap();
        std::fs::write(path, contents).unwrap();
    }
    let path = package::build(&Project::find(&root).unwrap()).unwrap();
    std::fs::read(path).unwrap()
}
