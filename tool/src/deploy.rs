//! `sgmod dev`: copies a project's mod files into the game.

use std::collections::BTreeSet;
use std::path::{Path, PathBuf};
use std::sync::mpsc;
use std::time::Duration;

use anyhow::{Context, Result};
use notify::{RecursiveMode, Watcher};
use walkdir::WalkDir;

use crate::game::Game;
use crate::overrides::{self, Override};
use crate::project::Project;

/// Files the player or the mod creates in the installed folder, which a deploy keeps.
pub const KEPT_FILES: [&str; 3] = ["config.lua", "state.lua", "state.lua.tmp"];
/// How long to wait for an editor to finish writing before copying, since one save can touch several files.
const MANIFEST_FILE: &str = "manifest.json";
const SETTLE_TIME: Duration = Duration::from_millis(200);

#[derive(Debug, Default, PartialEq)]
pub struct DeployReport {
    pub copied: usize,
    pub removed: usize,
    /// Pak files copied into or removed from the game's pak folder.
    pub paks: usize,
    /// A line for each edited copy of a game asset it left out.
    pub left_out: Vec<String>,
}

/// Mirrors the project's mod files into the game's Mods folder, with enabled.txt so UE4SS starts the mod.
pub fn deploy(project: &Project, game: &Game) -> Result<DeployReport> {
    crate::effect::generate(project)?;
    let target = game.mods_dir().join(project.name());
    let mut report = DeployReport::default();
    let files = project.mod_files()?;
    let wanted: BTreeSet<PathBuf> = files
        .iter()
        .cloned()
        .chain([PathBuf::from("enabled.txt"), PathBuf::from(MANIFEST_FILE)])
        .collect();

    for relative in &files {
        let source = project.root.join(relative);
        let destination = target.join(relative);
        let contents = std::fs::read(&source)
            .with_context(|| format!("could not read {}", source.display()))?;
        if std::fs::read(&destination).ok().as_deref() != Some(contents.as_slice()) {
            if let Some(parent) = destination.parent() {
                std::fs::create_dir_all(parent)
                    .with_context(|| format!("could not create {}", parent.display()))?;
            }
            std::fs::write(&destination, contents)
                .with_context(|| format!("could not write {}", destination.display()))?;
            report.copied += 1;
        }
    }
    let manifest = std::fs::read(project.root.join(MANIFEST_FILE))?;
    if std::fs::read(target.join(MANIFEST_FILE)).ok().as_deref() != Some(manifest.as_slice()) {
        std::fs::write(target.join(MANIFEST_FILE), manifest)
            .with_context(|| format!("could not write {}", target.display()))?;
        report.copied += 1;
    }
    let enabled = target.join("enabled.txt");
    if !enabled.exists() {
        std::fs::write(&enabled, "")
            .with_context(|| format!("could not write {}", enabled.display()))?;
    }

    for entry in WalkDir::new(&target).min_depth(1).contents_first(true) {
        let entry = entry?;
        let relative = entry.path().strip_prefix(&target)?;
        if entry.file_type().is_file() && !wanted.contains(relative) && !is_kept(relative) {
            std::fs::remove_file(entry.path())?;
            report.removed += 1;
        } else if entry.file_type().is_dir() && std::fs::read_dir(entry.path())?.next().is_none() {
            std::fs::remove_dir(entry.path())?;
        }
    }
    let overrides = &project.manifest.overrides;
    overrides::check_owners(project.name(), overrides, game)?;
    let stale = overrides::stale(overrides, game)?;
    report.paks = deploy_paks(project, game, &stale)?;
    report.left_out = stale.iter().map(|entry| entry.left_out()).collect();
    Ok(report)
}

/// Mirrors the project's paks/ but those of stale overrides into the mod's folder of paks in the game; returns how
/// many files it copied or removed.
fn deploy_paks(project: &Project, game: &Game, stale: &[&Override]) -> Result<usize> {
    let mut names = project.pak_files()?;
    names.retain(|name| !stale.iter().any(|entry| entry.holds(name)));
    let target = game.mod_paks_dir(project.name());
    let mut changed = 0;
    if !names.is_empty() {
        std::fs::create_dir_all(&target)
            .with_context(|| format!("could not create {}", target.display()))?;
    }
    for name in &names {
        let contents = std::fs::read(project.paks_dir().join(name))?;
        let destination = target.join(name);
        if std::fs::read(&destination).ok().as_deref() != Some(contents.as_slice()) {
            std::fs::write(&destination, contents)
                .with_context(|| format!("could not write {}", destination.display()))?;
            changed += 1;
        }
    }
    if target.is_dir() {
        for entry in std::fs::read_dir(&target)? {
            let path = entry?.path();
            let name = path
                .file_name()
                .unwrap_or_default()
                .to_string_lossy()
                .into_owned();
            if !names.contains(&name) {
                std::fs::remove_file(&path)
                    .with_context(|| format!("could not remove {}", path.display()))?;
                changed += 1;
            }
        }
        if names.is_empty() {
            std::fs::remove_dir(&target)?;
        }
    }
    Ok(changed)
}

fn is_kept(relative: &Path) -> bool {
    let top_level = relative
        .parent()
        .is_none_or(|parent| parent.as_os_str().is_empty());
    let name = relative.file_name().unwrap_or_default().to_string_lossy();
    top_level && (KEPT_FILES.contains(&name.as_ref()) || name.ends_with(".log"))
}

