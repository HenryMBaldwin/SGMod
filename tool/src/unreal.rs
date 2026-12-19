//! `sgmod unreal`: creates the mod's Unreal project, which `sgmod pak` builds paks from.

use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};

use crate::project::Project;

/// The project file; its name makes cooked asset paths start /Game, like the game's.
pub const PROJECT_FILE: &str = "NinjaGarden.uproject";

macro_rules! kit_file {
    ($path:literal) => {
        (
            $path,
            include_bytes!(concat!("../../modkit/template/", $path)),
        )
    };
}

const KIT_FILES: [(&str, &[u8]); 11] = [
    kit_file!("NinjaGarden.uproject"),
    kit_file!("Config/DefaultGame.ini"),
    kit_file!("Source/ModKit.Target.cs"),
    kit_file!("Source/ModKitEditor.Target.cs"),
    kit_file!("Source/ModKit/ModKit.Build.cs"),
    kit_file!("Source/ModKit/ModKit.cpp"),
    kit_file!("Plugins/SGModKit/SGModKit.uplugin"),
    kit_file!("Plugins/SGModKit/Source/SGModKitEditor/SGModKitEditor.Build.cs"),
    kit_file!("Plugins/SGModKit/Source/SGModKitEditor/Public/SGModKitLibrary.h"),
    kit_file!("Plugins/SGModKit/Source/SGModKitEditor/Private/SGModKitLibrary.cpp"),
    kit_file!("Plugins/SGModKit/Source/SGModKitEditor/Private/SGModKitEditorModule.cpp"),
];
const GITIGNORE: &[u8] = include_bytes!("../../modkit/template/gitignore");

/// The folder, inside the Unreal project, that holds the mod's assets: the only one sgmod pak packs.
pub fn mod_content_dir(unreal_dir: &Path, name: &str) -> PathBuf {
    unreal_dir.join("Content/Mods").join(name)
}

/// Writes the Unreal project into the project's unreal/ folder and returns the folder for the mod's assets.
pub fn create(project: &Project) -> Result<PathBuf> {
    let root = project.unreal_dir();
    if root.exists() {
        bail!("{} already exists", root.display());
    }
    for (path, contents) in KIT_FILES {
        write(&root.join(path), contents)?;
    }
    write(&root.join(".gitignore"), GITIGNORE)?;
    let content = mod_content_dir(&root, project.name());
    std::fs::create_dir_all(&content)
        .with_context(|| format!("could not create {}", content.display()))?;
    Ok(content)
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
            create(&project)
                .unwrap_err()
                .to_string()
                .contains("already exists")
        );
    }
}
