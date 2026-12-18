//! Finding the game and its UE4SS folders.

use std::path::{Path, PathBuf};

use anyhow::{Result, bail};

const UE4SS: &str = "NinjaGarden/Binaries/Win64/ue4ss";

/// A Serpent's Gaze install with UE4SS.
#[derive(Debug, Clone)]
pub struct Game {
    root: PathBuf,
}

impl Game {
    /// The game at the given folder, or at the default Steam location when none is given.
    pub fn locate(given: Option<&Path>) -> Result<Self> {
        let candidates: Vec<PathBuf> = match given {
            Some(path) => vec![path.to_path_buf()],
            None => default_locations(),
        };
        for root in &candidates {
            let game = Game { root: root.clone() };
            if game.mods_dir().is_dir() {
                return Ok(game);
            }
        }
        match given {
            Some(path) => bail!(
                "no UE4SS Mods folder under {}; is UE4SS installed there?",
                path.display()
            ),
            None => bail!(
                "could not find Serpent's Gaze with UE4SS; pass --game <folder> or set SG_GAME_DIR to the folder that contains NinjaGarden"
            ),
        }
    }

    pub fn mods_dir(&self) -> PathBuf {
        self.root.join(UE4SS).join("Mods")
    }

    /// The folder of extra gameplay tag files the game reads at startup.
    pub fn tags_dir(&self) -> PathBuf {
        self.root.join("NinjaGarden/Config/Tags")
    }

    /// Where SGMod and UE4SS's shared Lua lives, which editors read for types.
    pub fn shared_dir(&self) -> PathBuf {
        self.mods_dir().join("shared")
    }
}

fn default_locations() -> Vec<PathBuf> {
    let mut locations = Vec::new();
    if let Some(home) = std::env::var_os("HOME") {
        let home = PathBuf::from(home);
        locations.push(home.join(".steam/steam/steamapps/common/Serpent's Gaze"));
        locations.push(home.join(".local/share/Steam/steamapps/common/Serpent's Gaze"));
    }
    locations.push(PathBuf::from(
        r"C:\Program Files (x86)\Steam\steamapps\common\Serpent's Gaze",
    ));
    locations
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_folder_without_ue4ss_is_refused_with_a_hint() {
        let folder = tempfile::tempdir().unwrap();
        let error = Game::locate(Some(folder.path())).unwrap_err().to_string();
        assert!(error.contains("is UE4SS installed there"), "{error}");
    }

    #[test]
    fn a_folder_with_ue4ss_mods_is_found() {
        let folder = tempfile::tempdir().unwrap();
        std::fs::create_dir_all(folder.path().join(UE4SS).join("Mods")).unwrap();
        let game = Game::locate(Some(folder.path())).unwrap();
        assert!(game.shared_dir().ends_with("ue4ss/Mods/shared"));
    }
}
