//! What the manager shows and changes, without any UI: the game, the installed mods in load order, and the jobs
//! that run in the background.

use std::path::Path;

use anyhow::{Result, bail};
use sgmod::actions::{self, Update};
use sgmod::fetch::{self, Latest, ModRelease, Repository, Source};
use sgmod::game::Game;
use sgmod::install::{self, ModInfo};
use sgmod::order;

/// The GitHub topic mod repositories carry so the manager can find them.
pub const TOPIC: &str = "serpents-gaze-mod";

pub struct Model {
    pub game: Result<Game, String>,
    pub ue4ss: bool,
    pub library: Option<String>,
    /// Installed mods in load order.
    pub mods: Vec<ModInfo>,
    pub updates: Vec<Update>,
    /// A newer SGMod release than the installed one.
    pub library_update: Option<String>,
    /// One line for each edited copy that load removed because the game's files have changed.
    pub removed: Vec<String>,
}

impl Model {
    /// What was found, for the log.
    pub fn describe(&self) -> String {
        match &self.game {
            Err(error) => format!("error: {error}"),
            Ok(game) => format!(
                "found Serpent's Gaze at {} with {} {}",
                game.root().display(),
                self.mods.len(),
                if self.mods.len() == 1 { "mod" } else { "mods" }
            ),
        }
    }

    pub fn load(game_dir: Option<&Path>) -> Self {
        let mut model = Self {
            game: Game::locate_without_ue4ss(game_dir).map_err(|error| format!("{error:#}")),
            ue4ss: false,
            library: None,
            mods: Vec::new(),
            updates: Vec::new(),
            library_update: None,
            removed: Vec::new(),
        };
        if let Ok(game) = &model.game {
            model.removed = sgmod::overrides::remove_stale(game).unwrap_or_default();
        }
        model.refresh();
        model
    }

    /// Reads the game's state again, putting newly installed mods into the load order.
    pub fn refresh(&mut self) {
        let Ok(game) = &self.game else {
            return;
        };
        self.ue4ss = game.has_ue4ss();
        self.library = install::library_version(game);
        self.mods = if self.ue4ss {
            order::read(game).unwrap_or_default()
        } else {
            Vec::new()
        };
        if self.ue4ss && !self.mods.is_empty() {
            let _ = order::write(game, &self.mods);
        }
        let names: Vec<String> = self.mods.iter().map(|info| info.name.clone()).collect();
        self.updates.retain(|update| {
            names.contains(&update.name)
                && self
                    .mods
                    .iter()
                    .any(|info| info.name == update.name && info.version == update.installed)
        });
    }

    pub fn game(&self) -> Result<&Game> {
        match &self.game {
            Ok(game) => Ok(game),
            Err(error) => bail!("{error}"),
        }
    }

    /// Moves the mod at from to index to, refusing an order that puts a mod before one it depends on.
    pub fn move_mod(&mut self, from: usize, to: usize) -> Result<()> {
        if from >= self.mods.len() || to >= self.mods.len() || from == to {
            return Ok(());
        }
        let mut reordered = self.mods.clone();
        let moved = reordered.remove(from);
        reordered.insert(to, moved);
        if let Some(problem) = order::check(&reordered) {
            bail!("{problem}");
        }
        order::write(self.game()?, &reordered)?;
        self.mods = reordered;
        Ok(())
    }

    pub fn set_enabled(&mut self, index: usize, enabled: bool) -> Result<()> {
        let mut changed = self.mods.clone();
        let Some(info) = changed.get_mut(index) else {
            return Ok(());
        };
        info.enabled = enabled;
        order::write(self.game()?, &changed)?;
        self.mods = changed;
        Ok(())
    }

    pub fn remove(&mut self, name: &str) -> Result<()> {
        install::remove(name, self.game()?)?;
        self.refresh();
        Ok(())
    }

    pub fn is_installed(&self, name: &str) -> bool {
        self.mods
            .iter()
            .any(|info| info.name.eq_ignore_ascii_case(name))
    }

    /// Pins the mod to a version, or with None unpins it.
    pub fn set_pin(&mut self, name: &str, version: Option<&str>) -> Result<()> {
        actions::set_pin(self.game()?, name, version)?;
        self.updates.retain(|update| update.name != name);
        self.refresh();
        Ok(())
    }

    pub fn update_for(&self, name: &str) -> Option<&Update> {
        self.updates.iter().find(|update| update.name == name)
    }
}

