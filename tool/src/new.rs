//! `sgmod new`: creates a mod project from the template.

use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};

use crate::manifest::{Manifest, is_valid_name};

const MAIN_LUA: &str = include_str!("../template/scripts/main.lua");
const README: &str = include_str!("../template/README.md");
const GITIGNORE: &str = include_str!("../template/gitignore");
const ICON: &[u8] = include_bytes!("../template/icon.png");

/// Creates the project folder `name` inside parent and returns its path.
pub fn create(parent: &Path, name: &str) -> Result<PathBuf> {
    if !is_valid_name(name) {
        bail!(
            "mod names may contain only letters, digits and underscores, such as MyMod or my_mod: {name:?}"
        );
    }
    let root = parent.join(name);
    if root.exists() {
        bail!("{} already exists", root.display());
    }
    let fill = |text: &str| text.replace("{{name}}", name);
    write(
        &root.join("manifest.json"),
        Manifest::new(name).to_json().as_bytes(),
    )?;
    write(&root.join("README.md"), fill(README).as_bytes())?;
    write(&root.join("icon.png"), ICON)?;
    write(&root.join(".gitignore"), GITIGNORE.as_bytes())?;
    write(&root.join("scripts/main.lua"), fill(MAIN_LUA).as_bytes())?;
    Ok(root)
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
    use crate::project::Project;

    #[test]
    fn creates_a_valid_project_named_after_the_mod() {
        let parent = tempfile::tempdir().unwrap();
        let root = create(parent.path(), "MyMod").unwrap();
        let project = Project::find(&root).unwrap();
        assert!(project.manifest.problems().is_empty());
        assert!(
            std::fs::read_to_string(root.join("scripts/main.lua"))
                .unwrap()
                .contains("MyMod is running")
        );
        assert!(
            std::fs::read_to_string(root.join("README.md"))
                .unwrap()
                .starts_with("# MyMod")
        );
        assert_eq!(
            project.mod_files().unwrap(),
            [PathBuf::from("scripts/main.lua")]
        );
    }

    #[test]
    fn refuses_bad_names_and_existing_folders() {
        let parent = tempfile::tempdir().unwrap();
        assert!(create(parent.path(), "My Mod").is_err());
        create(parent.path(), "MyMod").unwrap();
        assert!(
            create(parent.path(), "MyMod")
                .unwrap_err()
                .to_string()
                .contains("already exists")
        );
    }
}
