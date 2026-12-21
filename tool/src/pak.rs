//! `sgmod pak`: cooks the mod's assets in its Unreal project and packs them into paks/.

use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

use anyhow::{Context, Result, bail};
use serde::Deserialize;
use walkdir::WalkDir;

use crate::project::Project;
use crate::unreal::{PROJECT_FILE, mod_content_dir};

/// The engine version the game was built with.
const GAME_ENGINE: (u32, u32) = (5, 8);
/// The project name in cooked paths, from the project file.
const COOKED_PROJECT: &str = "NinjaGarden";

#[cfg(windows)]
mod host {
    pub const BINARIES: &str = "Engine/Binaries/Win64";
    pub const EDITOR: &str = "UnrealEditor-Cmd.exe";
    pub const UNREAL_PAK: &str = "UnrealPak.exe";
    pub const BUILD_SCRIPT: &str = "Engine/Build/BatchFiles/Build.bat";
    pub const BUILD_PLATFORM: &str = "Win64";
    pub const COOK_PLATFORM: &str = "Windows";
    pub const BUILD_FLAGS: &[&str] = &[];
}

#[cfg(not(windows))]
mod host {
    pub const BINARIES: &str = "Engine/Binaries/Linux";
    pub const EDITOR: &str = "UnrealEditor-Cmd";
    pub const UNREAL_PAK: &str = "UnrealPak";
    pub const BUILD_SCRIPT: &str = "Engine/Build/BatchFiles/Linux/Build.sh";
    pub const BUILD_PLATFORM: &str = "Linux";
    pub const COOK_PLATFORM: &str = "Linux";
    /// The Unreal Build Accelerator's Linux link step fails to start rm.
    pub const BUILD_FLAGS: &[&str] = &["-NoUBA"];
}

/// An Unreal Engine install, found by the folder that holds Engine/.
#[derive(Debug)]
pub struct Engine {
    root: PathBuf,
}

#[derive(Deserialize)]
#[serde(rename_all = "PascalCase")]
struct BuildVersion {
    major_version: u32,
    minor_version: u32,
}

impl Engine {
    /// The engine at given, or the first default install found, checked to be the game's engine version.
    pub fn locate(given: Option<&Path>) -> Result<Self> {
        let candidates = match given {
            Some(path) => vec![path.to_path_buf()],
            None => default_locations(),
        };
        let Some(root) = candidates
            .into_iter()
            .find(|root| root.join(host::BINARIES).join(host::EDITOR).is_file())
        else {
            bail!(
                "could not find Unreal Engine {}.{}; pass --engine <folder> or set UE_ROOT to the folder that contains Engine",
                GAME_ENGINE.0,
                GAME_ENGINE.1
            );
        };
        let version_path = root.join("Engine/Build/Build.version");
        let text = std::fs::read_to_string(&version_path)
            .with_context(|| format!("could not read {}", version_path.display()))?;
        let version: BuildVersion = serde_json::from_str(&text)
            .with_context(|| format!("{} is not valid", version_path.display()))?;
        if (version.major_version, version.minor_version) != GAME_ENGINE {
            bail!(
                "{} is Unreal Engine {}.{}; Serpent's Gaze needs {}.{}",
                root.display(),
                version.major_version,
                version.minor_version,
                GAME_ENGINE.0,
                GAME_ENGINE.1
            );
        }
        Ok(Self { root })
    }

    pub fn root(&self) -> &Path {
        &self.root
    }

    fn binary(&self, name: &str) -> PathBuf {
        self.root.join(host::BINARIES).join(name)
    }
}

fn default_locations() -> Vec<PathBuf> {
    let mut locations = Vec::new();
    if let Some(home) = std::env::var_os("HOME") {
        let home = PathBuf::from(home);
        locations.push(home.join("UnrealEngine-5.8.1"));
        locations.push(home.join("UnrealEngine"));
    }
    if cfg!(windows) {
        locations.push(PathBuf::from(r"C:\Program Files\Epic Games\UE_5.8"));
    }
    locations
}

