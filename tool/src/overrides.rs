//! Edited copies of game assets that a mod's manifest declares.

use std::path::Path;

use anyhow::{Context, Result, bail};
use serde::{Deserialize, Serialize};
use sha2::Digest;

use crate::game::Game;
use crate::manifest::Manifest;

const GAME_CONTAINER: &str = "NinjaGarden/Content/Paks/NinjaGarden-Windows.utoc";
const MANIFEST_FILE: &str = "manifest.json";
/// The name SGMod's own edited copies are installed under.
pub const LIBRARY_NAME: &str = "SGMod";
const LIBRARY_LIST: &str = "shared/sgmod/overrides.json";

/// One game asset a mod replaces with an edited copy.
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct Override {
    /// The game asset it replaces, such as /Game/Blueprints/Chests/BP_Chest.
    pub asset: String,
    /// The name, without an extension, of the paks/ files that hold the copy.
    pub pak: String,
    /// The game build the copy was made from, shown in messages.
    pub game_build: String,
    /// The sha256 of the game's NinjaGarden-Windows.utoc the copy was made from.
    pub game_files_sha256: String,
}

impl Override {
    /// Every problem with the entry; empty when it is valid.
    pub fn problems(&self) -> Vec<String> {
        let mut problems = Vec::new();
        if !self.asset.starts_with("/Game/") || self.asset.ends_with('/') {
            problems.push(format!(
                "override asset {:?} must be a game asset path, such as /Game/Blueprints/BP_Chest",
                self.asset
            ));
        }
        if self.pak.is_empty() || self.pak.contains(['/', '\\', '.']) {
            problems.push(format!(
                "override pak {:?} must be the name of its paks/ files without an extension",
                self.pak
            ));
        }
        let is_sha256 = self.game_files_sha256.len() == 64
            && self
                .game_files_sha256
                .chars()
                .all(|character| character.is_ascii_hexdigit());
        if !is_sha256 {
            problems.push(format!(
                "override game_files_sha256 for {} must be 64 hex digits",
                self.asset
            ));
        }
        problems
    }

    /// Whether the pak file belongs to this override.
    pub fn holds(&self, file_name: &str) -> bool {
        Path::new(file_name)
            .file_stem()
            .is_some_and(|stem| stem.to_string_lossy() == self.pak.as_str())
    }

    /// The line shown when the copy is left out.
    pub fn left_out(&self) -> String {
        format!(
            "left out the edited copy of {}: it was made from game build {} and the game's files have changed",
            self.asset, self.game_build
        )
    }
}

/// The sha256 of the game's NinjaGarden-Windows.utoc, which changes whenever a game asset does.
pub fn game_files_sha256(game: &Game) -> Result<String> {
    let path = game.root().join(GAME_CONTAINER);
    let bytes =
        std::fs::read(&path).with_context(|| format!("could not read {}", path.display()))?;
    Ok(sha2::Sha256::digest(&bytes)
        .iter()
        .map(|byte| format!("{byte:02x}"))
        .collect())
}

/// The overrides made from other game files than the game has now.
pub fn stale<'a>(overrides: &'a [Override], game: &Game) -> Result<Vec<&'a Override>> {
    if overrides.is_empty() {
        return Ok(Vec::new());
    }
    let current = game_files_sha256(game)?;
    Ok(overrides
        .iter()
        .filter(|entry| !entry.game_files_sha256.eq_ignore_ascii_case(&current))
        .collect())
}

/// Reads the list of edited copies an SGMod release ships.
pub fn parse_list(text: &str) -> Result<Vec<Override>> {
    let list: Vec<Override> =
        serde_json::from_str(text).context("SGMod's overrides.json is not a list of overrides")?;
    let problems: Vec<String> = list.iter().flat_map(Override::problems).collect();
    if !problems.is_empty() {
        bail!("SGMod's overrides.json: {}", problems.join("; "));
    }
    Ok(list)
}

/// The edited copies the installed SGMod ships.
pub fn of_library(game: &Game) -> Vec<Override> {
    std::fs::read_to_string(game.mods_dir().join(LIBRARY_LIST))
        .ok()
        .and_then(|text| parse_list(&text).ok())
        .unwrap_or_default()
}

/// Deletes the installed paks of edited copies made from other game files than the game has now, as after a game
/// update; returns one line for each copy removed.
pub fn remove_stale(game: &Game) -> Result<Vec<String>> {
    if !game.root().join(GAME_CONTAINER).is_file() {
        return Ok(Vec::new());
    }
    let mut owners = vec![(LIBRARY_NAME.to_string(), of_library(game))];
    if let Ok(entries) = std::fs::read_dir(game.mods_dir()) {
        for entry in entries.flatten() {
            if let Ok(manifest) = Manifest::load(&entry.path().join(MANIFEST_FILE)) {
                owners.push((manifest.name, manifest.overrides));
            }
        }
    }
    let mut lines = Vec::new();
    for (name, list) in &owners {
        let Ok(files) = std::fs::read_dir(game.mod_paks_dir(name)) else {
            continue;
        };
        let files: Vec<_> = files.flatten().map(|file| file.path()).collect();
        for entry in stale(list, game)? {
            let held: Vec<_> = files
                .iter()
                .filter(|path| entry.holds(&path.to_string_lossy()))
                .collect();
            for path in &held {
                std::fs::remove_file(path)
                    .with_context(|| format!("could not remove {}", path.display()))?;
            }
            if !held.is_empty() {
                lines.push(format!(
                    "removed {name}'s edited copy of {}: it was made from game build {} and the game's files have changed",
                    entry.asset, entry.game_build
                ));
            }
        }
    }
    Ok(lines)
}

/// Fails when SGMod or another installed mod replaces one of the same assets.
pub fn check_owners(name: &str, overrides: &[Override], game: &Game) -> Result<()> {
    if overrides.is_empty() {
        return Ok(());
    }
    if name != LIBRARY_NAME {
        for theirs in of_library(game) {
            if overrides
                .iter()
                .any(|ours| ours.asset.eq_ignore_ascii_case(&theirs.asset))
            {
                bail!(
                    "{name} replaces {}, which SGMod replaces; only one can",
                    theirs.asset
                );
            }
        }
    }
    let mods_dir = game.mods_dir();
    for entry in std::fs::read_dir(&mods_dir)
        .with_context(|| format!("could not read {}", mods_dir.display()))?
    {
        let path = entry?.path();
        let Ok(other) = Manifest::load(&path.join(MANIFEST_FILE)) else {
            continue;
        };
        if other.name == name {
            continue;
        }
        for theirs in &other.overrides {
            if overrides
                .iter()
                .any(|ours| ours.asset.eq_ignore_ascii_case(&theirs.asset))
            {
                bail!(
                    "{name} and {} both replace {}; only one installed mod can",
                    other.name,
                    theirs.asset
                );
            }
        }
    }
    Ok(())
}
