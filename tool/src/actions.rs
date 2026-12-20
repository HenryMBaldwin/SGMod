//! The steps a player takes, shared by the command line and the mod manager: install UE4SS, set up SGMod, install
//! mods with their dependencies.

use std::collections::BTreeSet;

use anyhow::Result;

use crate::fetch::{self, GitHubMod, Source};
use crate::game::Game;
use crate::install::{self, Installed};

/// Where SGMod itself is released.
pub const SGMOD_SOURCE: &str = "HenryMBaldwin/sgmod:SGMod";
pub const UE4SS_RELEASE_PAGE: &str =
    "https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/experimental-latest";
const SGMOD_NAME: &str = "SGMod";
/// What players are told before UE4SS's experimental build is installed for them.
pub const UE4SS_WARNING: &str = "SGMod needs a UE4SS build newer than v4.0.0. sgmod can install UE4SS's current \
experimental build from https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/experimental-latest. Experimental builds \
change with every UE4SS commit and may not have been tested with SGMod.";
/// What Linux players must do once so Steam loads UE4SS through Proton.
pub const PROTON_LAUNCH_OPTION: &str = "On Linux, Steam must load UE4SS through Proton: in Steam, right-click the \
game, choose Properties, and set its launch options to: WINEDLLOVERRIDES=\"dwmapi=n,b\" %command%";

/// What installing SGMod did.
#[derive(Debug)]
pub struct LibraryInstalled {
    pub version: String,
    pub previous: Option<String>,
    pub from: String,
    /// One line for each of SGMod's edited copies left out because the game's files have changed.
    pub left_out: Vec<String>,
}

/// One mod installed by install_with_dependencies.
#[derive(Debug)]
pub struct ModInstalled {
    pub installed: Installed,
    pub from: String,
    /// The mod that needed it, when it was installed as a dependency.
    pub needed_by: Option<String>,
    /// Where it came from on GitHub, as owner/repo:ModName, which later updates use.
    pub source: Option<String>,
}

/// A mod with a newer release than the installed one.
#[derive(Debug, Clone, PartialEq)]
pub struct Update {
    pub name: String,
    pub installed: String,
    pub latest: String,
    pub source: String,
}

/// The result of checking installed mods for updates.
#[derive(Debug, Default)]
pub struct UpdateCheck {
    pub updates: Vec<Update>,
    /// Mods whose source could not be checked, with the reason.
    pub failed: Vec<(String, String)>,
}

/// A dependency that could not be installed.
#[derive(Debug)]
pub struct Unresolved {
    pub needed_by: String,
    pub dependency: String,
    pub reason: String,
}

/// A dependency still to install: who needs it, its name, and the repository the mod that needs it came from.
struct Pending {
    needed_by: String,
    dependency: String,
    repository: Option<(String, String)>,
}

/// The dependencies an installed mod is missing.
fn missing_of(installed: &Installed, repository: &Option<(String, String)>) -> Vec<Pending> {
    installed
        .missing
        .iter()
        .map(|dependency| Pending {
            needed_by: installed.name.clone(),
            dependency: dependency.clone(),
            repository: repository.clone(),
        })
        .collect()
}

#[derive(Debug, Default)]
pub struct InstallOutcome {
    pub installed: Vec<ModInstalled>,
    pub unresolved: Vec<Unresolved>,
}

impl InstallOutcome {
    /// One line per thing that happened; problems start with "warning:" or "error:".
    pub fn summary(&self) -> Vec<String> {
        let mut lines = Vec::new();
        for done in &self.installed {
            let installed = &done.installed;
            let reason = done
                .needed_by
                .as_ref()
                .map(|needed_by| format!(", needed by {needed_by}"))
                .unwrap_or_default();
            lines.push(match &installed.previous {
                Some(previous) => format!(
                    "upgraded {} {previous} to {} from {}{reason}",
                    installed.name, installed.version, done.from
                ),
                None => format!(
                    "installed {} {} from {}{reason}",
                    installed.name, installed.version, done.from
                ),
            });
            if installed.paks > 0 {
                lines.push(format!(
                    "{} pak files for {}; the game loads them when it next starts",
                    installed.paks, installed.name
                ));
            }
            lines.extend(installed.left_out.iter().cloned());
            match &installed.tags {
                Ok(Some(declared)) if declared.added > 0 => lines.push(format!(
                    "wrote {} new gameplay tags for {}",
                    declared.added, installed.name
                )),
                Ok(_) => {}
                Err(error) => lines.push(format!(
                    "error: could not write the gameplay tags for {}: {error:#}",
                    installed.name
                )),
            }
        }
        for missing in &self.unresolved {
            lines.push(format!(
                "warning: {} needs {}, which is not installed: {}",
                missing.needed_by, missing.dependency, missing.reason
            ));
        }
        lines
    }
}

