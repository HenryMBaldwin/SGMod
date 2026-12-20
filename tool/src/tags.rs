//! Gameplay tags for the items and unlocks a mod declares in content.json, written where the game reads them at
//! startup.

use std::collections::BTreeMap;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use serde::Deserialize;

use crate::game::Game;
use crate::project::Project;

const CONTENT_FILE: &str = "content.json";
const TAGS_HEADER: &str = "[/Script/GameplayTags.GameplayTagsList]";

#[derive(Deserialize)]
struct Content {
    #[serde(default)]
    items: Vec<ContentItem>,
    #[serde(default)]
    unlocks: Vec<ContentUnlock>,
}

/// An unlock in content.json: its id, or its id and the kind of item it unlocks.
#[derive(Deserialize)]
#[serde(untagged)]
enum ContentUnlock {
    Id(String),
    WithKind { id: String, kind: Option<String> },
}

/// The progression family the game's unlock screen shows for a kind of item.
fn screen_family(kind: &str) -> Option<&'static str> {
    Some(match kind {
        "seed" => "Progression.Item",
        "relic" => "Progression.Utility",
        "calling" => "Progression.Mushroom",
        "weapon" => "Progression.Weapon",
        "class" => "Progression.Class",
        _ => return None,
    })
}

#[derive(Deserialize)]
struct ContentItem {
    id: String,
    from: Option<String>,
    kind: Option<String>,
}

/// The result of declaring a mod's tags.
#[derive(Debug, PartialEq)]
pub struct Declared {
    pub file: PathBuf,
    pub added: usize,
}

/// Lists the tag of every item and unlock in the project's content.json in the game's tag file for the mod, keeping lines
/// already there; returns None when the project has no content.json.
pub fn declare(project: &Project, game: &Game) -> Result<Option<Declared>> {
    declare_for(project.name(), &project.root, game)
}

/// declare for the mod called name whose content.json, if any, is in folder.
pub fn declare_for(name: &str, folder: &Path, game: &Game) -> Result<Option<Declared>> {
    let content_path = folder.join(CONTENT_FILE);
    if !content_path.is_file() {
        return Ok(None);
    }
    let content: Content = serde_json::from_str(&read(&content_path)?)
        .with_context(|| format!("{} is not valid content", content_path.display()))?;
    let families = families(&game.shared_dir())?;
    let owner: String = name
        .chars()
        .map(|character| {
            if character.is_ascii_alphanumeric() || character == '_' {
                character
            } else {
                '_'
            }
        })
        .collect();

    let mut lines = Vec::new();
    for item in &content.items {
        let kind = match (&item.kind, &item.from) {
            (Some(kind), _) => kind.as_str(),
            (None, Some(from)) => match from.split_once(':') {
                Some((kind, _)) => kind,
                None => bail!(
                    "{}: {}: from must be \"<kind>:<id>\"",
                    content_path.display(),
                    item.id
                ),
            },
            (None, None) => bail!(
                "{}: {}: needs from, or asset and kind",
                content_path.display(),
                item.id
            ),
        };
        let Some(family) = families.get(kind) else {
            bail!(
                "{}: {}: unknown item kind {kind:?}",
                content_path.display(),
                item.id
            );
        };
        lines.push(format!(
            "GameplayTagList=(Tag=\"Item.{family}.{owner}_{}\",DevComment=\"SGMod {}\")",
            item.id, name
        ));
    }
    for unlock in &content.unlocks {
        let (id, kind) = match unlock {
            ContentUnlock::Id(id) => (id, None),
            ContentUnlock::WithKind { id, kind } => (id, kind.as_deref()),
        };
        let parent = match kind {
            None => "Progression.Mod".to_string(),
            Some(kind) => match screen_family(kind) {
                Some(family) => format!("{family}.Mod"),
                None => bail!(
                    "content.json: unlock {id} has kind {kind:?}; it must be seed, relic, calling, weapon or class"
                ),
            },
        };
        lines.push(format!(
            "GameplayTagList=(Tag=\"{parent}.{owner}.{id}\",DevComment=\"SGMod {name}\")"
        ));
    }

    let file = game.tags_dir().join(format!("SGMod_{name}.ini"));
    let mut contents =
        std::fs::read_to_string(&file).unwrap_or_else(|_| format!("{TAGS_HEADER}\n"));
    let mut added = 0;
    for line in lines {
        if !contents.lines().any(|existing| existing == line) {
            if !contents.ends_with('\n') {
                contents.push('\n');
            }
            contents.push_str(&line);
            contents.push('\n');
            added += 1;
        }
    }
    if added > 0 {
        std::fs::create_dir_all(game.tags_dir())
            .with_context(|| format!("could not create {}", game.tags_dir().display()))?;
        std::fs::write(&file, contents)
            .with_context(|| format!("could not write {}", file.display()))?;
    }
    Ok(Some(Declared { file, added }))
}

fn read(path: &Path) -> Result<String> {
    std::fs::read_to_string(path).with_context(|| format!("could not read {}", path.display()))
}