/// Work that talks to GitHub or rewrites the game folder, run off the UI thread.
#[derive(Debug, Clone)]
pub enum Job {
    InstallUe4ss,
    SetupLibrary,
    Install(String),
    /// Packages the mod project in the folder, then installs it.
    InstallProject(std::path::PathBuf),
    CheckUpdates,
    ApplyUpdates(Vec<Update>),
    Search,
    ListMods(String),
    /// Lists the releases of an installed mod from its GitHub source.
    Versions {
        name: String,
        source: String,
    },
    /// Installs one release of an installed mod, pinned to it or not.
    InstallVersion {
        name: String,
        source: String,
        version: String,
        pin: bool,
    },
}

impl Job {
    /// What the job is doing, for the status line.
    pub fn label(&self) -> String {
        match self {
            Job::InstallUe4ss => "Installing UE4SS".to_string(),
            Job::SetupLibrary => "Installing SGMod".to_string(),
            Job::Install(source) => format!("Installing {source}"),
            Job::InstallProject(folder) => format!("Packaging and installing {}", folder.display()),
            Job::CheckUpdates => "Checking for updates".to_string(),
            Job::ApplyUpdates(updates) => format!("Updating {} mods", updates.len()),
            Job::Search => "Searching GitHub".to_string(),
            Job::ListMods(repo) => format!("Reading {repo}'s releases"),
            Job::Versions { name, .. } => format!("Reading {name}'s releases"),
            Job::InstallVersion { name, version, .. } => format!("Installing {name} {version}"),
        }
    }
}

/// What a finished job found or did.
#[derive(Debug)]
pub enum Done {
    /// Lines for the log; the game folder changed.
    Changed(Vec<String>),
    Updates {
        updates: Vec<Update>,
        library: Option<String>,
        failed: Vec<(String, String)>,
    },
    Search(Vec<Repository>),
    Mods {
        repo: String,
        mods: Vec<Latest>,
    },
    Versions {
        name: String,
        releases: Vec<ModRelease>,
    },
}

