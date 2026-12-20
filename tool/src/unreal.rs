//! `sgmod unreal`: creates the mod's Unreal project, which `sgmod pak` builds paks from.

use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use include_dir::{Dir, include_dir};
use serde_json::Value;

use crate::project::Project;

/// The project file; its name makes cooked asset paths start /Game, like the game's.
pub const PROJECT_FILE: &str = "NinjaGarden.uproject";

static KIT: Dir<'_> = include_dir!("$CARGO_MANIFEST_DIR/../modkit/template");

/// Kit folders that update replaces whole.
const GENERATED_DIRS: [&str; 2] = ["Source", "Plugins/SGModKit"];
const ASSET_MANAGER_SECTION: &str = "[/Script/Engine.AssetManagerSettings]";

/// The folder in the Unreal project that holds the mod's assets, which is all sgmod pak packs.
pub fn mod_content_dir(unreal_dir: &Path, name: &str) -> PathBuf {
    unreal_dir.join("Content/Mods").join(name)
}

/// Writes the Unreal project into the project's unreal/ folder and returns the folder for the mod's assets.
pub fn create(project: &Project) -> Result<PathBuf> {
    let root = project.unreal_dir();
    if root.exists() {
        bail!("{} already exists", root.display());
    }
    write_kit(&root, |_| true)?;
    let content = mod_content_dir(&root, project.name());
    std::fs::create_dir_all(&content)
        .with_context(|| format!("could not create {}", content.display()))?;
    Ok(content)
}

/// Brings an existing Unreal project's kit files up to this tool's: the stand-ins and editor plugin are
/// replaced, and the project file and config gain what the kit needs. The mod's assets are not touched.
pub fn update(project: &Project) -> Result<()> {
    let root = project.unreal_dir();
    let uproject = root.join(PROJECT_FILE);
    if !uproject.is_file() {
        bail!(
            "{} has no Unreal project; create it with sgmod unreal",
            project.root.display()
        );
    }
    for directory in GENERATED_DIRS {
        let path = root.join(directory);
        if path.exists() {
            std::fs::remove_dir_all(&path)
                .with_context(|| format!("could not remove {}", path.display()))?;
        }
    }
    write_kit(&root, |path| {
        GENERATED_DIRS
            .iter()
            .any(|directory| path.starts_with(directory))
    })?;
    merge_project_file(&uproject)?;
    merge_config(&root.join("Config/DefaultGame.ini"))
}

/// Whether the project's stand-ins and editor plugin are the ones this tool carries.
pub fn is_current(project: &Project) -> bool {
    let root = project.unreal_dir();
    let mut pending = vec![&KIT];
    while let Some(directory) = pending.pop() {
        pending.extend(directory.dirs());
        for file in directory.files() {
            let generated = GENERATED_DIRS
                .iter()
                .any(|directory| file.path().starts_with(directory));
            if generated
                && !std::fs::read(root.join(file.path()))
                    .is_ok_and(|contents| contents == file.contents())
            {
                return false;
            }
        }
    }
    true
}

fn write_kit(root: &Path, wanted: impl Fn(&Path) -> bool) -> Result<()> {
    let mut pending = vec![&KIT];
    while let Some(directory) = pending.pop() {
        pending.extend(directory.dirs());
        for file in directory.files() {
            if !wanted(file.path()) {
                continue;
            }
            let target = if file.path() == Path::new("gitignore") {
                root.join(".gitignore")
            } else {
                root.join(file.path())
            };
            write(&target, file.contents())?;
        }
    }
    Ok(())
}

fn kit_text(path: &str) -> &'static str {
    KIT.get_file(path)
        .and_then(|file| file.contents_utf8())
        .expect("the kit file is text")
}

/// Adds the kit's plugins and modules that the project file lacks.
fn merge_project_file(path: &Path) -> Result<()> {
    let text = std::fs::read_to_string(path)
        .with_context(|| format!("could not read {}", path.display()))?;
    let mut project: Value = serde_json::from_str(&text)
        .with_context(|| format!("{} is not valid JSON", path.display()))?;
    let kit: Value = serde_json::from_str(kit_text(PROJECT_FILE)).expect("the kit's project file");
    for list in ["Plugins", "Modules"] {
        let wanted = kit[list].as_array().expect("the kit lists these");
        let entries = project
            .as_object_mut()
            .with_context(|| format!("{} is not a JSON object", path.display()))?
            .entry(list)
            .or_insert_with(|| Value::Array(Vec::new()));
        let entries = entries
            .as_array_mut()
            .with_context(|| format!("{list} in {} is not a list", path.display()))?;
        for entry in wanted {
            if !entries.iter().any(|have| have["Name"] == entry["Name"]) {
                entries.push(entry.clone());
            }
        }
    }
    let mut text = serde_json::to_string_pretty(&project)?;
    text.push('\n');
    std::fs::write(path, text).with_context(|| format!("could not write {}", path.display()))
}

