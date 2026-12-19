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

/// What installing SGMod did.
#[derive(Debug)]
pub struct LibraryInstalled {
    pub version: String,
    pub previous: Option<String>,
    pub from: String,
}

/// One mod installed by install_with_dependencies.
#[derive(Debug)]
pub struct ModInstalled {
    pub installed: Installed,
    pub from: String,
    /// The mod that needed it, when it was installed as a dependency.
    pub needed_by: Option<String>,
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
    let version = install::install_library(&fetched.bytes, game)?;
    Ok(LibraryInstalled {
        version,
        previous,
        from: fetched.from,
    })
}

/// Installs a mod, then the dependencies it is missing when it came from GitHub: each is looked for in the same
/// repository first, then at github.com/<Owner>/<Name>.
pub fn install_with_dependencies(game: &Game, source: &str) -> Result<InstallOutcome> {
    let mut outcome = InstallOutcome::default();
    let fetched = fetch::fetch(&Source::parse(source)?)?;
    let installed = install::install_mod(&fetched.bytes, game)?;
    let mut seen: BTreeSet<String> = BTreeSet::from([installed.name.clone()]);
    let mut pending = missing_of(&installed, &fetched.repository);
    outcome.installed.push(ModInstalled {
        installed,
        from: fetched.from,
        needed_by: None,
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
            match fetch::fetch(&candidate)
                .and_then(|fetched| Ok((install::install_mod(&fetched.bytes, game)?, fetched)))
            {
                Ok((installed, fetched)) => {
                    pending.extend(missing_of(&installed, &fetched.repository));
                    outcome.installed.push(ModInstalled {
                        installed,
                        from: fetched.from,
                        needed_by: Some(needed_by.clone()),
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
