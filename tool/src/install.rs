//! Installing, listing and removing mods and SGMod itself in the game.

use std::io::{Cursor, Read};
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use zip::ZipArchive;

use crate::deploy::KEPT_FILES;
use crate::game::Game;
use crate::manifest::{Manifest, is_valid_name};
use crate::overrides::{self, Override};
use crate::project::PAKS_DIR;
use crate::tags::{self, Declared};

const MOD_DIR: &str = "mod";
/// Files at the package's root that are copied in beside the mod, for the manager to show.
const DOCUMENT_FILES: [&str; 2] = ["README.md", "CHANGELOG.md"];
const MANIFEST_FILE: &str = "manifest.json";
/// File in a mod's folder naming the GitHub source it was installed from, for updates.
const SOURCE_FILE: &str = ".sgmod-source";
const LIBRARY_DIR: &str = "shared/sgmod";
const LOADER_DIR: &str = "SGModLoader";
const LIBRARY_ENTRY: &str = "NinjaGarden/Binaries/Win64/ue4ss/Mods/shared/sgmod/sgmod.lua";
const LIBRARY_OVERRIDES_ENTRY: &str =
    "NinjaGarden/Binaries/Win64/ue4ss/Mods/shared/sgmod/overrides.json";
/// The name other mods' dependencies use for SGMod itself.
const LIBRARY_NAME: &str = "SGMod";

/// What installing a mod did.
#[derive(Debug)]
pub struct Installed {
    pub name: String,
    pub version: String,
    pub previous: Option<String>,
    /// Dependencies, as the manifest names them, that aren't installed.
    pub missing: Vec<String>,
    pub tags: Result<Option<Declared>>,
    /// How many pak files it put in the game's pak folder.
    pub paks: usize,
    /// A line for each edited copy of a game asset it left out.
    pub left_out: Vec<String>,
}

/// An installed mod.
#[derive(Debug, Clone, PartialEq)]
pub struct ModInfo {
    pub name: String,
    pub version: String,
    pub enabled: bool,
    /// Names of the mods it depends on.
    pub dependencies: Vec<String>,
    /// Where it was installed from on GitHub, as owner/repo:ModName.
    pub source: Option<String>,
}

impl ModInfo {
    /// The version its GitHub source is pinned to, if any.
    pub fn pinned(&self) -> Option<String> {
        match crate::fetch::Source::parse(self.source.as_deref()?) {
            Ok(crate::fetch::Source::GitHub(github)) => github.version,
            _ => None,
        }
    }
}

/// The README.md an installed mod ships, if it has one.
pub fn readme(game: &Game, name: &str) -> Option<String> {
    std::fs::read_to_string(game.mods_dir().join(name).join("README.md")).ok()
}

/// Installs a package built by sgmod package into Mods/<name>, keeping the player's config and saved state.
pub fn install_mod(bytes: &[u8], game: &Game) -> Result<Installed> {
    let mut archive = ZipArchive::new(Cursor::new(bytes)).context("not a zip file")?;
    let manifest = read_manifest(&mut archive)?;
    if !is_valid_name(&manifest.name) {
        bail!(
            "the package's manifest has an invalid name {:?}",
            manifest.name
        );
    }
    overrides::check_owners(&manifest.name, &manifest.overrides, game)?;
    let stale = overrides::stale(&manifest.overrides, game)?;
    let mods_dir = game.mods_dir();
    let staging = mods_dir.join(format!(".sgmod-install-{}", manifest.name));
    remove_dir_if_present(&staging)?;
    let written = extract(&mut archive, &staging, |path| {
        path.strip_prefix(MOD_DIR)
            .ok()
            .filter(|relative| !relative.as_os_str().is_empty())
            .map(Path::to_path_buf)
    })?;
    if written == 0 {
        remove_dir_if_present(&staging)?;
        bail!("not a mod package: it has no {MOD_DIR} folder");
    }
    std::fs::write(staging.join(MANIFEST_FILE), manifest.to_json())?;
    std::fs::write(staging.join("enabled.txt"), "")?;
    for name in DOCUMENT_FILES {
        if let Ok(mut file) = archive.by_name(name) {
            let mut text = Vec::new();
            file.read_to_end(&mut text)?;
            std::fs::write(staging.join(name), text)?;
        }
    }

    let target = mods_dir.join(&manifest.name);
    let previous = Manifest::load(&target.join(MANIFEST_FILE))
        .ok()
        .map(|old| old.version_number);
    if target.exists() {
        for kept in KEPT_FILES {
            let path = target.join(kept);
            if path.is_file() {
                std::fs::rename(&path, staging.join(kept))
                    .with_context(|| format!("could not keep {}", path.display()))?;
            }
        }
        std::fs::remove_dir_all(&target)
            .with_context(|| format!("could not replace {}", target.display()))?;
    }
    std::fs::rename(&staging, &target)
        .with_context(|| format!("could not move the mod into {}", target.display()))?;
    let paks = install_paks(&mut archive, game, &manifest.name, &stale)?;
    let left_out = stale.iter().map(|entry| entry.left_out()).collect();

    let missing = manifest
        .dependencies
        .iter()
        .filter(|dependency| !is_installed(game, dependency_name(dependency)))
        .cloned()
        .collect();
    Ok(Installed {
        tags: tags::declare_for(&manifest.name, &target, game),
        name: manifest.name,
        version: manifest.version_number,
        previous,
        missing,
        paks,
        left_out,
    })
}