fn families(shared_dir: &Path) -> Result<BTreeMap<String, String>> {
    let path = shared_dir.join("sgmod/game/generated/item_families.json");
    let text = std::fs::read_to_string(&path).with_context(|| {
        format!(
            "could not read {}; install SGMod 0.1.0 or later in the game",
            path.display()
        )
    })?;
    serde_json::from_str(&text).with_context(|| format!("{} is not valid", path.display()))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::manifest::Manifest;

    const UE4SS: &str = "NinjaGarden/Binaries/Win64/ue4ss";

    fn setup(content: Option<&str>) -> (tempfile::TempDir, Project, Game) {
        let folder = tempfile::tempdir().unwrap();
        let project_root = folder.path().join("MyMod");
        std::fs::create_dir_all(&project_root).unwrap();
        std::fs::write(
            project_root.join("manifest.json"),
            Manifest::new("MyMod").to_json(),
        )
        .unwrap();
        if let Some(content) = content {
            std::fs::write(project_root.join(CONTENT_FILE), content).unwrap();
        }
        let generated = folder
            .path()
            .join("game")
            .join(UE4SS)
            .join("Mods/shared/sgmod/game/generated");
        std::fs::create_dir_all(&generated).unwrap();
        std::fs::write(
            generated.join("item_families.json"),
            r#"{ "seed": "Seed", "weapon": "Tree" }"#,
        )
        .unwrap();
        let project = Project::find(&project_root).unwrap();
        let game = Game::locate(Some(&folder.path().join("game"))).unwrap();
        (folder, project, game)
    }

    #[test]
    fn writes_one_tag_per_item_in_the_format_sgmod_writes() {
        let (_folder, project, game) = setup(Some(
            r#"{ "items": [ { "id": "Quickening", "from": "seed:HealStatBuff" },
                            { "id": "Blade", "from": "weapon:Mace" } ] }"#,
        ));
        let declared = declare(&project, &game).unwrap().unwrap();
        assert_eq!(declared.added, 2);
        assert!(
            declared
                .file
                .ends_with("NinjaGarden/Config/Tags/SGMod_MyMod.ini")
        );
        assert_eq!(
            std::fs::read_to_string(&declared.file).unwrap(),
            "[/Script/GameplayTags.GameplayTagsList]\n\
             GameplayTagList=(Tag=\"Item.Seed.MyMod_Quickening\",DevComment=\"SGMod MyMod\")\n\
             GameplayTagList=(Tag=\"Item.Tree.MyMod_Blade\",DevComment=\"SGMod MyMod\")\n"
        );
    }

    #[test]
    fn an_item_with_an_asset_takes_its_family_from_its_kind() {
        let (_folder, project, game) = setup(Some(
            r#"{ "items": [ { "id": "Ember", "kind": "weapon", "asset": "/Game/Mods/MyMod/Item_Ember.Item_Ember" } ] }"#,
        ));
        let declared = declare(&project, &game).unwrap().unwrap();
        let written = std::fs::read_to_string(&declared.file).unwrap();
        assert!(
            written.contains("Tag=\"Item.Tree.MyMod_Ember\""),
            "{written}"
        );

        let (_folder, project, game) = setup(Some(r#"{ "items": [ { "id": "Bare" } ] }"#));
        let error = declare(&project, &game).unwrap_err().to_string();
        assert!(
            error.contains("Bare: needs from, or asset and kind"),
            "{error}"
        );
    }

    #[test]
    fn writes_a_progression_tag_per_unlock() {
        let (_folder, project, game) = setup(Some(
            r#"{ "unlocks": ["Crown", { "id": "Thorn", "kind": "seed" }] }"#,
        ));
        let declared = declare(&project, &game).unwrap().unwrap();
        assert_eq!(declared.added, 2);
        let written = std::fs::read_to_string(&declared.file).unwrap();
        assert!(written.contains(
            "GameplayTagList=(Tag=\"Progression.Mod.MyMod.Crown\",DevComment=\"SGMod MyMod\")"
        ));
        assert!(written.contains(
            "GameplayTagList=(Tag=\"Progression.Item.Mod.MyMod.Thorn\",DevComment=\"SGMod MyMod\")"
        ));
    }

    #[test]
    fn keeps_existing_lines_and_adds_only_new_tags() {
        let (_folder, project, game) = setup(Some(
            r#"{ "items": [ { "id": "Quickening", "from": "seed:A" } ] }"#,
        ));
        std::fs::create_dir_all(game.tags_dir()).unwrap();
        let file = game.tags_dir().join("SGMod_MyMod.ini");
        let existing = "[/Script/GameplayTags.GameplayTagsList]\n\
                        GameplayTagList=(Tag=\"Item.Seed.MyMod_FromCode\",DevComment=\"SGMod MyMod\")";
        std::fs::write(&file, existing).unwrap();
        assert_eq!(declare(&project, &game).unwrap().unwrap().added, 1);
        assert_eq!(declare(&project, &game).unwrap().unwrap().added, 0);
        let contents = std::fs::read_to_string(&file).unwrap();
        assert!(
            contents.contains("MyMod_FromCode") && contents.contains("MyMod_Quickening"),
            "{contents}"
        );
    }

    #[test]
    fn a_project_without_content_declares_nothing() {
        let (_folder, project, game) = setup(None);
        assert_eq!(declare(&project, &game).unwrap(), None);
        assert!(!game.tags_dir().exists());
    }

    #[test]
    fn unknown_kinds_and_missing_sgmod_are_errors() {
        let (folder, project, game) =
            setup(Some(r#"{ "items": [ { "id": "X", "from": "spell:Y" } ] }"#));
        let error = declare(&project, &game).unwrap_err().to_string();
        assert!(error.contains("unknown item kind \"spell\""), "{error}");
        std::fs::remove_dir_all(
            folder
                .path()
                .join("game")
                .join(UE4SS)
                .join("Mods/shared/sgmod"),
        )
        .unwrap();
        let error = format!("{:#}", declare(&project, &game).unwrap_err());
        assert!(error.contains("install SGMod"), "{error}");
    }
}
