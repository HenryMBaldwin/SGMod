//! A mod project: a folder with manifest.json and the mod's files.

use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use walkdir::WalkDir;

use crate::game::Game;
use crate::manifest::Manifest;

/// Files at the project root that describe the package rather than belong to the mod.
const PACKAGE_FILES: [&str; 5] = [
    "manifest.json",
    "README.md",
    "CHANGELOG.md",
    "icon.png",
    "LICENSE",
];
const BUILD_DIR: &str = "dist";

#[derive(Debug)]
pub struct Project {
    pub root: PathBuf,
    pub manifest: Manifest,
}

impl Project {
    /// The project containing start: the nearest folder at or above it with a manifest.json.
    pub fn find(start: &Path) -> Result<Self> {
        for folder in start.ancestors() {
            let manifest_path = folder.join("manifest.json");
            if manifest_path.is_file() {
                let manifest = Manifest::load(&manifest_path)?;
                return Ok(Self {
                    root: folder.to_path_buf(),
                    manifest,
                });
            }
        }
        bail!(
            "no manifest.json in {} or any folder above it; run this inside a mod project, or create one with sgmod new",
            start.display()
        )
    }

    pub fn name(&self) -> &str {
        &self.manifest.name
    }

    pub fn build_dir(&self) -> PathBuf {
        self.root.join(BUILD_DIR)
    }

    /// The mod's own files, relative to the project root and sorted: everything except package files, the build
    /// folder and hidden files.
    pub fn mod_files(&self) -> Result<Vec<PathBuf>> {
        let mut files = Vec::new();
        let walker = WalkDir::new(&self.root)
            .min_depth(1)
            .into_iter()
            .filter_entry(|entry| self.is_mod_path(entry.path()));
        for entry in walker {
            let entry = entry.with_context(|| format!("could not read {}", self.root.display()))?;
            if entry.file_type().is_file() {
                files.push(entry.path().strip_prefix(&self.root)?.to_path_buf());
            }
        }
        files.sort();
        Ok(files)
    }

    /// Whether path, inside the project, is or holds the mod's own files.
    pub fn is_mod_path(&self, path: &Path) -> bool {
        let Ok(relative) = path.strip_prefix(&self.root) else {
            return false;
        };
        let names: Vec<String> = relative
            .components()
            .map(|part| part.as_os_str().to_string_lossy().into_owned())
            .collect();
        let Some(first) = names.first() else {
            return false;
        };
        let package_file = names.len() == 1 && PACKAGE_FILES.contains(&first.as_str());
        first != BUILD_DIR && !package_file && !names.iter().any(|name| name.starts_with('.'))
    }

    /// Writes .luarc.json so lua-language-server reads SGMod's and UE4SS's types from the game.
    pub fn write_editor_settings(&self, game: &Game) -> Result<()> {
        let settings = serde_json::json!({
            "runtime.version": "Lua 5.4",
            "workspace.library": [game.shared_dir()],
        });
        let path = self.root.join(".luarc.json");
        std::fs::write(&path, serde_json::to_string_pretty(&settings)? + "\n")
            .with_context(|| format!("could not write {}", path.display()))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn project_with(files: &[&str]) -> (tempfile::TempDir, Project) {
        let folder = tempfile::tempdir().unwrap();
        std::fs::write(
            folder.path().join("manifest.json"),
            Manifest::new("MyMod").to_json(),
        )
        .unwrap();
        for file in files {
            let path = folder.path().join(file);
            std::fs::create_dir_all(path.parent().unwrap()).unwrap();
            std::fs::write(path, "x").unwrap();
        }
        let project = Project::find(folder.path()).unwrap();
        (folder, project)
    }

    #[test]
    fn mod_files_leave_out_package_files_builds_and_hidden_files() {
        let (_folder, project) = project_with(&[
            "README.md",
            "icon.png",
            "scripts/main.lua",
            "scripts/helpers/util.lua",
            "assets/icon.png",
            "dist/MyMod-0.1.0.zip",
            ".git/HEAD",
            ".luarc.json",
        ]);
        let files: Vec<String> = project
            .mod_files()
            .unwrap()
            .iter()
            .map(|path| path.to_string_lossy().replace('\\', "/"))
            .collect();
        assert_eq!(
            files,
            [
                "assets/icon.png",
                "scripts/helpers/util.lua",
                "scripts/main.lua"
            ]
        );
    }

    #[test]
    fn is_mod_path_matches_mod_files_only() {
        let (folder, project) = project_with(&[]);
        let root = folder.path();
        assert!(project.is_mod_path(&root.join("scripts/main.lua")));
        assert!(project.is_mod_path(&root.join("assets/README.md")));
        assert!(!project.is_mod_path(&root.join("README.md")));
        assert!(!project.is_mod_path(&root.join("dist/MyMod-0.1.0.zip")));
        assert!(!project.is_mod_path(&root.join(".git/index")));
        assert!(!project.is_mod_path(&root.join("scripts/.main.lua.swp")));
        assert!(!project.is_mod_path(std::path::Path::new("/elsewhere/main.lua")));
    }

    #[test]
    fn find_walks_up_from_a_subfolder() {
        let (folder, _project) = project_with(&["scripts/main.lua"]);
        let found = Project::find(&folder.path().join("scripts")).unwrap();
        assert_eq!(found.name(), "MyMod");
    }

    #[test]
    fn find_explains_a_missing_manifest() {
        let folder = tempfile::tempdir().unwrap();
        let error = Project::find(folder.path()).unwrap_err().to_string();
        assert!(error.contains("sgmod new"), "{error}");
    }
}
