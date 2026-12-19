//! The load order of installed mods, kept in UE4SS's mods.txt.

use std::collections::BTreeMap;

use anyhow::{Context, Result, bail};

use crate::game::Game;
use crate::install::{self, ModInfo};

/// UE4SS keeps its Keybinds mod last; managed mods go above it.
const KEYBINDS: &str = "Keybinds";
const KEYBINDS_COMMENT: &str = "; Built-in keybinds, do not move up!";

/// The installed mods in load order: the order mods.txt lists them, then the unlisted ones by name, with each mod
/// moved after the mods it depends on.
pub fn read(game: &Game) -> Result<Vec<ModInfo>> {
    let mut mods = install::list(game)?;
    let positions: BTreeMap<String, usize> = install::mods_txt(&game.mods_dir())
        .into_iter()
        .enumerate()
        .map(|(position, (name, _))| (name, position))
        .collect();
    mods.sort_by_key(|info| {
        (
            positions.get(&info.name).copied().unwrap_or(usize::MAX),
            info.name.clone(),
        )
    });
    Ok(settle(mods))
}

/// The mods in their current order as far as dependencies allow: each comes after the mods it depends on. Mods in
/// a dependency cycle keep their order at the end.
pub fn settle(mods: Vec<ModInfo>) -> Vec<ModInfo> {
    let mut remaining = mods;
    let mut settled: Vec<ModInfo> = Vec::with_capacity(remaining.len());
    while !remaining.is_empty() {
        let ready = remaining.iter().position(|info| {
            info.dependencies.iter().all(|dependency| {
                !remaining
                    .iter()
                    .any(|other| &other.name == dependency && other.name != info.name)
            })
        });
        match ready {
            Some(index) => settled.push(remaining.remove(index)),
            None => settled.append(&mut remaining),
        }
    }
    settled
}

/// Writes the mods' order and on or off state into mods.txt and removes their enabled.txt.
///
/// # Errors
/// Fails, changing nothing, if a mod would come before one it depends on.
pub fn write(game: &Game, mods: &[ModInfo]) -> Result<()> {
    if let Some(problem) = check(mods) {
        bail!("{problem}");
    }
    let mods_dir = game.mods_dir();
    let path = mods_dir.join("mods.txt");
    let text = std::fs::read_to_string(&path).unwrap_or_default();
    let entries: Vec<(&str, bool)> = mods
        .iter()
        .map(|info| (info.name.as_str(), info.enabled))
        .collect();
    std::fs::write(&path, rewrite(&text, &entries))
        .with_context(|| format!("could not write {}", path.display()))?;
    for info in mods {
        let enabled = mods_dir.join(&info.name).join("enabled.txt");
        if enabled.exists() {
            std::fs::remove_file(&enabled)
                .with_context(|| format!("could not remove {}", enabled.display()))?;
        }
    }
    Ok(())
}

/// The first mod that comes before a mod it depends on, as a message, or None when the order is valid.
pub fn check(mods: &[ModInfo]) -> Option<String> {
    let positions: BTreeMap<&str, usize> = mods
        .iter()
        .enumerate()
        .map(|(position, info)| (info.name.as_str(), position))
        .collect();
    for (position, info) in mods.iter().enumerate() {
        for dependency in &info.dependencies {
            if positions
                .get(dependency.as_str())
                .is_some_and(|&at| at > position)
            {
                return Some(format!(
                    "{} depends on {dependency}, so it has to load after it",
                    info.name
                ));
            }
        }
    }
    None
}