/// Appends the kit's asset manager settings when the project's config has none.
fn merge_config(path: &Path) -> Result<()> {
    let kit = kit_text("Config/DefaultGame.ini");
    let mut text = std::fs::read_to_string(path).unwrap_or_default();
    if text.contains(ASSET_MANAGER_SECTION) {
        return Ok(());
    }
    let section = &kit[kit
        .find(ASSET_MANAGER_SECTION)
        .expect("the kit's config has the section")..];
    if !text.is_empty() && !text.ends_with('\n') {
        text.push('\n');
    }
    text.push('\n');
    text.push_str(section);
    write(path, text.as_bytes())
}

fn write(path: &Path, contents: &[u8]) -> Result<()> {
    if let Some(parent) = path.parent() {
        std::fs::create_dir_all(parent)
            .with_context(|| format!("could not create {}", parent.display()))?;
    }
    std::fs::write(path, contents).with_context(|| format!("could not write {}", path.display()))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::new;

    #[test]
    fn writes_the_kit_with_a_folder_for_the_mods_assets() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyHat").unwrap();
        let project = Project::find(&root).unwrap();
        let content = create(&project).unwrap();
        assert_eq!(content, root.join("unreal/Content/Mods/MyHat"));
        assert!(content.is_dir());
        assert!(root.join("unreal").join(PROJECT_FILE).is_file());
        assert!(
            root.join("unreal/Plugins/SGModKit/SGModKit.uplugin")
                .is_file()
        );
        assert!(
            std::fs::read_to_string(root.join("unreal/.gitignore"))
                .unwrap()
                .contains("Saved/")
        );
        assert!(
            project
                .mod_files()
                .unwrap()
                .iter()
                .all(|file| !file.starts_with("unreal"))
        );
        assert!(
            root.join("unreal/Source/NinjaGarden/NinjaGarden.Build.cs")
                .is_file()
        );
        assert!(
            root.join("unreal/Source/NinjaGarden/Public/NG_ItemAsset.h")
                .is_file()
        );
        assert!(is_current(&project));
        assert!(
            create(&project)
                .unwrap_err()
                .to_string()
                .contains("already exists")
        );
    }

    #[test]
    fn update_replaces_the_kit_and_keeps_the_mods_files() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyHat").unwrap();
        let project = Project::find(&root).unwrap();
        let content = create(&project).unwrap();
        let unreal = root.join("unreal");
        std::fs::write(content.join("SM_Hat.uasset"), "mesh").unwrap();
        std::fs::remove_dir_all(unreal.join("Source/NinjaGarden")).unwrap();
        std::fs::write(unreal.join("Source/Stale.cpp"), "old").unwrap();
        std::fs::write(
            unreal.join(PROJECT_FILE),
            r#"{"FileVersion": 3, "Plugins": [{"Name": "MyPlugin", "Enabled": true}], "Modules": [{"Name": "ModKit", "Type": "Runtime"}]}"#,
        )
        .unwrap();
        std::fs::write(unreal.join("Config/DefaultGame.ini"), "[Mine]\nKey=1").unwrap();
        assert!(!is_current(&project));

        update(&project).unwrap();
        let plugin = unreal.join("Plugins/SGModKit/SGModKit.uplugin");
        std::fs::write(&plugin, "edited").unwrap();
        assert!(!is_current(&project));
        update(&project).unwrap();

        assert!(is_current(&project));
        assert!(!unreal.join("Source/Stale.cpp").exists());
        assert_eq!(
            std::fs::read_to_string(content.join("SM_Hat.uasset")).unwrap(),
            "mesh"
        );
        let project_file: Value =
            serde_json::from_str(&std::fs::read_to_string(unreal.join(PROJECT_FILE)).unwrap())
                .unwrap();
        let names = |list: &str| -> Vec<String> {
            project_file[list]
                .as_array()
                .unwrap()
                .iter()
                .map(|entry| entry["Name"].as_str().unwrap().to_string())
                .collect()
        };
        assert!(names("Plugins").contains(&"MyPlugin".to_string()));
        assert!(names("Plugins").contains(&"GameplayAbilities".to_string()));
        assert_eq!(
            names("Modules")
                .iter()
                .filter(|name| *name == "ModKit")
                .count(),
            1
        );
        assert!(names("Modules").contains(&"NinjaGarden".to_string()));
        let config = std::fs::read_to_string(unreal.join("Config/DefaultGame.ini")).unwrap();
        assert!(config.starts_with("[Mine]\nKey=1\n"));
        assert_eq!(config.matches(ASSET_MANAGER_SECTION).count(), 1);
        update(&project).unwrap();
        let again = std::fs::read_to_string(unreal.join("Config/DefaultGame.ini")).unwrap();
        assert_eq!(again, config);
    }

    #[test]
    fn update_needs_an_unreal_project() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyHat").unwrap();
        let project = Project::find(&root).unwrap();
        assert!(
            update(&project)
                .unwrap_err()
                .to_string()
                .contains("sgmod unreal")
        );
    }
}