/// Replaces the mod's folder of paks with the package's paks/ files but those of stale overrides, or removes it when
/// there are none; returns how many it wrote.
fn install_paks(
    archive: &mut ZipArchive<Cursor<&[u8]>>,
    game: &Game,
    name: &str,
    stale: &[&Override],
) -> Result<usize> {
    let target = game.mod_paks_dir(name);
    let staging = game.paks_dir().join(format!(".sgmod-install-{name}"));
    remove_dir_if_present(&staging)?;
    let written = extract(archive, &staging, |path| {
        let relative = path.strip_prefix(PAKS_DIR).ok()?;
        let left_out = stale
            .iter()
            .any(|entry| entry.holds(&relative.to_string_lossy()));
        (relative.components().count() == 1 && !left_out).then(|| relative.to_path_buf())
    })?;
    remove_dir_if_present(&target)?;
    if written > 0 {
        std::fs::rename(&staging, &target)
            .with_context(|| format!("could not move the paks into {}", target.display()))?;
    }
    Ok(written)
}

/// What install_library put in the game folder.
#[derive(Debug)]
pub struct LibraryFiles {
    pub version: String,
    /// One line for each edited copy left out because the game's files have changed since it was made.
    pub left_out: Vec<String>,
}

/// Installs an SGMod release zip into the game folder, replacing the installed library, loader and paks.
pub fn install_library(bytes: &[u8], game: &Game) -> Result<LibraryFiles> {
    let mut archive = ZipArchive::new(Cursor::new(bytes)).context("not a zip file")?;
    if archive.by_name(LIBRARY_ENTRY).is_err() {
        bail!("not an SGMod release: it has no {LIBRARY_ENTRY}");
    }
    let list = match archive.by_name(LIBRARY_OVERRIDES_ENTRY) {
        Ok(mut file) => {
            let mut text = String::new();
            file.read_to_string(&mut text)?;
            overrides::parse_list(&text)?
        }
        Err(_) => Vec::new(),
    };
    overrides::check_owners(overrides::LIBRARY_NAME, &list, game)?;
    let stale = overrides::stale(&list, game)?;
    let mods_dir = game.mods_dir();
    let paks_dir = game.mod_paks_dir(overrides::LIBRARY_NAME);
    remove_dir_if_present(&mods_dir.join(LIBRARY_DIR))?;
    remove_dir_if_present(&mods_dir.join(LOADER_DIR))?;
    remove_dir_if_present(&paks_dir)?;
    extract(&mut archive, game.root(), |path| {
        let left_out = game.root().join(path).parent() == Some(paks_dir.as_path())
            && stale
                .iter()
                .any(|entry| entry.holds(&path.to_string_lossy()));
        (!left_out).then(|| path.to_path_buf())
    })?;
    Ok(LibraryFiles {
        version: library_version(game).context("the release has no version in sgmod.lua")?,
        left_out: stale.iter().map(|entry| entry.left_out()).collect(),
    })
}

