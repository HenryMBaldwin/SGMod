//! Finding the game and its UE4SS folders.

use std::path::{Path, PathBuf};

use anyhow::{Result, bail};

const BINARIES: &str = "NinjaGarden/Binaries/Win64";
const UE4SS: &str = "NinjaGarden/Binaries/Win64/ue4ss";

/// A Serpent's Gaze install with UE4SS.
#[derive(Debug, Clone)]
pub struct Game {
    root: PathBuf,
}

impl Game {
    /// The game at the given folder, or in a Steam library when none is given, whether or not UE4SS is installed.
    pub fn locate_without_ue4ss(given: Option<&Path>) -> Result<Self> {
        let candidates: Vec<PathBuf> = match given {
            Some(path) => vec![path.to_path_buf()],
            None => default_locations(),
        };
        for root in candidates {
            if root.join(BINARIES).is_dir() {
                return Ok(Game { root });
            }
        }
        match given {
            Some(path) => bail!("no {BINARIES} folder under {}", path.display()),
            None => bail!(
                "could not find Serpent's Gaze; pass --game <folder> or set SG_GAME_DIR to the folder that contains NinjaGarden"
            ),
        }
    }

    /// The folder UE4SS installs into, next to the game's executable.
    pub fn binaries_dir(&self) -> PathBuf {
        self.root.join(BINARIES)
    }

    pub fn has_ue4ss(&self) -> bool {
        self.mods_dir().is_dir()
    }

    /// The game at the given folder, or in a Steam library when none is given; it must have UE4SS.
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
                "no UE4SS Mods folder under {}; run sgmod setup to install UE4SS and SGMod",
                path.display()
            ),
            None => bail!(
                "could not find Serpent's Gaze with UE4SS; run sgmod setup, or pass --game <folder> or set SG_GAME_DIR to the folder that contains NinjaGarden"
            ),
        }
    }

    /// The folder that contains NinjaGarden.
    pub fn root(&self) -> &Path {
        &self.root
    }

    pub fn mods_dir(&self) -> PathBuf {
        self.root.join(UE4SS).join("Mods")
    }

    /// The folder the game mounts mod paks from at startup.
    pub fn paks_dir(&self) -> PathBuf {
        self.root.join("NinjaGarden/Content/Paks/~mods")
    }

    /// The folder of one mod's paks.
    pub fn mod_paks_dir(&self, name: &str) -> PathBuf {
        self.paks_dir().join(name)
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

const GAME_FOLDER: &str = "steamapps/common/Serpent's Gaze";

fn default_locations() -> Vec<PathBuf> {
    let mut steam_roots = Vec::new();
    if let Some(home) = std::env::var_os("HOME") {
        let home = PathBuf::from(home);
        steam_roots.push(home.join(".steam/steam"));
        steam_roots.push(home.join(".local/share/Steam"));
    }
    steam_roots.push(PathBuf::from(r"C:\Program Files (x86)\Steam"));
    let mut locations = Vec::new();
    for root in steam_roots {
        locations.push(root.join(GAME_FOLDER));
        if let Ok(text) = std::fs::read_to_string(root.join("steamapps/libraryfolders.vdf")) {
            locations.extend(
                library_folders(&text)
                    .into_iter()
                    .map(|library| library.join(GAME_FOLDER)),
            );
        }
    }
    locations
}

/// The Steam library folders listed in libraryfolders.vdf.
fn library_folders(vdf: &str) -> Vec<PathBuf> {
    vdf.lines()
        .filter_map(|line| {
            let mut parts = line.split('"').filter(|part| !part.trim().is_empty());
            match (parts.next(), parts.next()) {
                (Some("path"), Some(path)) => Some(PathBuf::from(path.replace("\\\\", "\\"))),
                _ => None,
            }
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_folder_without_ue4ss_is_refused_with_a_hint() {
        let folder = tempfile::tempdir().unwrap();
        let error = Game::locate(Some(folder.path())).unwrap_err().to_string();
        assert!(error.contains("run sgmod setup"), "{error}");
    }

    #[test]
    fn a_folder_with_ue4ss_mods_is_found() {
        let folder = tempfile::tempdir().unwrap();
        std::fs::create_dir_all(folder.path().join(UE4SS).join("Mods")).unwrap();
        let game = Game::locate(Some(folder.path())).unwrap();
        assert!(game.shared_dir().ends_with("ue4ss/Mods/shared"));
    }
}
