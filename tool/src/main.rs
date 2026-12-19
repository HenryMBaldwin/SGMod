//! sgmod: create, test, package and install Serpent's Gaze mods built on SGMod.

mod deploy;
mod fetch;
mod game;
mod install;
mod manifest;
mod new;
mod package;
mod project;
mod tags;

use std::path::PathBuf;

use anyhow::Result;
use clap::{Parser, Subcommand};

use crate::fetch::Source;
use crate::game::Game;
use crate::project::Project;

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
    /// Build the Thunderstore package into dist/
    Package,
    /// Write the gameplay tags for the items in content.json, which dev also does
    Tags {
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Install or upgrade SGMod in the game
    Setup {
        /// A release zip, a link to one, or a GitHub repository
        #[arg(default_value = SGMOD_REPOSITORY)]
        source: String,
        /// The folder that contains NinjaGarden (default: the Steam install)
        #[arg(long, env = "SG_GAME_DIR")]
        game: Option<PathBuf>,
    },
    /// Install or upgrade a mod from a zip, a link, or a GitHub repository's latest release
    Install {
        /// A mod zip, a link to one, or owner/repo, optionally with @version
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

const SGMOD_REPOSITORY: &str = "HenryMBaldwin/sgmod";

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
        Command::Setup { source, game } => {
            let game = Game::locate(game.as_deref())?;
            let previous = install::library_version(&game);
            let fetched = fetch::fetch(&Source::parse(&source)?, Some("SGMod"))?;
            let version = install::install_library(&fetched.bytes, &game)?;
            match previous {
                Some(previous) if previous != version => {
                    println!(
                        "upgraded SGMod {previous} to {version} from {}",
                        fetched.from
                    )
                }
                Some(_) => println!("reinstalled SGMod {version} from {}", fetched.from),
                None => println!("installed SGMod {version} from {}", fetched.from),
            }
        }
        Command::Install { source, game } => {
            let game = Game::locate(game.as_deref())?;
            if install::library_version(&game).is_none() {
                println!("warning: SGMod is not installed; run sgmod setup");
            }
            let fetched = fetch::fetch(&Source::parse(&source)?, None)?;
            let installed = install::install_mod(&fetched.bytes, &game)?;
            match &installed.previous {
                Some(previous) => println!(
                    "upgraded {} {previous} to {} from {}",
                    installed.name, installed.version, fetched.from
                ),
                None => println!(
                    "installed {} {} from {}",
                    installed.name, installed.version, fetched.from
                ),
            }
            for dependency in &installed.missing {
                println!(
                    "warning: {} needs {dependency}, which is not installed",
                    installed.name
                );
            }
            match installed.tags {
                Ok(Some(declared)) if declared.added > 0 => {
                    println!("wrote {} new item tags", declared.added)
                }
                Ok(_) => {}
                Err(error) => eprintln!("error: could not write the item tags: {error:#}"),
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
        Command::Package => {
            let project = Project::find(&current)?;
            let path = package::build(&project)?;
            println!("wrote {}", path.display());
        }
    }
    Ok(())
}
