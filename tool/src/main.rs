//! sgmod: create, test, package and install Serpent's Gaze mods built on SGMod.

use std::io::Write;
use std::path::PathBuf;

use anyhow::{Result, bail};
use clap::{Parser, Subcommand};

use sgmod::actions::{self, UE4SS_RELEASE_PAGE};
use sgmod::game::Game;
use sgmod::project::Project;
use sgmod::{deploy, install, new, package, tags};

#[derive(Parser)]
#[command(version, about)]
struct Cli {
    #[command(subcommand)]
    command: Command,
}

#[derive(Subcommand)]
enum Command {
    /// Create a mod project in a new folder
    New {
        /// The mod's name: letters, digits and underscores
        name: String,
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Copy the mod into the game, enabled, to try it
    Dev {
        /// Copy again whenever a file in the project changes
        #[arg(long)]
        watch: bool,
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Build the mod's release zip into dist/
    Package {
        /// Package every mod project under the current folder into ./dist
        #[arg(long)]
        all: bool,
    },
    /// Write the gameplay tags for the items in content.json, which dev also does
    Tags {
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Install or upgrade SGMod in the game, offering to install UE4SS first if it is missing
    Setup {
        /// A release zip, a link to one, or a GitHub repository
        #[arg(default_value = actions::SGMOD_SOURCE)]
        source: String,
        /// Install UE4SS without asking if it is missing
        #[arg(short, long)]
        yes: bool,
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Install or upgrade a mod and its dependencies from a zip, a link, or a GitHub repository's releases
    Install {
        /// A mod zip, a link to one, or owner/repo, with :ModName for a repository of several mods and an optional @version
        source: String,
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// List the installed mods
    List {
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Remove an installed mod
    Remove {
        /// The mod's name, as sgmod list shows it
        name: String,
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
}

/// Asks a yes or no question on the terminal; anything but y or yes is no.
fn confirm(question: &str) -> Result<bool> {
    print!("{question} [y/N] ");
    std::io::stdout().flush()?;
    let mut answer = String::new();
    std::io::stdin().read_line(&mut answer)?;
    Ok(matches!(answer.trim().to_lowercase().as_str(), "y" | "yes"))
}

/// Offers to install UE4SS's current experimental build into a game without UE4SS, and stops if the answer is no.
fn ensure_ue4ss(game: &Game, yes: bool) -> Result<()> {
    if game.has_ue4ss() {
        return Ok(());
    }
    println!(
        "warning: UE4SS is not installed in {}.\n\
         SGMod needs a UE4SS build newer than v4.0.0. sgmod can install UE4SS's current experimental build\n\
         from {UE4SS_RELEASE_PAGE}.\n\
         Experimental builds change with every UE4SS commit and may not have been tested with SGMod.",
        game.binaries_dir().display()
    );
    if !yes && !confirm("Install UE4SS now?")? {
        bail!("SGMod needs UE4SS; install it from {UE4SS_RELEASE_PAGE} and run sgmod setup again");
    }
    println!("installed UE4SS from {}", actions::install_ue4ss(game)?);
    if cfg!(target_os = "linux") {
        println!(
            "On Linux, Steam must load UE4SS through Proton: in Steam, right-click the game, choose Properties,\n\
             and set its launch options to: WINEDLLOVERRIDES=\"dwmapi=n,b\" %command%"
        );
    }
    Ok(())
}

/// Declares the project's item tags and says so when the game needs a restart to read new ones.
fn declare_tags(project: &Project, game: &Game) {
    match tags::declare(project, game) {
        Ok(Some(declared)) if declared.added > 0 => println!(
            "{}: {} new item tags; the game reads them when it next starts",
            declared.file.display(),
            declared.added
        ),
        Ok(_) => {}
        Err(error) => eprintln!("error: {error:#}"),
    }
}

fn main() -> Result<()> {
    let current = std::env::current_dir()?;
    match Cli::parse().command {
        Command::New { name, game } => {
            let root = new::create(&current, &name)?;
            println!("created {}", root.display());
            match Game::locate(game.as_deref()) {
                Ok(game) => Project::find(&root)?.write_editor_settings(&game)?,
                Err(error) => println!(
                    "editor settings not written: {error}\nsgmod dev writes them once it finds the game"
                ),
            }
            println!("next: cd {name} && sgmod dev --watch");
        }
        Command::Dev { watch, game } => {
            let project = Project::find(&current)?;
            let game = Game::locate(game.as_deref())?;
            project.write_editor_settings(&game)?;
            let target = game.mods_dir().join(project.name());
            let print = |report: Result<deploy::DeployReport>| {
                match report {
                    Ok(report) if watch && report == deploy::DeployReport::default() => {}
                    Ok(report) => println!(
                        "{}: {} copied, {} removed",
                        target.display(),
                        report.copied,
                        report.removed
                    ),
                    Err(error) => eprintln!("error: {error:#}"),
                }
                declare_tags(&project, &game);
            };
            if watch {
                println!("watching {}; press Ctrl+C to stop", project.root.display());
                deploy::watch(&project, &game, print)?;
            } else {
                print(Ok(deploy::deploy(&project, &game)?));
            }
        }
        Command::Tags { game } => {
            let project = Project::find(&current)?;
            let game = Game::locate(game.as_deref())?;
            match tags::declare(&project, &game)? {
                Some(declared) => println!(
                    "{}: {} new item tags",
                    declared.file.display(),
                    declared.added
                ),
                None => println!("no content.json in {}", project.root.display()),
            }
        }
        Command::Setup { source, yes, game } => {
            let game = Game::locate_without_ue4ss(game.as_deref())?;
            ensure_ue4ss(&game, yes)?;
            let library = actions::setup_library(&game, &source)?;
            match library.previous {
                Some(previous) if previous != library.version => println!(
                    "upgraded SGMod {previous} to {} from {}",
                    library.version, library.from
                ),
                Some(_) => println!(
                    "reinstalled SGMod {} from {}",
                    library.version, library.from
                ),
                None => println!("installed SGMod {} from {}", library.version, library.from),
            }
        }
        Command::Install { source, game } => {
            let game = Game::locate(game.as_deref())?;
            if install::library_version(&game).is_none() {
                println!("warning: SGMod is not installed; run sgmod setup");
            }
            let outcome = actions::install_with_dependencies(&game, &source)?;
            for done in outcome.installed {
                let installed = done.installed;
                let reason = done
                    .needed_by
                    .map(|needed_by| format!(", needed by {needed_by}"))
                    .unwrap_or_default();
                match &installed.previous {
                    Some(previous) => println!(
                        "upgraded {} {previous} to {} from {}{reason}",
                        installed.name, installed.version, done.from
                    ),
                    None => println!(
                        "installed {} {} from {}{reason}",
                        installed.name, installed.version, done.from
                    ),
                }
                match installed.tags {
                    Ok(Some(declared)) if declared.added > 0 => {
                        println!(
                            "wrote {} new item tags for {}",
                            declared.added, installed.name
                        )
                    }
                    Ok(_) => {}
                    Err(error) => eprintln!(
                        "error: could not write the item tags for {}: {error:#}",
                        installed.name
                    ),
                }
            }
            for missing in outcome.unresolved {
                println!(
                    "warning: {} needs {}, which is not installed: {}",
                    missing.needed_by, missing.dependency, missing.reason
                );
            }
        }
        Command::List { game } => {
            let game = Game::locate(game.as_deref())?;
            match install::library_version(&game) {
                Some(version) => println!("SGMod {version}"),
                None => println!("SGMod is not installed; run sgmod setup"),
            }
            for info in install::list(&game)? {
                let state = if info.enabled { "" } else { " (off)" };
                println!("{} {}{state}", info.name, info.version);
            }
        }
        Command::Remove { name, game } => {
            let game = Game::locate(game.as_deref())?;
            install::remove(&name, &game)?;
            println!("removed {name}");
        }
        Command::Package { all: false } => {
            let project = Project::find(&current)?;
            let path = package::build(&project)?;
            println!("wrote {}", path.display());
        }
        Command::Package { all: true } => {
            for path in package::build_all(&current, &current.join("dist"))? {
                println!("wrote {}", path.display());
            }
        }
    }
    Ok(())
}