/// Runs a job against the game.
pub fn run(job: Job, game: &Game) -> Result<Done> {
    match job {
        Job::InstallUe4ss => {
            let from = actions::install_ue4ss(game)?;
            let mut lines = vec![format!("installed UE4SS from {from}")];
            if cfg!(target_os = "linux") {
                lines.push(actions::PROTON_LAUNCH_OPTION.to_string());
            }
            Ok(Done::Changed(lines))
        }
        Job::SetupLibrary => {
            let library = actions::setup_library(game, actions::SGMOD_SOURCE)?;
            let mut lines = vec![format!(
                "installed SGMod {} from {}",
                library.version, library.from
            )];
            lines.extend(library.left_out);
            Ok(Done::Changed(lines))
        }
        Job::Install(source) => Ok(Done::Changed(
            actions::install_with_dependencies(game, source.trim())?.summary(),
        )),
        Job::InstallProject(folder) => {
            let project = sgmod::project::Project::find(&folder)?;
            let zip = sgmod::package::build(&project)?;
            let mut lines = vec![format!("packaged {}", zip.display())];
            lines.extend(
                actions::install_with_dependencies(game, &zip.display().to_string())?.summary(),
            );
            Ok(Done::Changed(lines))
        }
        Job::CheckUpdates => {
            let check = actions::check_updates(game)?;
            let library = match (
                install::library_version(game),
                Source::parse(actions::SGMOD_SOURCE)?,
            ) {
                (Some(installed), Source::GitHub(github)) => fetch::latest(&github)
                    .ok()
                    .filter(|latest| {
                        semver::Version::parse(&installed)
                            .is_ok_and(|installed| latest.version > installed)
                    })
                    .map(|latest| latest.version.to_string()),
                _ => None,
            };
            Ok(Done::Updates {
                updates: check.updates,
                library,
                failed: check.failed,
            })
        }
        Job::ApplyUpdates(updates) => {
            let mut lines = Vec::new();
            for update in &updates {
                match actions::apply_update(game, update) {
                    Ok(outcome) => lines.extend(outcome.summary()),
                    Err(error) => lines.push(format!(
                        "error: could not update {}: {error:#}",
                        update.name
                    )),
                }
            }
            Ok(Done::Changed(lines))
        }
        Job::Search => Ok(Done::Search(fetch::search_topic(TOPIC)?)),
        Job::Versions { name, source } => {
            let Source::GitHub(github) = Source::parse(&source)? else {
                bail!("{name} was not installed from GitHub");
            };
            Ok(Done::Versions {
                releases: fetch::versions(&github)?,
                name,
            })
        }
        Job::InstallVersion {
            name,
            source,
            version,
            pin,
        } => {
            let Source::GitHub(github) = Source::parse(&source)? else {
                bail!("{name} was not installed from GitHub");
            };
            let wanted = fetch::GitHubMod {
                version: Some(version),
                ..github
            };
            let mut lines =
                actions::install_with_dependencies(game, &wanted.to_source())?.summary();
            if !pin {
                actions::set_pin(game, &name, None)?;
            } else {
                lines.push(format!(
                    "pinned {name} to {}",
                    wanted.version.unwrap_or_default()
                ));
            }
            Ok(Done::Changed(lines))
        }
        Job::ListMods(repo) => {
            let Some((owner, name)) = repo.split_once('/') else {
                bail!("{repo} is not owner/repo");
            };
            Ok(Done::Mods {
                mods: fetch::list_mods(owner, name)?,
                repo,
            })
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Write;

    fn packaged(name: &str, dependencies: &[&str]) -> Vec<u8> {
        let manifest = serde_json::json!({
            "name": name,
            "version_number": "1.0.0",
            "website_url": "",
            "description": "",
            "dependencies": dependencies,
        })
        .to_string();
        let mut bytes = std::io::Cursor::new(Vec::new());
        let mut zip = zip::ZipWriter::new(&mut bytes);
        let options = zip::write::SimpleFileOptions::default();
        for (path, contents) in [
            ("manifest.json", manifest.as_str()),
            ("mod/scripts/main.lua", ""),
        ] {
            zip.start_file(path, options).unwrap();
            zip.write_all(contents.as_bytes()).unwrap();
        }
        zip.finish().unwrap();
        bytes.into_inner()
    }

    fn mock_game() -> (tempfile::TempDir, Model) {
        let folder = tempfile::tempdir().unwrap();
        let win64 = folder.path().join("NinjaGarden/Binaries/Win64");
        std::fs::create_dir_all(win64.join("ue4ss/Mods")).unwrap();
        std::fs::write(win64.join("dwmapi.dll"), "").unwrap();
        std::fs::write(win64.join("ue4ss/UE4SS.dll"), "").unwrap();
        std::fs::write(
            win64.join("ue4ss/Mods/mods.txt"),
            "Other : 1\n\n; Built-in keybinds, do not move up!\nKeybinds : 0\n",
        )
        .unwrap();
        let game = Game::locate(Some(folder.path())).unwrap();
        install::install_mod(&packaged("Base", &[]), &game).unwrap();
        install::install_mod(&packaged("Addon", &["someone-Base-1.0.0"]), &game).unwrap();
        install::install_mod(&packaged("Zed", &[]), &game).unwrap();
        let model = Model::load(Some(folder.path()));
        (folder, model)
    }

    fn names(model: &Model) -> Vec<&str> {
        model.mods.iter().map(|info| info.name.as_str()).collect()
    }

    #[test]
    fn loads_new_mods_after_their_dependencies_into_mods_txt() {
        let (_folder, model) = mock_game();
        assert_eq!(names(&model), ["Base", "Addon", "Zed"]);
        let mods_txt =
            std::fs::read_to_string(model.game().unwrap().mods_dir().join("mods.txt")).unwrap();
        assert_eq!(
            mods_txt,
            "Other : 1\n\nBase : 1\nAddon : 1\nZed : 1\n\n; Built-in keybinds, do not move up!\nKeybinds : 0\n"
        );
    }

    #[test]
    fn packages_and_installs_a_project_folder() {
        let (folder, mut model) = mock_game();
        let project = sgmod::new::create(folder.path(), "Local").unwrap();
        let Done::Changed(lines) =
            run(Job::InstallProject(project), model.game().unwrap()).unwrap()
        else {
            panic!("installing changes the game");
        };
        assert!(lines[0].starts_with("packaged "), "{lines:?}");
        assert!(
            lines[1].starts_with("installed Local 0.1.0 from "),
            "{lines:?}"
        );
        model.refresh();
        assert_eq!(names(&model), ["Base", "Addon", "Zed", "Local"]);
    }

    #[test]
    fn moves_toggles_and_removes_mods() {
        let (folder, mut model) = mock_game();
        assert!(model.move_mod(1, 0).is_err());
        assert_eq!(names(&model), ["Base", "Addon", "Zed"]);
        model.move_mod(2, 0).unwrap();
        model.set_enabled(1, false).unwrap();
        let reloaded = Model::load(Some(folder.path()));
        assert_eq!(names(&reloaded), ["Zed", "Base", "Addon"]);
        assert!(!reloaded.mods[1].enabled);
        model.remove("Zed").unwrap();
        assert_eq!(names(&model), ["Base", "Addon"]);
    }
}
