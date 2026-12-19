//! The manager's own settings, kept in the user's config folder.

use std::path::PathBuf;

use anyhow::{Context, Result};
use serde::{Deserialize, Serialize};

const FOLDER: &str = "sgmod-manager";
const FILE: &str = "settings.json";

#[derive(Debug, Default, Clone, PartialEq, Serialize, Deserialize)]
pub struct Settings {
    /// The folder that contains NinjaGarden, when it isn't found in a Steam library.
    #[serde(default)]
    pub game_dir: Option<PathBuf>,
    /// A GitHub token, which raises GitHub's rate limits.
    #[serde(default)]
    pub github_token: Option<String>,
}

impl Settings {
    /// The saved settings, or the defaults when there are none.
    pub fn load() -> Self {
        path()
            .and_then(|path| std::fs::read_to_string(path).ok())
            .and_then(|text| serde_json::from_str(&text).ok())
            .unwrap_or_default()
    }

    pub fn save(&self) -> Result<()> {
        let path = path().context("could not find a folder for settings")?;
        if let Some(parent) = path.parent() {
            std::fs::create_dir_all(parent)
                .with_context(|| format!("could not create {}", parent.display()))?;
        }
        std::fs::write(&path, serde_json::to_string_pretty(self)?)
            .with_context(|| format!("could not write {}", path.display()))
    }
}

/// %APPDATA%\sgmod-manager\settings.json on Windows, $XDG_CONFIG_HOME or ~/.config elsewhere.
fn path() -> Option<PathBuf> {
    let base = if cfg!(windows) {
        std::env::var_os("APPDATA").map(PathBuf::from)
    } else {
        std::env::var_os("XDG_CONFIG_HOME")
            .map(PathBuf::from)
            .or_else(|| std::env::var_os("HOME").map(|home| PathBuf::from(home).join(".config")))
    };
    base.map(|base| base.join(FOLDER).join(FILE))
}
