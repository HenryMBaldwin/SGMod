//! `sgmod package`: builds the Thunderstore zip.

use std::io::Write;
use std::path::PathBuf;

use anyhow::{Context, Result, bail};
use zip::write::SimpleFileOptions;
use zip::{CompressionMethod, DateTime, ZipWriter};

use crate::project::Project;

const ICON_SIZE: usize = 256;
/// Folder inside the package that holds the mod's own files.
const MOD_DIR: &str = "mod";

/// Builds dist/<name>-<version>.zip and returns its path.
///
/// # Errors
///
/// Fails with every problem found when the manifest, README.md or icon.png breaks Thunderstore's rules.
pub fn build(project: &Project) -> Result<PathBuf> {
    let mut problems = project.manifest.problems();
    if !project.root.join("README.md").is_file() {
        problems.push("README.md is missing".to_string());
    }
    let icon = project.root.join("icon.png");
    match imagesize::size(&icon) {
        Ok(size) if size.width == ICON_SIZE && size.height == ICON_SIZE => {}
        Ok(size) => problems.push(format!(
            "icon.png is {}x{}; Thunderstore needs {ICON_SIZE}x{ICON_SIZE}",
            size.width, size.height
        )),
        Err(_) => problems.push(format!(
            "icon.png is missing or not a PNG; Thunderstore needs a {ICON_SIZE}x{ICON_SIZE} PNG"
        )),
    }
    if !problems.is_empty() {
        bail!(
            "cannot package {}:\n  {}",
            project.name(),
            problems.join("\n  ")
        );
    }

    let build_dir = project.build_dir();
    std::fs::create_dir_all(&build_dir)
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
    fn packages_a_new_project_in_thunderstore_layout() {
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