/// Deploys once, then again each time a file in the project changes, until interrupted.
pub fn watch(
    project: &Project,
    game: &Game,
    mut on_deploy: impl FnMut(Result<DeployReport>),
) -> Result<()> {
    on_deploy(deploy(project, game));
    let (sender, receiver) = mpsc::channel();
    let mut watcher = notify::recommended_watcher(sender)?;
    watcher.watch(&project.root, RecursiveMode::Recursive)?;
    while let Ok(event) = receiver.recv() {
        if !changes_mod_files(project, &event) {
            continue;
        }
        while receiver.recv_timeout(SETTLE_TIME).is_ok() {}
        on_deploy(deploy(project, game));
    }
    Ok(())
}

/// Whether a file event created, changed or removed one of the mod's files; reads do not count.
fn changes_mod_files(project: &Project, event: &notify::Result<notify::Event>) -> bool {
    let Ok(event) = event else { return false };
    let writes = matches!(
        event.kind,
        notify::EventKind::Create(_) | notify::EventKind::Modify(_) | notify::EventKind::Remove(_)
    );
    writes
        && event
            .paths
            .iter()
            .any(|path| project.is_mod_path(path) || project.is_pak_path(path))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::manifest::Manifest;

    fn setup() -> (tempfile::TempDir, Project, Game) {
        let folder = tempfile::tempdir().unwrap();
        let project_root = folder.path().join("MyMod");
        std::fs::create_dir_all(project_root.join("scripts")).unwrap();
        std::fs::write(
            project_root.join("manifest.json"),
            Manifest::new("MyMod").to_json(),
        )
        .unwrap();
        std::fs::write(project_root.join("README.md"), "readme").unwrap();
        std::fs::write(project_root.join("scripts/main.lua"), "-- v1").unwrap();
        let game_root = folder.path().join("game");
        std::fs::create_dir_all(game_root.join("NinjaGarden/Binaries/Win64/ue4ss/Mods")).unwrap();
        let project = Project::find(&project_root).unwrap();
        let game = Game::locate(Some(&game_root)).unwrap();
        (folder, project, game)
    }

    #[test]
    fn copies_mod_files_and_enables_the_mod() {
        let (_folder, project, game) = setup();
        let report = deploy(&project, &game).unwrap();
        let installed = game.mods_dir().join("MyMod");
        assert_eq!(
            report,
            DeployReport {
                copied: 2,
                removed: 0,
                paks: 0,
                left_out: Vec::new()
            }
        );
        assert!(installed.join("manifest.json").is_file());
        assert_eq!(
            std::fs::read_to_string(installed.join("scripts/main.lua")).unwrap(),
            "-- v1"
        );
        assert!(installed.join("enabled.txt").is_file());
        assert!(!installed.join("README.md").exists());
    }

    #[test]
    fn a_second_deploy_copies_only_changes_and_removes_deleted_files() {
        let (_folder, project, game) = setup();
        std::fs::write(project.root.join("scripts/extra.lua"), "-- extra").unwrap();
        deploy(&project, &game).unwrap();
        assert_eq!(deploy(&project, &game).unwrap(), DeployReport::default());

        std::fs::remove_file(project.root.join("scripts/extra.lua")).unwrap();
        std::fs::write(project.root.join("scripts/main.lua"), "-- v2").unwrap();
        assert_eq!(
            deploy(&project, &game).unwrap(),
            DeployReport {
                copied: 1,
                removed: 1,
                paks: 0,
                left_out: Vec::new()
            }
        );
        assert!(!game.mods_dir().join("MyMod/scripts/extra.lua").exists());
    }

    #[test]
    fn mirrors_paks_into_the_games_pak_folder() {
        let (_folder, project, game) = setup();
        std::fs::create_dir_all(project.paks_dir()).unwrap();
        std::fs::write(project.paks_dir().join("MyMod_P.pak"), "v1").unwrap();
        std::fs::write(project.paks_dir().join("MyMod_P.utoc"), "v1").unwrap();
        assert_eq!(deploy(&project, &game).unwrap().paks, 2);
        assert_eq!(deploy(&project, &game).unwrap().paks, 0);
        let folder = game.mod_paks_dir("MyMod");
        assert!(folder.join("MyMod_P.utoc").is_file());

        std::fs::write(project.paks_dir().join("MyMod_P.pak"), "v2").unwrap();
        std::fs::remove_file(project.paks_dir().join("MyMod_P.utoc")).unwrap();
        assert_eq!(deploy(&project, &game).unwrap().paks, 2);
        assert_eq!(
            std::fs::read_to_string(folder.join("MyMod_P.pak")).unwrap(),
            "v2"
        );
        assert!(!folder.join("MyMod_P.utoc").exists());

        std::fs::remove_dir_all(project.paks_dir()).unwrap();
        assert_eq!(deploy(&project, &game).unwrap().paks, 1);
        assert!(!folder.exists());
    }

    #[test]
    fn keeps_the_players_config_state_and_logs() {
        let (_folder, project, game) = setup();
        let installed = game.mods_dir().join("MyMod");
        std::fs::create_dir_all(&installed).unwrap();
        for file in ["config.lua", "state.lua", "MyMod.log"] {
            std::fs::write(installed.join(file), "keep").unwrap();
        }
        std::fs::create_dir_all(installed.join("old")).unwrap();
        std::fs::write(installed.join("old/stale.lua"), "stale").unwrap();
        let report = deploy(&project, &game).unwrap();
        assert_eq!(report.removed, 1);
        for file in ["config.lua", "state.lua", "MyMod.log"] {
            assert!(installed.join(file).is_file(), "{file} was removed");
        }
        assert!(!installed.join("old").exists());
    }
}