/// Installs a UE4SS release zip next to the game's executable.
pub fn install_ue4ss(bytes: &[u8], game: &Game) -> Result<()> {
    let mut archive = ZipArchive::new(Cursor::new(bytes)).context("not a zip file")?;
    for required in ["dwmapi.dll", "ue4ss/UE4SS.dll"] {
        if archive.by_name(required).is_err() {
            bail!("not a UE4SS release: it has no {required}");
        }
    }
    extract(&mut archive, &game.binaries_dir(), |path| {
        Some(path.to_path_buf())
    })?;
    std::fs::create_dir_all(game.mods_dir())
        .with_context(|| format!("could not create {}", game.mods_dir().display()))?;
    Ok(())
}

/// The installed SGMod's version, or None when SGMod isn't installed.
pub fn library_version(game: &Game) -> Option<String> {
    let text = std::fs::read_to_string(game.mods_dir().join(LIBRARY_DIR).join("sgmod.lua")).ok()?;
    text.lines().find_map(|line| {
        line.strip_prefix("Sgmod.VERSION = \"")?
            .strip_suffix('"')
            .map(str::to_string)
    })
}

/// The mods in the game that have a manifest, by name.
pub fn list(game: &Game) -> Result<Vec<ModInfo>> {
    let mods_dir = game.mods_dir();
    let switched = mods_txt(&mods_dir);
    let mut mods = Vec::new();
    for entry in std::fs::read_dir(&mods_dir)
        .with_context(|| format!("could not read {}", mods_dir.display()))?
    {
        let path = entry?.path();
        let Ok(manifest) = Manifest::load(&path.join(MANIFEST_FILE)) else {
            continue;
        };
        let folder = path
            .file_name()
            .unwrap_or_default()
            .to_string_lossy()
            .into_owned();
        let enabled = path.join("enabled.txt").is_file()
            || switched.iter().any(|(name, on)| *name == folder && *on);
        let source = std::fs::read_to_string(path.join(SOURCE_FILE))
            .ok()
            .map(|text| text.trim().to_string())
            .filter(|text| !text.is_empty());
        mods.push(ModInfo {
            dependencies: manifest
                .dependencies
                .iter()
                .map(|dependency| dependency_name(dependency).to_string())
                .collect(),
            name: manifest.name,
            version: manifest.version_number,
            enabled,
            source,
        });
    }
    mods.sort_by(|a, b| a.name.cmp(&b.name));
    Ok(mods)
}

/// Records the GitHub source a mod was installed from.
pub fn write_source(game: &Game, name: &str, source: &str) -> Result<()> {
    let path = game.mods_dir().join(name).join(SOURCE_FILE);
    std::fs::write(&path, format!("{source}\n"))
        .with_context(|| format!("could not write {}", path.display()))
}

/// Deletes an installed mod's folder, its paks and its gameplay tag file.
pub fn remove(name: &str, game: &Game) -> Result<()> {
    if !is_valid_name(name) {
        bail!("{name:?} is not a mod name");
    }
    let target = game.mods_dir().join(name);
    if !target.join(MANIFEST_FILE).is_file() {
        bail!("{name} is not installed, or wasn't installed by sgmod");
    }
    std::fs::remove_dir_all(&target)
        .with_context(|| format!("could not remove {}", target.display()))?;
    remove_dir_if_present(&game.mod_paks_dir(name))?;
    let tag_file = game.tags_dir().join(format!("SGMod_{name}.ini"));
    if tag_file.is_file() {
        std::fs::remove_file(&tag_file)
            .with_context(|| format!("could not remove {}", tag_file.display()))?;
    }
    Ok(())
}

fn read_manifest(archive: &mut ZipArchive<Cursor<&[u8]>>) -> Result<Manifest> {
    let mut text = String::new();
    archive
        .by_name(MANIFEST_FILE)
        .context("not a mod package: it has no manifest.json")?
        .read_to_string(&mut text)?;
    serde_json::from_str(&text).context("the package's manifest.json is not valid")
}

