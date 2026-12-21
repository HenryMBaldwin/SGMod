//! `sgmod package`: builds the mod's release zip.

use std::io::Write;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use zip::write::SimpleFileOptions;
use zip::{CompressionMethod, DateTime, ZipWriter};

use walkdir::WalkDir;

use crate::project::{PAKS_DIR, Project};

const ICON_SIZE: usize = 256;
/// Folder inside the package that holds the mod's own files.
const MOD_DIR: &str = "mod";

/// Builds dist/<name>-<version>.zip in the project and returns its path.
///
/// # Errors
///
/// Fails with every problem found in the manifest, README.md or icon.png.
pub fn build(project: &Project) -> Result<PathBuf> {
    build_into(project, &project.build_dir())
}

/// Packages every mod project under root into out_dir; fails with every project's problems if any has one.
pub fn build_all(root: &Path, out_dir: &Path) -> Result<Vec<PathBuf>> {
    let projects = find_projects(root)?;
    if projects.is_empty() {
        bail!(
            "no mod projects (folders with a manifest.json) under {}",
            root.display()
        );
    }
    let mut built = Vec::new();
    let mut failures = Vec::new();
    for project in &projects {
        match build_into(project, out_dir) {
            Ok(path) => built.push(path),
            Err(error) => failures.push(format!("{error:#}")),
        }
    }
    if !failures.is_empty() {
        bail!("{}", failures.join("\n"));
    }
    Ok(built)
}

/// The mod projects under root, by folder, skipping build output and hidden folders.
pub fn find_projects(root: &Path) -> Result<Vec<Project>> {
    let mut projects = Vec::new();
    let walker = WalkDir::new(root)
        .sort_by_file_name()
        .into_iter()
        .filter_entry(|entry| {
            let name = entry.file_name().to_string_lossy();
            entry.depth() == 0 || !(name.starts_with('.') || name == "dist" || name == "target")
        });
    for entry in walker {
        let entry = entry.with_context(|| format!("could not read {}", root.display()))?;
        if entry.file_type().is_file() && entry.file_name() == "manifest.json" {
            let folder = entry.path().parent().unwrap_or(root);
            projects.push(Project::find(folder)?);
        }
    }
    Ok(projects)
}