/// mods.txt with the entries' lines replaced: other lines stay where they are, and the entries go, in order, at the
/// place the first of them was, or above Keybinds, or at the end.
pub fn rewrite(text: &str, entries: &[(&str, bool)]) -> String {
    let is_entry = |line: &str| {
        let name = line.split(':').next().unwrap_or_default().trim();
        !line.contains(';') && entries.iter().any(|(entry, _)| *entry == name)
    };
    let lines: Vec<&str> = text.lines().collect();
    let first_entry = lines.iter().position(|line| is_entry(line));
    let keybinds = lines.iter().position(|line| {
        line.trim() == KEYBINDS_COMMENT
            || line.split(':').next().unwrap_or_default().trim() == KEYBINDS
    });
    let insert_at = first_entry.or(keybinds);
    let block: Vec<String> = entries
        .iter()
        .map(|(name, enabled)| format!("{name} : {}", u8::from(*enabled)))
        .collect();
    let mut output: Vec<String> = Vec::new();
    for (index, line) in lines.iter().enumerate() {
        if Some(index) == insert_at {
            output.extend(block.iter().cloned());
            if first_entry.is_none() {
                output.push(String::new());
            }
        }
        if !is_entry(line) {
            output.push(line.to_string());
        }
    }
    if insert_at.is_none() {
        if output.last().is_some_and(|line| !line.is_empty()) {
            output.push(String::new());
        }
        output.extend(block);
    }
    output.join("\n") + "\n"
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::testing::{game, packaged};

    fn info(name: &str, dependencies: &[&str]) -> ModInfo {
        ModInfo {
            name: name.to_string(),
            version: "1.0.0".to_string(),
            enabled: true,
            dependencies: dependencies.iter().map(|d| d.to_string()).collect(),
            source: None,
        }
    }

    #[test]
    fn rewrites_entries_in_place_and_keeps_other_lines() {
        let text = "BPModLoaderMod : 0\nBase : 1\n; note\nAddon : 1\n\n; Built-in keybinds, do not move up!\nKeybinds : 0\n";
        let rewritten = rewrite(text, &[("Addon", true), ("Base", false)]);
        assert_eq!(
            rewritten,
            "BPModLoaderMod : 0\nAddon : 1\nBase : 0\n; note\n\n; Built-in keybinds, do not move up!\nKeybinds : 0\n"
        );
    }

    #[test]
    fn puts_new_entries_above_keybinds_or_at_the_end() {
        let text = "Other : 1\n\n; Built-in keybinds, do not move up!\nKeybinds : 0\n";
        assert_eq!(
            rewrite(text, &[("Base", true)]),
            "Other : 1\n\nBase : 1\n\n; Built-in keybinds, do not move up!\nKeybinds : 0\n"
        );
        assert_eq!(
            rewrite("Other : 1\n", &[("Base", true)]),
            "Other : 1\n\nBase : 1\n"
        );
        assert_eq!(rewrite("", &[("Base", true)]), "Base : 1\n");
    }

    #[test]
    fn finds_a_mod_placed_before_its_dependency() {
        assert_eq!(
            check(&[info("Base", &[]), info("Addon", &["Base", "Elsewhere"])]),
            None
        );
        let problem = check(&[info("Addon", &["Base"]), info("Base", &[])]).unwrap();
        assert_eq!(problem, "Addon depends on Base, so it has to load after it");
    }

    #[test]
    fn settles_mods_after_their_dependencies_and_keeps_cycles() {
        let names = |mods: Vec<ModInfo>| mods.into_iter().map(|info| info.name).collect::<Vec<_>>();
        let settled = settle(vec![
            info("Addon", &["Base"]),
            info("Zed", &[]),
            info("Base", &[]),
        ]);
        assert_eq!(names(settled), ["Zed", "Base", "Addon"]);
        let cycle = settle(vec![info("A", &["B"]), info("B", &["A"]), info("C", &[])]);
        assert_eq!(names(cycle), ["C", "A", "B"]);
    }

    #[test]
    fn writes_and_reads_the_order_through_mods_txt() {
        let (folder, game) = game();
        for (name, dependencies) in [
            ("Base", vec![]),
            ("Addon", vec!["someone-Base-1.0.0"]),
            ("Zed", vec![]),
        ] {
            let zip = folder.path().join(format!("{name}.zip"));
            std::fs::write(&zip, packaged(name, "1.0.0", &dependencies, false)).unwrap();
            install::install_mod(&std::fs::read(&zip).unwrap(), &game).unwrap();
        }
        let names = |mods: &[ModInfo]| {
            mods.iter()
                .map(|info| info.name.clone())
                .collect::<Vec<_>>()
        };
        let mut mods = read(&game).unwrap();
        assert_eq!(names(&mods), ["Base", "Addon", "Zed"]);
        let mut wrong = mods.clone();
        wrong.swap(0, 1);
        assert!(write(&game, &wrong).is_err());

        mods[2].enabled = false;
        write(&game, &mods).unwrap();
        let reread = read(&game).unwrap();
        assert_eq!(names(&reread), ["Base", "Addon", "Zed"]);
        assert!(reread[0].enabled && reread[1].enabled && !reread[2].enabled);
        assert!(!game.mods_dir().join("Zed/enabled.txt").exists());
        assert_eq!(reread[1].dependencies, ["Base"]);
    }
}
