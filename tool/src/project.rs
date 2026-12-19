//! A mod project: a folder with manifest.json and the mod's files.

use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use ignore::gitignore::{Gitignore, GitignoreBuilder};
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
/// Built paks, packaged beside the mod's files and installed into the game's pak folder.
pub const PAKS_DIR: &str = "paks";
/// The mod's Unreal project, which sgmod pak builds paks from; never packaged.
pub const UNREAL_DIR: &str = "unreal";
/// Files at the project root whose patterns keep files out of the mod.
const IGNORE_FILES: [&str; 2] = [".gitignore", ".sgmodignore"];
/// Files UnrealPak writes for one pak.
const PAK_EXTENSIONS: [&str; 3] = ["pak", "utoc", "ucas"];

#[derive(Debug)]
pub struct Project {
    pub root: PathBuf,
    pub manifest: Manifest,
    ignored: Gitignore,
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
                    ignored: ignore_patterns(folder)?,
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

    pub fn paks_dir(&self) -> PathBuf {
        self.root.join(PAKS_DIR)
    }

    pub fn unreal_dir(&self) -> PathBuf {
        self.root.join(UNREAL_DIR)
    }

    /// The pak files in paks/, by name.
    pub fn pak_files(&self) -> Result<Vec<String>> {
        let folder = self.paks_dir();
        if !folder.is_dir() {
            return Ok(Vec::new());
        }
        let mut names = Vec::new();
        for entry in std::fs::read_dir(&folder)
            .with_context(|| format!("could not read {}", folder.display()))?
        {
            let path = entry?.path();
            let is_pak = path
                .extension()
                .is_some_and(|extension| PAK_EXTENSIONS.iter().any(|pak| extension == *pak));
            if path.is_file() && is_pak {
                names.push(
                    path.file_name()
                        .unwrap_or_default()
                        .to_string_lossy()
                        .into_owned(),
                );
            }
        }
        names.sort();
        Ok(names)
    }

    /// Whether path, inside the project, is one of the built paks or the folder that holds them.
    pub fn is_pak_path(&self, path: &Path) -> bool {
        path.strip_prefix(&self.root)
            .ok()
            .and_then(|relative| relative.components().next())
            .is_some_and(|first| first.as_os_str() == PAKS_DIR)
    }

    /// The mod's own files, relative to the project root and sorted: everything except package files, the build
    /// folder, paks, the Unreal project, hidden files and what .gitignore or .sgmodignore names.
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
        ![BUILD_DIR, PAKS_DIR, UNREAL_DIR].contains(&first.as_str())
            && !package_file
            && !names.iter().any(|name| name.starts_with('.'))
            && !self
                .ignored
                .matched_path_or_any_parents(relative, path.is_dir())
                .is_ignore()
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

fn ignore_patterns(root: &Path) -> Result<Gitignore> {
    let mut builder = GitignoreBuilder::new(root);
    for name in IGNORE_FILES {
        let path = root.join(name);
        if path.is_file()
            && let Some(err) = builder.add(&path)
        {
            bail!("could not read {}: {err}", path.display());
        }
    }
    builder
        .build()
        .with_context(|| format!("could not read the ignore files in {}", root.display()))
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
            "paks/MyMod_P.pak",
            "unreal/NinjaGarden.uproject",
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
    fn mod_files_leave_out_what_the_ignore_files_name() {
        let (folder, _project) = project_with(&[
            "content.json",
            "tools/build.sh",
            "build/SK_Hat.fbx",
            "notes/todo.txt",
        ]);
        std::fs::write(folder.path().join(".gitignore"), "/build/\n").unwrap();
        std::fs::write(folder.path().join(".sgmodignore"), "tools/\n*.txt\n").unwrap();
        let project = Project::find(folder.path()).unwrap();
        let files: Vec<String> = project
            .mod_files()
            .unwrap()
            .iter()
            .map(|path| path.to_string_lossy().replace('\\', "/"))
            .collect();
        assert_eq!(files, ["content.json"]);
        assert!(!project.is_mod_path(&folder.path().join("tools/build.sh")));
    }

    #[test]
    fn is_mod_path_matches_mod_files_only() {
        let (folder, project) = project_with(&[]);
        let root = folder.path();
        assert!(project.is_mod_path(&root.join("scripts/main.lua")));
        assert!(project.is_mod_path(&root.join("assets/README.md")));
        assert!(!project.is_mod_path(&root.join("README.md")));
        assert!(!project.is_mod_path(&root.join("dist/MyMod-0.1.0.zip")));
        assert!(!project.is_mod_path(&root.join("paks/MyMod_P.pak")));
        assert!(!project.is_mod_path(&root.join("unreal/Content/Mods/MyMod/SM_Hat.uasset")));
        assert!(!project.is_mod_path(&root.join(".git/index")));
        assert!(!project.is_mod_path(&root.join("scripts/.main.lua.swp")));
        assert!(!project.is_mod_path(std::path::Path::new("/elsewhere/main.lua")));
    }

    #[test]
    fn pak_files_are_the_unreal_pak_files_in_paks() {
        let (folder, project) = project_with(&[
            "paks/MyMod_P.utoc",
            "paks/MyMod_P.pak",
            "paks/MyMod_P.ucas",
            "paks/notes.txt",
            "paks/old/Other_P.pak",
        ]);
        assert_eq!(
            project.pak_files().unwrap(),
            ["MyMod_P.pak", "MyMod_P.ucas", "MyMod_P.utoc"]
        );
        assert!(project.is_pak_path(&folder.path().join("paks/MyMod_P.pak")));
        assert!(!project.is_pak_path(&folder.path().join("scripts/main.lua")));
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