/// Writes each archive file that place maps to a path into target; returns how many it wrote.
fn extract(
    archive: &mut ZipArchive<Cursor<&[u8]>>,
    target: &Path,
    place: impl Fn(&Path) -> Option<PathBuf>,
) -> Result<usize> {
    let mut written = 0;
    for index in 0..archive.len() {
        let mut file = archive.by_index(index)?;
        let Some(inside) = file.enclosed_name() else {
            bail!("the zip has an unsafe path: {}", file.name());
        };
        let Some(relative) = place(&inside) else {
            continue;
        };
        let destination = target.join(relative);
        if file.is_dir() {
            std::fs::create_dir_all(&destination)?;
            continue;
        }
        if let Some(parent) = destination.parent() {
            std::fs::create_dir_all(parent)
                .with_context(|| format!("could not create {}", parent.display()))?;
        }
        let mut contents = Vec::new();
        file.read_to_end(&mut contents)?;
        std::fs::write(&destination, contents)
            .with_context(|| format!("could not write {}", destination.display()))?;
        written += 1;
    }
    Ok(written)
}

fn remove_dir_if_present(path: &Path) -> Result<()> {
    if path.exists() {
        std::fs::remove_dir_all(path)
            .with_context(|| format!("could not remove {}", path.display()))?;
    }
    Ok(())
}

/// The mod name in a dependency, Owner-Name-1.2.3.
fn dependency_name(dependency: &str) -> &str {
    dependency.split('-').nth(1).unwrap_or(dependency)
}

fn is_installed(game: &Game, name: &str) -> bool {
    if name == LIBRARY_NAME {
        return library_version(game).is_some();
    }
    game.mods_dir().join(name).join(MANIFEST_FILE).is_file()
}