/// The mod's Unreal project file, when the project exists and this version of sgmod made it.
fn current_project(project: &Project) -> Result<PathBuf> {
    let unreal = project.unreal_dir();
    let uproject = unreal.join(PROJECT_FILE);
    if !uproject.is_file() {
        bail!(
            "{} has no Unreal project; create it with sgmod unreal",
            project.root.display()
        );
    }
    if !crate::unreal::is_current(project) {
        bail!(
            "{} was made by another version of sgmod; bring it up to date with sgmod unreal --update",
            unreal.display()
        );
    }
    Ok(uproject)
}

fn build_plugin(engine: &Engine, uproject: &Path, logs: &Path) -> Result<()> {
    let mut build = Command::new(engine.root.join(host::BUILD_SCRIPT));
    build
        .args(["ModKitEditor", host::BUILD_PLATFORM, "Development"])
        .arg(format!("-Project={}", uproject.display()))
        .arg("-WaitMutex")
        .args(host::BUILD_FLAGS);
    run(build, &logs.join("build.log"), "building the editor plugin")
}

/// The editor script that makes each stand-in and writes what went wrong, one line each, to `result`.
fn stand_in_script(blueprints: &[String], result: &Path) -> String {
    let names: Vec<String> = blueprints.iter().map(|name| format!("{name:?}")).collect();
    format!(
        "import unreal\n\nproblems = []\nfor name in [{}]:\n    problem = unreal.SGModKitLibrary.make_stand_in(name)\n    if problem:\n        problems.append(name + \": \" + problem)\nwith open({:?}, \"w\") as result:\n    result.write(\"\\n\".join(problems))\n",
        names.join(", "),
        result.display().to_string()
    )
}

/// Makes a stand-in in the mod's Unreal project for each of the game's Blueprints named, such as
/// "BP_TreeWeaponActorBase".
///
/// # Errors
///
/// Fails when the project is missing or out of date, the editor fails, or a stand-in could not be made.
pub fn stand_ins(
    project: &Project,
    engine: &Engine,
    blueprints: &[String],
    mut report: impl FnMut(&str),
) -> Result<()> {
    let uproject = current_project(project)?;
    let logs = project.unreal_dir().join("Saved/sgmod");
    std::fs::create_dir_all(&logs)
        .with_context(|| format!("could not create {}", logs.display()))?;
    report("building the editor plugin");
    build_plugin(engine, &uproject, &logs)?;

    report("making the stand-ins");
    let script = logs.join("standins.py");
    let result = logs.join("standins.txt");
    let _ = std::fs::remove_file(&result);
    std::fs::write(&script, stand_in_script(blueprints, &result))
        .with_context(|| format!("could not write {}", script.display()))?;
    let mut editor = Command::new(engine.binary(host::EDITOR));
    editor
        .arg(&uproject)
        .arg("-run=pythonscript")
        .arg(format!("-script={}", script.display()))
        .args(["-unattended", "-nosplash", "-nullrhi", "-stdout"]);
    run(editor, &logs.join("standins.log"), "making the stand-ins")?;
    let problems = std::fs::read_to_string(&result).with_context(|| {
        format!(
            "the editor made no stand-ins; see {}",
            logs.join("standins.log").display()
        )
    })?;
    if !problems.trim().is_empty() {
        bail!("{}", problems.trim());
    }
    Ok(())
}

/// The package path of each map under the mod's asset folder, for the cook's -Map argument.
fn map_packages(assets: &Path, name: &str) -> Result<Vec<String>> {
    let mut maps = Vec::new();
    for entry in walkdir::WalkDir::new(assets).sort_by_file_name() {
        let entry = entry.with_context(|| format!("could not read {}", assets.display()))?;
        let path = entry.path();
        if path
            .extension()
            .is_some_and(|extension| extension == "umap")
        {
            let relative = path
                .strip_prefix(assets)
                .expect("the walk stays inside the folder")
                .with_extension("");
            let relative = relative.to_string_lossy().replace('\\', "/");
            maps.push(format!("/Game/Mods/{name}/{relative}"));
        }
    }
    Ok(maps)
}

/// What sgmod pak built.
#[derive(Debug)]
pub struct Built {
    /// The cooked files packed, relative to the mod's asset folder.
    pub files: Vec<String>,
    /// The paks written, in paks/.
    pub paks: Vec<PathBuf>,
    pub logs: PathBuf,
}

