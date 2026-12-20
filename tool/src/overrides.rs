//! Edited copies of game assets that a mod's manifest declares.

use std::path::Path;

use anyhow::{Context, Result, bail};
use serde::{Deserialize, Serialize};
use sha2::Digest;

use crate::game::Game;
use crate::manifest::Manifest;

const GAME_CONTAINER: &str = "NinjaGarden/Content/Paks/NinjaGarden-Windows.utoc";
const MANIFEST_FILE: &str = "manifest.json";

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

/// Fails when another installed mod replaces one of the same assets.
pub fn check_owners(name: &str, overrides: &[Override], game: &Game) -> Result<()> {
    if overrides.is_empty() {
        return Ok(());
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