/// Installs UE4SS's current experimental build next to the game's executable; returns where it came from.
pub fn install_ue4ss(game: &Game) -> Result<String> {
    let fetched = fetch::fetch_tagged("UE4SS-RE", "RE-UE4SS", "experimental-latest", "UE4SS_")?;
    install::install_ue4ss(&fetched.bytes, game)?;
    Ok(fetched.from)
}

/// Installs or upgrades SGMod from source; a GitHub repository without a mod name means its SGMod release file.
pub fn setup_library(game: &Game, source: &str) -> Result<LibraryInstalled> {
    let mut source = Source::parse(source)?;
    if let Source::GitHub(github) = &mut source {
        github
            .mod_name
            .get_or_insert_with(|| SGMOD_NAME.to_string());
    }
    let previous = install::library_version(game);
    let fetched = fetch::fetch(&source)?;
    let files = install::install_library(&fetched.bytes, game)?;
    Ok(LibraryInstalled {
        version: files.version,
        previous,
        from: fetched.from,
        left_out: files.left_out,
    })
}

/// Records where an installed mod came from, by its own name, keeping a named version as a pin.
fn record_source(game: &Game, name: &str, github: &GitHubMod) -> Result<String> {
    let source = GitHubMod {
        mod_name: Some(name.to_string()),
        version: github
            .version
            .as_ref()
            .map(|version| version.trim_start_matches('v').to_string()),
        ..github.clone()
    }
    .to_source();
    install::write_source(game, name, &source)?;
    Ok(source)
}

/// Pins an installed GitHub mod to a version, which updates then leave alone, or with None unpins it.
pub fn set_pin(game: &Game, name: &str, version: Option<&str>) -> Result<String> {
    let Some(info) = install::list(game)?
        .into_iter()
        .find(|info| info.name == name)
    else {
        anyhow::bail!("{name} is not installed");
    };
    let Some(Ok(Source::GitHub(github))) = info.source.as_deref().map(Source::parse) else {
        anyhow::bail!(
            "{name} was not installed from GitHub, so it has no newer releases to pin against"
        );
    };
    let source = GitHubMod {
        version: version.map(|version| version.trim_start_matches('v').to_string()),
        ..github
    }
    .to_source();
    install::write_source(game, name, &source)?;
    Ok(source)
}

/// Checks every mod installed from GitHub for a newer release.
pub fn check_updates(game: &Game) -> Result<UpdateCheck> {
    let mut check = UpdateCheck::default();
    for info in install::list(game)? {
        let Some(source) = info.source else {
            continue;
        };
        let latest = match Source::parse(&source) {
            Ok(Source::GitHub(github)) => fetch::latest(&github),
            Ok(_) => continue,
            Err(error) => Err(error),
        };
        match latest {
            Ok(latest) => {
                let newer = semver::Version::parse(&info.version)
                    .map_or(true, |installed| latest.version > installed);
                if newer {
                    check.updates.push(Update {
                        name: info.name,
                        installed: info.version,
                        latest: latest.version.to_string(),
                        source,
                    });
                }
            }
            Err(error) => check.failed.push((info.name, format!("{error:#}"))),
        }
    }
    Ok(check)
}

/// Installs the newest release of an update, with any dependencies it now needs.
pub fn apply_update(game: &Game, update: &Update) -> Result<InstallOutcome> {
    install_with_dependencies(game, &update.source)
}