/// Builds the kit's editor plugin, cooks Content/Mods/<mod> for this computer's platform and writes
/// paks/<mod>_P.pak, .utoc and .ucas; progress goes to report.
pub fn build(project: &Project, engine: &Engine, mut report: impl FnMut(&str)) -> Result<Built> {
    let unreal = project.unreal_dir();
    let uproject = current_project(project)?;
    let name = project.name();
    let assets = mod_content_dir(&unreal, name);
    let logs = unreal.join("Saved/sgmod");
    std::fs::create_dir_all(&logs)
        .with_context(|| format!("could not create {}", logs.display()))?;

    report("building the editor plugin");
    build_plugin(engine, &uproject, &logs)?;

    report(&format!("cooking {}", assets.display()));
    let cooked = unreal.join("Saved/Cooked").join(host::COOK_PLATFORM);
    if cooked.exists() {
        std::fs::remove_dir_all(&cooked)
            .with_context(|| format!("could not clear {}", cooked.display()))?;
    }
    let mut cook = Command::new(engine.binary(host::EDITOR));
    cook.arg(&uproject)
        .args([
            "-run=cook",
            "-unattended",
            "-nosplash",
            "-nullrhi",
            "-stdout",
        ])
        .arg(format!("-targetplatform={}", host::COOK_PLATFORM))
        .arg(format!("-CookDir={}", assets.display()));
    let maps = map_packages(&assets, name)?;
    if !maps.is_empty() {
        cook.arg(format!("-Map={}", maps.join("+")));
    }
    run(cook, &logs.join("cook.log"), "cooking")?;

    let cooked_assets = cooked.join(COOKED_PROJECT).join("Content/Mods").join(name);
    let files = cooked_files(&cooked_assets)?;
    if files.is_empty() {
        bail!(
            "the cook wrote nothing for {}; put the mod's assets in that folder",
            assets.display()
        );
    }
    let response = logs.join("files.txt");
    std::fs::write(&response, response_file(&cooked_assets, name, &files))
        .with_context(|| format!("could not write {}", response.display()))?;

    report("packing");
    let out = project.paks_dir();
    std::fs::create_dir_all(&out).with_context(|| format!("could not create {}", out.display()))?;
    let paks: Vec<PathBuf> = ["pak", "utoc", "ucas"]
        .iter()
        .map(|extension| out.join(format!("{name}_P.{extension}")))
        .collect();
    for pak in &paks {
        if pak.exists() {
            std::fs::remove_file(pak)
                .with_context(|| format!("could not replace {}", pak.display()))?;
        }
    }
    let mut pak = Command::new(engine.binary(host::UNREAL_PAK));
    pak.arg(&paks[0])
        .arg(format!("-create={}", response.display()));
    run(pak, &logs.join("pak.log"), "writing the pak")?;

    let commands = logs.join("iostore-commands.txt");
    std::fs::write(
        &commands,
        format!(
            "-Output={} -ContainerName={name} -ResponseFile={}\n",
            paks[1].display(),
            response.display()
        ),
    )?;
    let global = logs.join("global.utoc");
    let metadata = cooked.join(COOKED_PROJECT).join("Metadata");
    let mut iostore = Command::new(engine.binary(host::UNREAL_PAK));
    iostore
        .arg(&global)
        .arg(format!("-CreateGlobalContainer={}", global.display()))
        .arg(format!("-CookedDirectory={}", cooked.display()))
        .arg(format!(
            "-PackageStoreManifest={}",
            metadata.join("packagestore.manifest").display()
        ))
        .arg(format!(
            "-ScriptObjects={}",
            metadata.join("scriptobjects.bin").display()
        ))
        .arg(format!("-Commands={}", commands.display()));
    run(
        iostore,
        &logs.join("iostore.log"),
        "writing the IoStore container",
    )?;
    for leftover in [global.clone(), global.with_extension("ucas")] {
        if leftover.exists() {
            std::fs::remove_file(&leftover)?;
        }
    }
    if let Some(missing) = paks.iter().find(|pak| !pak.is_file()) {
        bail!(
            "UnrealPak did not write {}; see the logs in {}",
            missing.display(),
            logs.display()
        );
    }
    Ok(Built { files, paks, logs })
}

