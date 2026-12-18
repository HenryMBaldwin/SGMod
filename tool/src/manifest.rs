//! The Thunderstore manifest every mod project carries.

use std::path::Path;

use anyhow::{Context, Result};
use serde::{Deserialize, Serialize};

const MAX_NAME_LENGTH: usize = 128;
const MAX_DESCRIPTION_LENGTH: usize = 250;

/// The fields of Thunderstore's `manifest.json`, in its order.
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct Manifest {
    pub name: String,
    pub version_number: String,
    pub website_url: String,
    pub description: String,
    pub dependencies: Vec<String>,
}

impl Manifest {
    /// A manifest for a new mod at version 0.1.0.
    pub fn new(name: &str) -> Self {
        Self {
            name: name.to_string(),
            version_number: "0.1.0".to_string(),
            website_url: String::new(),
            description: "A Serpent's Gaze mod built on SGMod.".to_string(),
            dependencies: Vec::new(),
        }
    }

    pub fn load(path: &Path) -> Result<Self> {
        let text = std::fs::read_to_string(path)
            .with_context(|| format!("could not read {}", path.display()))?;
        serde_json::from_str(&text)
            .with_context(|| format!("{} is not a valid manifest", path.display()))
    }

    pub fn to_json(&self) -> String {
        serde_json::to_string_pretty(self).expect("a manifest always serializes") + "\n"
    }

    /// Every way the manifest breaks Thunderstore's rules; empty when it is valid.
    pub fn problems(&self) -> Vec<String> {
        let mut problems = Vec::new();
        if !is_valid_name(&self.name) {
            problems.push(format!(
                "name {:?} must be 1 to {MAX_NAME_LENGTH} letters, digits or underscores",
                self.name
            ));
        }
        match semver::Version::parse(&self.version_number) {
            Ok(version) if version.pre.is_empty() && version.build.is_empty() => {}
            _ => problems.push(format!(
                "version_number {:?} must be three numbers, such as 1.2.3",
                self.version_number
            )),
        }
        let description_length = self.description.chars().count();
        if description_length > MAX_DESCRIPTION_LENGTH {
            problems.push(format!(
                "description is {description_length} characters; the limit is {MAX_DESCRIPTION_LENGTH}"
            ));
        }
        for dependency in &self.dependencies {
            if !is_valid_dependency(dependency) {
                problems.push(format!(
                    "dependency {dependency:?} must look like Team-Package-1.2.3"
                ));
            }
        }
        problems
    }
}

/// Whether name is a valid Thunderstore package name, which is also the mod's folder name.
pub fn is_valid_name(name: &str) -> bool {
    !name.is_empty()
        && name.len() <= MAX_NAME_LENGTH
        && name
            .chars()
            .all(|character| character.is_ascii_alphanumeric() || character == '_')
}

fn is_valid_dependency(dependency: &str) -> bool {
    let mut parts = dependency.splitn(3, '-');
    match (parts.next(), parts.next(), parts.next()) {
        (Some(team), Some(package), Some(version)) => {
            is_valid_name(team) && is_valid_name(package) && semver::Version::parse(version).is_ok()
        }
        _ => false,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_new_manifest_is_valid() {
        assert!(Manifest::new("MyMod").problems().is_empty());
    }

    #[test]
    fn names_allow_only_letters_digits_and_underscores() {
        assert!(is_valid_name("My_Mod2"));
        assert!(!is_valid_name("My Mod"));
        assert!(!is_valid_name("My-Mod"));
        assert!(!is_valid_name(""));
    }

    #[test]
    fn problems_name_each_broken_field() {
        let manifest = Manifest {
            name: "bad name".to_string(),
            version_number: "1.0".to_string(),
            website_url: String::new(),
            description: "x".repeat(251),
            dependencies: vec!["NoVersion".to_string(), "Team-Package-1.2.3".to_string()],
        };
        let problems = manifest.problems();
        assert_eq!(problems.len(), 4, "{problems:?}");
        assert!(problems[0].starts_with("name"));
        assert!(problems[1].starts_with("version_number"));
        assert!(problems[2].starts_with("description"));
        assert!(problems[3].contains("NoVersion"));
    }

    #[test]
    fn json_round_trips_in_thunderstore_field_order() {
        let manifest = Manifest::new("MyMod");
        let json = manifest.to_json();
        assert!(json.find("\"name\"") < json.find("\"version_number\""));
        assert_eq!(serde_json::from_str::<Manifest>(&json).unwrap(), manifest);
    }
}