/// Installs a mod, then the dependencies it is missing when it came from GitHub: each is looked for in the same
/// repository first, then at github.com/<Owner>/<Name>.
pub fn install_with_dependencies(game: &Game, source: &str) -> Result<InstallOutcome> {
    let mut outcome = InstallOutcome::default();
    let parsed = Source::parse(source)?;
    let fetched = fetch::fetch(&parsed)?;
    let installed = install::install_mod(&fetched.bytes, game)?;
    let recorded = match &parsed {
        Source::GitHub(github) => Some(record_source(game, &installed.name, github)?),
        _ => None,
    };
    let mut seen: BTreeSet<String> = BTreeSet::from([installed.name.clone()]);
    let mut pending = missing_of(&installed, &fetched.repository);
    outcome.installed.push(ModInstalled {
        installed,
        from: fetched.from,
        needed_by: None,
        source: recorded,
    });

    while let Some(Pending {
        needed_by,
        dependency,
        repository,
    }) = pending.pop()
    {
        let mut parts = dependency.splitn(3, '-');
        let (owner, name) = (
            parts.next().unwrap_or_default(),
            parts.next().unwrap_or_default(),
        );
        if !seen.insert(name.to_string()) {
            continue;
        }
        if name == SGMOD_NAME {
            outcome.unresolved.push(Unresolved {
                needed_by,
                dependency,
                reason: "install SGMod with sgmod setup".to_string(),
            });
            continue;
        }
        if repository.is_none() {
            outcome.unresolved.push(Unresolved {
                needed_by,
                dependency,
                reason: "install it too".to_string(),
            });
            continue;
        }
        let mut candidates = Vec::new();
        if let Some((repo_owner, repo)) = &repository {
            candidates.push((repo_owner.clone(), repo.clone()));
        }
        candidates.push((owner.to_string(), name.to_string()));
        candidates.dedup();
        let mut reason = String::new();
        let mut done = false;
        for (candidate_owner, candidate_repo) in candidates {
            let candidate = Source::GitHub(GitHubMod {
                owner: candidate_owner,
                repo: candidate_repo,
                mod_name: Some(name.to_string()),
                version: None,
            });
            let Source::GitHub(github) = &candidate else {
                unreachable!("candidates are GitHub sources");
            };
            match fetch::fetch(&candidate).and_then(|fetched| {
                let installed = install::install_mod(&fetched.bytes, game)?;
                let recorded = record_source(game, &installed.name, github)?;
                Ok((installed, fetched, recorded))
            }) {
                Ok((installed, fetched, recorded)) => {
                    pending.extend(missing_of(&installed, &fetched.repository));
                    outcome.installed.push(ModInstalled {
                        installed,
                        from: fetched.from,
                        needed_by: Some(needed_by.clone()),
                        source: Some(recorded),
                    });
                    done = true;
                    break;
                }
                Err(error) => reason = format!("{error:#}"),
            }
        }
        if !done {
            outcome.unresolved.push(Unresolved {
                needed_by,
                dependency,
                reason,
            });
        }
    }
    Ok(outcome)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::testing::{game, packaged};

    #[test]
    fn a_mod_from_a_file_reports_its_missing_dependencies() {
        let (folder, game) = game();
        let zip = folder.path().join("Addon-1.0.0.zip");
        std::fs::write(
            &zip,
            packaged(
                "Addon",
                "1.0.0",
                &["someone-SGMod-0.1.0", "someone-Base-1.0.0"],
                true,
            ),
        )
        .unwrap();
        let outcome = install_with_dependencies(&game, zip.to_str().unwrap()).unwrap();
        assert_eq!(outcome.installed.len(), 1);
        assert_eq!(outcome.installed[0].installed.name, "Addon");
        assert!(outcome.installed[0].needed_by.is_none());
        let mut reasons: Vec<(String, String)> = outcome
            .unresolved
            .into_iter()
            .map(|missing| (missing.dependency, missing.reason))
            .collect();
        reasons.sort();
        assert_eq!(
            reasons,
            vec![
                (
                    "someone-Base-1.0.0".to_string(),
                    "install it too".to_string()
                ),
                (
                    "someone-SGMod-0.1.0".to_string(),
                    "install SGMod with sgmod setup".to_string()
                ),
            ]
        );
    }

    #[test]
    fn pins_and_unpins_a_mod_installed_from_github() {
        let (folder, game) = game();
        let zip = folder.path().join("Solo-1.0.0.zip");
        std::fs::write(&zip, packaged("Solo", "1.0.0", &[], true)).unwrap();
        install_with_dependencies(&game, zip.to_str().unwrap()).unwrap();
        let error = set_pin(&game, "Solo", Some("1.0.0"))
            .unwrap_err()
            .to_string();
        assert!(error.contains("not installed from GitHub"), "{error}");
        install::write_source(&game, "Solo", "you/mods:Solo").unwrap();
        assert_eq!(
            set_pin(&game, "Solo", Some("v1.0.0")).unwrap(),
            "you/mods:Solo@1.0.0"
        );
        let info = &install::list(&game).unwrap()[0];
        assert_eq!(info.pinned().as_deref(), Some("1.0.0"));
        assert_eq!(set_pin(&game, "Solo", None).unwrap(), "you/mods:Solo");
        assert!(install::list(&game).unwrap()[0].pinned().is_none());
        assert!(set_pin(&game, "Other", None).is_err());
    }

    #[test]
    fn setup_refuses_a_zip_that_is_not_sgmod() {
        let (folder, game) = game();
        let zip = folder.path().join("Addon-1.0.0.zip");
        std::fs::write(&zip, packaged("Addon", "1.0.0", &[], false)).unwrap();
        let error = setup_library(&game, zip.to_str().unwrap())
            .unwrap_err()
            .to_string();
        assert!(error.contains("not an SGMod release"), "{error}");
    }
}