/// Runs command with its output in log, failing with what it was doing when it exits with an error.
fn run(mut command: Command, log: &Path, doing: &str) -> Result<()> {
    let file = std::fs::File::create(log)
        .with_context(|| format!("could not create {}", log.display()))?;
    let status = command
        .stdin(Stdio::null())
        .stdout(file.try_clone()?)
        .stderr(file)
        .status()
        .with_context(|| format!("could not start {doing}"))?;
    if !status.success() {
        bail!("{doing} failed; see {}", log.display());
    }
    Ok(())
}

/// The cooked files under folder, relative to it, with forward slashes, sorted.
fn cooked_files(folder: &Path) -> Result<Vec<String>> {
    if !folder.is_dir() {
        return Ok(Vec::new());
    }
    let mut files = Vec::new();
    for entry in WalkDir::new(folder) {
        let entry = entry?;
        if entry.file_type().is_file() {
            let relative = entry.path().strip_prefix(folder)?;
            files.push(relative.to_string_lossy().replace('\\', "/"));
        }
    }
    files.sort();
    Ok(files)
}

/// UnrealPak's response file, listing each cooked file with the path the game mounts it at.
fn response_file(folder: &Path, name: &str, files: &[String]) -> String {
    files
        .iter()
        .map(|file| {
            format!(
                "\"{}\" \"../../../{COOKED_PROJECT}/Content/Mods/{name}/{file}\"\n",
                folder.join(file).display()
            )
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn lists_the_maps_in_the_mods_folder_as_packages() {
        let folder = tempfile::tempdir().unwrap();
        let assets = folder.path().join("Content/Mods/MyRoom");
        std::fs::create_dir_all(assets.join("Maps")).unwrap();
        std::fs::write(assets.join("SM_Box.uasset"), "").unwrap();
        std::fs::write(assets.join("L_Room.umap"), "").unwrap();
        std::fs::write(assets.join("Maps/L_Annex.umap"), "").unwrap();
        assert_eq!(
            map_packages(&assets, "MyRoom").unwrap(),
            ["/Game/Mods/MyRoom/L_Room", "/Game/Mods/MyRoom/Maps/L_Annex"]
        );
    }

    fn engine_folder(version: &str) -> tempfile::TempDir {
        let folder = tempfile::tempdir().unwrap();
        let binaries = folder.path().join(host::BINARIES);
        std::fs::create_dir_all(&binaries).unwrap();
        std::fs::write(binaries.join(host::EDITOR), "").unwrap();
        std::fs::create_dir_all(folder.path().join("Engine/Build")).unwrap();
        std::fs::write(folder.path().join("Engine/Build/Build.version"), version).unwrap();
        folder
    }

    #[test]
    fn locates_an_engine_of_the_games_version_only() {
        let matching =
            engine_folder(r#"{"MajorVersion": 5, "MinorVersion": 8, "PatchVersion": 1}"#);
        assert_eq!(
            Engine::locate(Some(matching.path())).unwrap().root(),
            matching.path()
        );
        let older = engine_folder(r#"{"MajorVersion": 5, "MinorVersion": 4, "PatchVersion": 0}"#);
        let error = Engine::locate(Some(older.path())).unwrap_err().to_string();
        assert!(
            error.contains("5.4") && error.contains("needs 5.8"),
            "{error}"
        );
        let empty = tempfile::tempdir().unwrap();
        assert!(
            Engine::locate(Some(empty.path()))
                .unwrap_err()
                .to_string()
                .contains("UE_ROOT")
        );
    }

    #[test]
    fn packs_every_cooked_file_at_its_game_path() {
        let folder = tempfile::tempdir().unwrap();
        for file in ["SM_Hat.uasset", "SM_Hat.uexp", "Textures/T_Hat.ubulk"] {
            let path = folder.path().join(file);
            std::fs::create_dir_all(path.parent().unwrap()).unwrap();
            std::fs::write(path, "").unwrap();
        }
        let files = cooked_files(folder.path()).unwrap();
        assert_eq!(
            files,
            ["SM_Hat.uasset", "SM_Hat.uexp", "Textures/T_Hat.ubulk"]
        );
        let response = response_file(folder.path(), "MyHat", &files);
        let last = response.lines().last().unwrap();
        assert!(
            last.ends_with("\"../../../NinjaGarden/Content/Mods/MyHat/Textures/T_Hat.ubulk\""),
            "{last}"
        );
        assert!(
            cooked_files(&folder.path().join("missing"))
                .unwrap()
                .is_empty()
        );
    }
}