/// mods.txt's entries as UE4SS reads them: name and whether it's switched on.
pub(crate) fn mods_txt(mods_dir: &Path) -> Vec<(String, bool)> {
    let text = std::fs::read_to_string(mods_dir.join("mods.txt")).unwrap_or_default();
    text.lines()
        .filter(|line| !line.contains(';') && line.len() > 4)
        .filter_map(|line| {
            let stripped: String = line.chars().filter(|character| *character != ' ').collect();
            let (name, rest) = stripped.split_once(':')?;
            let value = rest.rsplit(':').next()?;
            Some((name.to_string(), value.starts_with('1')))
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use std::io::Write;

    use super::*;

    use crate::testing::{game, packaged, packaged_with};

    const UE4SS: &str = "NinjaGarden/Binaries/Win64/ue4ss";

    #[test]
    fn installs_a_package_with_its_manifest_and_tags() {
        let (_folder, game) = game();
        let installed = install_mod(&packaged("Speedy", "1.0.0", &[], true), &game).unwrap();
        assert_eq!(
            (installed.name.as_str(), installed.version.as_str()),
            ("Speedy", "1.0.0")
        );
        assert!(installed.previous.is_none() && installed.missing.is_empty());
        assert_eq!(installed.tags.unwrap().unwrap().added, 1);
        let target = game.mods_dir().join("Speedy");
        for file in [
            "scripts/main.lua",
            "content.json",
            "manifest.json",
            "enabled.txt",
        ] {
            assert!(target.join(file).is_file(), "{file}");
        }
        assert!(!target.join("icon.png").exists());
        assert!(readme(&game, "Speedy").is_some_and(|text| text.contains("Speedy")));
        assert!(readme(&game, "Other").is_none());
    }

    #[test]
    fn an_upgrade_keeps_config_and_state_and_drops_old_files() {
        let (_folder, game) = game();
        install_mod(&packaged("Speedy", "1.0.0", &[], false), &game).unwrap();
        let target = game.mods_dir().join("Speedy");
        std::fs::write(target.join("config.lua"), "return { key = 'F6' }").unwrap();
        std::fs::write(target.join("state.lua"), "return {}").unwrap();
        std::fs::write(target.join("scripts/old.lua"), "").unwrap();
        let installed = install_mod(&packaged("Speedy", "1.1.0", &[], false), &game).unwrap();
        assert_eq!(installed.previous.as_deref(), Some("1.0.0"));
        assert!(target.join("config.lua").is_file() && target.join("state.lua").is_file());
        assert!(!target.join("scripts/old.lua").exists());
        assert!(!game.mods_dir().join(".sgmod-install-Speedy").exists());
    }

    fn manifest_with_override(name: &str, asset: &str, game_files_sha256: &str) -> String {
        let mut manifest = Manifest::new(name);
        manifest.version_number = "1.0.0".to_string();
        manifest.overrides = vec![Override {
            asset: asset.to_string(),
            pak: format!("{name}Edit_P"),
            game_build: "1.0.1".to_string(),
            game_files_sha256: game_files_sha256.to_string(),
        }];
        manifest.to_json()
    }

    fn packaged_override(name: &str, asset: &str, game_files_sha256: &str) -> Vec<u8> {
        let edit = format!("paks/{name}Edit_P.utoc");
        packaged_with(
            name,
            "1.0.0",
            &[],
            false,
            &[
                (
                    "manifest.json",
                    &manifest_with_override(name, asset, game_files_sha256),
                ),
                (&edit, "edit"),
                ("paks/Own_P.utoc", "own"),
            ],
        )
    }

    #[test]
    fn an_edited_copy_is_installed_only_for_the_game_files_it_was_made_from() {
        let (_folder, game) = game();
        let container = game
            .root()
            .join("NinjaGarden/Content/Paks/NinjaGarden-Windows.utoc");
        std::fs::create_dir_all(container.parent().unwrap()).unwrap();
        std::fs::write(&container, "build one").unwrap();
        let current = overrides::game_files_sha256(&game).unwrap();
        let asset = "/Game/Blueprints/BP_Chest";

        let installed = install_mod(&packaged_override("Chesty", asset, &current), &game).unwrap();
        assert_eq!(installed.paks, 2);
        assert!(installed.left_out.is_empty());

        let error = install_mod(
            &packaged_override("Rival", "/Game/Blueprints/bp_chest", &current),
            &game,
        )
        .unwrap_err();
        assert!(format!("{error:#}").contains("Rival and Chesty both replace"));
        assert!(!game.mods_dir().join("Rival").exists());

        std::fs::write(&container, "build two").unwrap();
        let removed = overrides::remove_stale(&game).unwrap();
        assert!(removed[0].contains("removed Chesty's edited copy of /Game/Blueprints/BP_Chest"));
        let installed = install_mod(&packaged_override("Chesty", asset, &current), &game).unwrap();
        assert_eq!(installed.paks, 1);
        assert!(installed.left_out[0].contains("made from game build 1.0.1"));
        let folder = game.paks_dir().join("Chesty");
        assert!(folder.join("Own_P.utoc").is_file() && !folder.join("ChestyEdit_P.utoc").exists());
    }

    #[test]
    fn installs_paks_into_the_games_pak_folder_and_removes_them_with_the_mod() {
        let (_folder, game) = game();
        let paks = [("paks/Hat_P.pak", "pak"), ("paks/Hat_P.utoc", "utoc")];
        let installed =
            install_mod(&packaged_with("Hat", "1.0.0", &[], false, &paks), &game).unwrap();
        assert_eq!(installed.paks, 2);
        let folder = game.paks_dir().join("Hat");
        assert_eq!(
            std::fs::read_to_string(folder.join("Hat_P.pak")).unwrap(),
            "pak"
        );
        assert!(folder.join("Hat_P.utoc").is_file());
        assert!(!game.mods_dir().join("Hat/paks").exists());
        assert!(!game.paks_dir().join(".sgmod-install-Hat").exists());

        let upgraded = install_mod(
            &packaged_with("Hat", "1.1.0", &[], false, &paks[..1]),
            &game,
        )
        .unwrap();
        assert_eq!(upgraded.paks, 1);
        assert!(!folder.join("Hat_P.utoc").exists());

        remove("Hat", &game).unwrap();
        assert!(!folder.exists());
    }

    #[test]
    fn an_upgrade_without_paks_removes_the_old_ones() {
        let (_folder, game) = game();
        install_mod(
            &packaged_with("Hat", "1.0.0", &[], false, &[("paks/Hat_P.pak", "pak")]),
            &game,
        )
        .unwrap();
        let installed = install_mod(&packaged("Hat", "1.1.0", &[], false), &game).unwrap();
        assert_eq!(installed.paks, 0);
        assert!(!game.paks_dir().join("Hat").exists());
    }

    #[test]
    fn reports_dependencies_that_are_not_installed() {
        let (_folder, game) = game();
        std::fs::write(
            game.mods_dir().join("shared/sgmod/sgmod.lua"),
            "Sgmod.VERSION = \"0.1.0\"\n",
        )
        .unwrap();
        install_mod(&packaged("Base", "1.0.0", &[], false), &game).unwrap();
        let installed = install_mod(
            &packaged(
                "Addon",
                "1.0.0",
                &[
                    "someone-SGMod-0.1.0",
                    "someone-Base-1.0.0",
                    "someone-Gone-2.0.0",
                ],
                false,
            ),
            &game,
        )
        .unwrap();
        assert_eq!(installed.missing, vec!["someone-Gone-2.0.0".to_string()]);
    }

    #[test]
    fn refuses_zips_that_are_not_mod_packages() {
        let (_folder, game) = game();
        let mut bytes = Vec::new();
        {
            let mut archive = zip::ZipWriter::new(Cursor::new(&mut bytes));
            let options = zip::write::SimpleFileOptions::default();
            archive.start_file("manifest.json", options).unwrap();
            archive
                .write_all(Manifest::new("Empty").to_json().as_bytes())
                .unwrap();
            archive.start_file("../escape.txt", options).unwrap();
            archive.finish().unwrap();
        }
        let error = install_mod(&bytes, &game).unwrap_err().to_string();
        assert!(error.contains("unsafe path"), "{error}");
        assert!(install_mod(b"not a zip", &game).is_err());
    }

    #[test]
    fn installs_the_library_over_an_old_one() {
        let (folder, game) = game();
        let old = game.mods_dir().join("shared/sgmod/removed.lua");
        std::fs::write(&old, "").unwrap();
        let mut bytes = Vec::new();
        {
            let mut archive = zip::ZipWriter::new(Cursor::new(&mut bytes));
            let options = zip::write::SimpleFileOptions::default();
            archive.start_file(LIBRARY_ENTRY, options).unwrap();
            archive.write_all(b"Sgmod.VERSION = \"0.2.0\"\n").unwrap();
            archive
                .start_file(format!("{UE4SS}/Mods/SGModLoader/enabled.txt"), options)
                .unwrap();
            archive.finish().unwrap();
        }
        assert_eq!(install_library(&bytes, &game).unwrap().version, "0.2.0");
        assert!(!old.exists());
        assert!(
            folder
                .path()
                .join(UE4SS)
                .join("Mods/SGModLoader/enabled.txt")
                .is_file()
        );
        let error = install_library(&packaged("Speedy", "1.0.0", &[], false), &game)
            .unwrap_err()
            .to_string();
        assert!(error.contains("not an SGMod release"), "{error}");
    }

    fn library_with_edited_copy(game_files_sha256: &str) -> Vec<u8> {
        let list = serde_json::to_string(&[Override {
            asset: "/Game/UI/W_Screen".to_string(),
            pak: "SGModScreen_P".to_string(),
            game_build: "1.0.1".to_string(),
            game_files_sha256: game_files_sha256.to_string(),
        }])
        .unwrap();
        let mut bytes = Vec::new();
        let mut archive = zip::ZipWriter::new(Cursor::new(&mut bytes));
        let options = zip::write::SimpleFileOptions::default();
        let paks = "NinjaGarden/Content/Paks/~mods/SGMod";
        for (name, text) in [
            (LIBRARY_ENTRY.to_string(), "Sgmod.VERSION = \"0.3.0\"\n"),
            (LIBRARY_OVERRIDES_ENTRY.to_string(), list.as_str()),
            (format!("{paks}/SGMod_P.utoc"), "table"),
            (format!("{paks}/SGModScreen_P.utoc"), "screen"),
            (format!("{paks}/SGModScreen_P.ucas"), "screen"),
        ] {
            archive.start_file(name, options).unwrap();
            archive.write_all(text.as_bytes()).unwrap();
        }
        archive.finish().unwrap();
        bytes
    }

    #[test]
    fn the_library_installs_its_edited_copy_only_for_the_game_files_it_was_made_from() {
        let (_folder, game) = game();
        let container = game
            .root()
            .join("NinjaGarden/Content/Paks/NinjaGarden-Windows.utoc");
        std::fs::create_dir_all(container.parent().unwrap()).unwrap();
        std::fs::write(&container, "build one").unwrap();
        let current = overrides::game_files_sha256(&game).unwrap();
        let paks = game.paks_dir().join("SGMod");

        let installed = install_library(&library_with_edited_copy(&current), &game).unwrap();
        assert!(installed.left_out.is_empty());
        assert!(paks.join("SGMod_P.utoc").is_file() && paks.join("SGModScreen_P.ucas").is_file());

        let error = install_mod(
            &packaged_override("Rival", "/Game/UI/W_Screen", &current),
            &game,
        )
        .unwrap_err();
        assert!(format!("{error:#}").contains("which SGMod replaces"));

        std::fs::write(&container, "build two").unwrap();
        let removed = overrides::remove_stale(&game).unwrap();
        assert!(removed[0].contains("removed SGMod's edited copy of /Game/UI/W_Screen"));
        assert!(paks.join("SGMod_P.utoc").is_file() && !paks.join("SGModScreen_P.ucas").exists());
        assert!(overrides::remove_stale(&game).unwrap().is_empty());
        let installed = install_library(&library_with_edited_copy(&current), &game).unwrap();
        assert!(installed.left_out[0].contains("/Game/UI/W_Screen"));
        assert!(paks.join("SGMod_P.utoc").is_file());
        assert!(
            !paks.join("SGModScreen_P.utoc").exists() && !paks.join("SGModScreen_P.ucas").exists()
        );
    }

    #[test]
    fn installs_ue4ss_next_to_the_game() {
        let folder = tempfile::tempdir().unwrap();
        std::fs::create_dir_all(folder.path().join("NinjaGarden/Binaries/Win64")).unwrap();
        let game = Game::locate_without_ue4ss(Some(folder.path())).unwrap();
        assert!(!game.has_ue4ss());
        let mut bytes = Vec::new();
        {
            let mut archive = zip::ZipWriter::new(Cursor::new(&mut bytes));
            let options = zip::write::SimpleFileOptions::default();
            for name in ["dwmapi.dll", "ue4ss/UE4SS.dll", "ue4ss/Mods/mods.txt"] {
                archive.start_file(name, options).unwrap();
            }
            archive.finish().unwrap();
        }
        install_ue4ss(&bytes, &game).unwrap();
        assert!(game.has_ue4ss());
        assert!(game.binaries_dir().join("dwmapi.dll").is_file());
        assert!(Game::locate(Some(folder.path())).is_ok());
        let error = install_ue4ss(&packaged("Speedy", "1.0.0", &[], false), &game)
            .unwrap_err()
            .to_string();
        assert!(error.contains("not a UE4SS release"), "{error}");
    }

    #[test]
    fn lists_and_removes_installed_mods() {
        let (_folder, game) = game();
        install_mod(&packaged("Speedy", "1.0.0", &[], true), &game).unwrap();
        install_mod(&packaged("Other", "0.2.0", &[], false), &game).unwrap();
        std::fs::remove_file(game.mods_dir().join("Other/enabled.txt")).unwrap();
        std::fs::write(game.mods_dir().join("mods.txt"), "Other : 0\n").unwrap();
        let names: Vec<(String, bool)> = list(&game)
            .unwrap()
            .into_iter()
            .map(|info| (info.name, info.enabled))
            .collect();
        assert_eq!(
            names,
            vec![("Other".to_string(), false), ("Speedy".to_string(), true)]
        );
        remove("Speedy", &game).unwrap();
        assert!(!game.mods_dir().join("Speedy").exists());
        assert!(!game.tags_dir().join("SGMod_Speedy.ini").exists());
        assert!(remove("shared", &game).is_err());
        assert!(remove("../x", &game).is_err());
    }
}