/// build, writing the zip into build_dir.
fn build_into(project: &Project, build_dir: &Path) -> Result<PathBuf> {
    crate::effect::generate(project)?;
    let mut problems = project.manifest.problems();
    let pak_files = project.pak_files()?;
    for entry in &project.manifest.overrides {
        if !pak_files.iter().any(|name| entry.holds(name)) {
            problems.push(format!(
                "override pak {:?} has no files in paks/",
                entry.pak
            ));
        }
    }
    if !project.root.join("README.md").is_file() {
        problems.push("README.md is missing".to_string());
    }
    let icon = project.root.join("icon.png");
    match imagesize::size(&icon) {
        Ok(size) if size.width == ICON_SIZE && size.height == ICON_SIZE => {}
        Ok(size) => problems.push(format!(
            "icon.png is {}x{}; it must be {ICON_SIZE}x{ICON_SIZE}",
            size.width, size.height
        )),
        Err(_) => problems.push(format!(
            "icon.png is missing or not a PNG; it must be a {ICON_SIZE}x{ICON_SIZE} PNG"
        )),
    }
    if !problems.is_empty() {
        bail!(
            "cannot package {}:\n  {}",
            project.name(),
            problems.join("\n  ")
        );
    }

    std::fs::create_dir_all(build_dir)
        .with_context(|| format!("could not create {}", build_dir.display()))?;
    let path = build_dir.join(format!(
        "{}-{}.zip",
        project.name(),
        project.manifest.version_number
    ));
    let file = std::fs::File::create(&path)
        .with_context(|| format!("could not create {}", path.display()))?;
    let mut archive = ZipWriter::new(file);
    let options = SimpleFileOptions::default()
        .compression_method(CompressionMethod::Deflated)
        .last_modified_time(DateTime::default())
        .unix_permissions(0o644);

    for name in [
        "manifest.json",
        "README.md",
        "icon.png",
        "CHANGELOG.md",
        "LICENSE",
    ] {
        let source = project.root.join(name);
        if source.is_file() {
            archive.start_file(name, options)?;
            archive.write_all(&std::fs::read(&source)?)?;
        }
    }
    for relative in project.mod_files()? {
        let name = format!(
            "{MOD_DIR}/{}",
            relative.to_string_lossy().replace('\\', "/")
        );
        archive.start_file(name, options)?;
        archive.write_all(&std::fs::read(project.root.join(&relative))?)?;
    }
    let stored = options.compression_method(CompressionMethod::Stored);
    for name in project.pak_files()? {
        archive.start_file(format!("{PAKS_DIR}/{name}"), stored)?;
        archive.write_all(&std::fs::read(project.paks_dir().join(&name))?)?;
    }
    archive.start_file(format!("{MOD_DIR}/manifest.json"), options)?;
    archive.write_all(&std::fs::read(project.root.join("manifest.json"))?)?;
    archive.start_file(format!("{MOD_DIR}/enabled.txt"), options)?;
    archive.finish()?;
    Ok(path)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::new;

    fn entries(path: &std::path::Path) -> Vec<String> {
        let archive = zip::ZipArchive::new(std::fs::File::open(path).unwrap()).unwrap();
        let mut names: Vec<String> = archive.file_names().map(str::to_string).collect();
        names.sort();
        names
    }

    #[test]
    fn packages_every_project_under_a_folder() {
        let parent = tempfile::tempdir().unwrap();
        new::create(&parent.path().join("mods"), "First").unwrap();
        new::create(&parent.path().join("mods"), "Second").unwrap();
        std::fs::create_dir_all(parent.path().join("mods/First/dist/stale")).unwrap();
        std::fs::write(
            parent.path().join("mods/First/dist/stale/manifest.json"),
            "{}",
        )
        .unwrap();
        let out = parent.path().join("dist");
        let built = build_all(parent.path(), &out).unwrap();
        let names: Vec<String> = built
            .iter()
            .map(|path| path.file_name().unwrap().to_string_lossy().into_owned())
            .collect();
        assert_eq!(names, ["First-0.1.0.zip", "Second-0.1.0.zip"]);
        assert!(built.iter().all(|path| path.starts_with(&out)));
        std::fs::remove_file(parent.path().join("mods/Second/icon.png")).unwrap();
        let error = build_all(parent.path(), &out).unwrap_err().to_string();
        assert!(
            error.contains("Second") && error.contains("icon.png"),
            "{error}"
        );
        assert!(build_all(&parent.path().join("mods/First/scripts"), &out).is_err());
    }

    #[test]
    fn packages_a_new_project_with_the_mod_under_mod() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyMod").unwrap();
        let path = build(&Project::find(&root).unwrap()).unwrap();
        assert!(path.ends_with("dist/MyMod-0.1.0.zip"));
        assert_eq!(
            entries(&path),
            [
                "README.md",
                "icon.png",
                "manifest.json",
                "mod/enabled.txt",
                "mod/manifest.json",
                "mod/scripts/main.lua"
            ]
        );
    }

    #[test]
    fn packages_built_paks_beside_the_mod_and_leaves_out_the_unreal_project() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyMod").unwrap();
        for file in [
            "paks/MyMod_P.pak",
            "paks/MyMod_P.utoc",
            "unreal/NinjaGarden.uproject",
        ] {
            std::fs::create_dir_all(root.join(file).parent().unwrap()).unwrap();
            std::fs::write(root.join(file), "x").unwrap();
        }
        let path = build(&Project::find(&root).unwrap()).unwrap();
        let names = entries(&path);
        assert!(names.contains(&"paks/MyMod_P.pak".to_string()), "{names:?}");
        assert!(
            names.contains(&"paks/MyMod_P.utoc".to_string()),
            "{names:?}"
        );
        assert!(
            !names
                .iter()
                .any(|name| name.contains("unreal") || name.starts_with("mod/paks")),
            "{names:?}"
        );
    }

    #[test]
    fn packages_the_effects_content_declares_and_installing_puts_them_in_the_game() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyMod").unwrap();
        std::fs::write(
            root.join("content.json"),
            r#"{ "items": [ { "id": "Gale", "kind": "seed",
                 "effect": { "modifiers": [ { "attribute": "CritChance", "add": 5 } ] } } ] }"#,
        )
        .unwrap();
        let path = build(&Project::find(&root).unwrap()).unwrap();
        let names = entries(&path);
        for extension in ["pak", "ucas", "utoc"] {
            let name = format!("paks/MyMod_Generated_P.{extension}");
            assert!(names.contains(&name), "{names:?}");
        }
        let (_folder, game) = crate::testing::game();
        let installed = crate::install::install_mod(&std::fs::read(&path).unwrap(), &game).unwrap();
        assert_eq!(installed.paks, 3);
        assert!(
            game.paks_dir()
                .join("MyMod/MyMod_Generated_P.utoc")
                .is_file()
        );
    }

    #[test]
    fn the_same_project_packages_to_the_same_bytes() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyMod").unwrap();
        let project = Project::find(&root).unwrap();
        let first = std::fs::read(build(&project).unwrap()).unwrap();
        let second = std::fs::read(build(&project).unwrap()).unwrap();
        assert_eq!(first, second);
    }

    #[test]
    fn lists_every_problem_before_refusing() {
        let parent = tempfile::tempdir().unwrap();
        let root = new::create(parent.path(), "MyMod").unwrap();
        std::fs::remove_file(root.join("README.md")).unwrap();
        std::fs::write(root.join("icon.png"), "not a png").unwrap();
        let error = build(&Project::find(&root).unwrap())
            .unwrap_err()
            .to_string();
        assert!(
            error.contains("README.md is missing") && error.contains("icon.png"),
            "{error}"
        );
    }
}
