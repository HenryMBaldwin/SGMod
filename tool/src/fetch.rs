//! Getting a package zip from a file, a link or a GitHub release.

use std::path::PathBuf;

use anyhow::{Context, Result, bail};
use serde::Deserialize;

const MAX_DOWNLOAD_BYTES: u64 = 256 * 1024 * 1024;
const USER_AGENT: &str = "sgmod";

/// Where a package comes from.
#[derive(Debug, PartialEq)]
pub enum Source {
    File(PathBuf),
    Url(String),
    GitHub {
        owner: String,
        repo: String,
        version: Option<String>,
    },
}

impl Source {
    /// Reads a source: an existing file, an http(s) link, or owner/repo with an optional @version.
    pub fn parse(text: &str) -> Result<Self> {
        let path = PathBuf::from(text);
        if path.is_file() {
            return Ok(Self::File(path));
        }
        if text.starts_with("https://") || text.starts_with("http://") {
            return Ok(Self::Url(text.to_string()));
        }
        let (repository, version) = match text.split_once('@') {
            Some((repository, version)) => (repository, Some(version.to_string())),
            None => (text, None),
        };
        let valid = |part: &str| {
            !part.is_empty()
                && part
                    .chars()
                    .all(|character| character.is_ascii_alphanumeric() || "-_.".contains(character))
        };
        match repository.split_once('/') {
            Some((owner, repo)) if valid(owner) && valid(repo) => Ok(Self::GitHub {
                owner: owner.to_string(),
                repo: repo.to_string(),
                version,
            }),
            _ => bail!(
                "{text} is not a file, a link, or a GitHub repository such as owner/repo or owner/repo@1.2.0"
            ),
        }
    }
}

/// A downloaded or read package.
pub struct Fetched {
    pub bytes: Vec<u8>,
    pub from: String,
}

#[derive(Deserialize)]
struct Release {
    tag_name: String,
    assets: Vec<Asset>,
}

#[derive(Debug, Deserialize)]
struct Asset {
    name: String,
    browser_download_url: String,
}

/// Reads or downloads the package; for a GitHub release with several zips, the one whose name starts with
/// asset_prefix, or with the repository's name and a hyphen.
pub fn fetch(source: &Source, asset_prefix: Option<&str>) -> Result<Fetched> {
    match source {
        Source::File(path) => Ok(Fetched {
            bytes: std::fs::read(path)
                .with_context(|| format!("could not read {}", path.display()))?,
            from: path.display().to_string(),
        }),
        Source::Url(url) => Ok(Fetched {
            bytes: download(url)?,
            from: url.clone(),
        }),
        Source::GitHub {
            owner,
            repo,
            version,
        } => {
            let release = github_release(owner, repo, version.as_deref())?;
            let prefix = asset_prefix.map_or_else(|| format!("{repo}-"), str::to_string);
            let asset = pick_asset(&release.assets, &prefix)
                .with_context(|| format!("{owner}/{repo} release {}", release.tag_name))?;
            Ok(Fetched {
                bytes: download(&asset.browser_download_url)?,
                from: format!("{owner}/{repo} {} ({})", release.tag_name, asset.name),
            })
        }
    }
}

fn get(url: &str) -> Result<ureq::http::Response<ureq::Body>> {
    ureq::get(url)
        .header("User-Agent", USER_AGENT)
        .call()
        .with_context(|| format!("could not download {url}"))
}

fn download(url: &str) -> Result<Vec<u8>> {
    get(url)?
        .body_mut()
        .with_config()
        .limit(MAX_DOWNLOAD_BYTES)
        .read_to_vec()
        .with_context(|| format!("could not download {url}"))
}

fn github_release(owner: &str, repo: &str, version: Option<&str>) -> Result<Release> {
    let base = format!("https://api.github.com/repos/{owner}/{repo}/releases");
    let urls: Vec<String> = match version {
        None => vec![format!("{base}/latest")],
        Some(version) => vec![
            format!("{base}/tags/{version}"),
            format!("{base}/tags/v{version}"),
        ],
    };
    for url in &urls {
        if let Ok(mut response) = get(url) {
            let text = response
                .body_mut()
                .read_to_string()
                .with_context(|| format!("could not download {url}"))?;
            return serde_json::from_str(&text)
                .with_context(|| format!("unexpected answer from {url}"));
        }
    }
    match version {
        None => bail!("{owner}/{repo} has no release on GitHub"),
        Some(version) => bail!("{owner}/{repo} has no release {version} on GitHub"),
    }
}

fn pick_asset<'a>(assets: &'a [Asset], prefix: &str) -> Result<&'a Asset> {
    let zips: Vec<&Asset> = assets
        .iter()
        .filter(|asset| asset.name.to_lowercase().ends_with(".zip"))
        .collect();
    if let [only] = zips.as_slice() {
        return Ok(only);
    }
    let prefix = prefix.to_lowercase();
    let matching: Vec<&Asset> = zips
        .iter()
        .copied()
        .filter(|asset| asset.name.to_lowercase().starts_with(&prefix))
        .collect();
    match matching.as_slice() {
        [only] => Ok(only),
        _ if zips.is_empty() => bail!("has no zip file"),
        _ => {
            let names: Vec<&str> = zips.iter().map(|asset| asset.name.as_str()).collect();
            bail!(
                "has several zip files ({}); pass the link to the one you want",
                names.join(", ")
            )
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn asset(name: &str) -> Asset {
        Asset {
            name: name.to_string(),
            browser_download_url: format!("https://example.invalid/{name}"),
        }
    }

    #[test]
    fn parses_each_kind_of_source() {
        let folder = tempfile::tempdir().unwrap();
        let file = folder.path().join("Mod-1.0.0.zip");
        std::fs::write(&file, b"").unwrap();
        assert_eq!(
            Source::parse(file.to_str().unwrap()).unwrap(),
            Source::File(file.clone())
        );
        assert_eq!(
            Source::parse("https://host/Mod.zip").unwrap(),
            Source::Url("https://host/Mod.zip".to_string())
        );
        assert_eq!(
            Source::parse("someone/Some.Mod@1.2.0").unwrap(),
            Source::GitHub {
                owner: "someone".to_string(),
                repo: "Some.Mod".to_string(),
                version: Some("1.2.0".to_string()),
            }
        );
        assert!(Source::parse("missing.zip").is_err());
        assert!(Source::parse("a/b/c").is_err());
    }

    #[test]
    fn picks_the_only_zip_or_the_one_named_after_the_repository() {
        let single = [asset("notes.txt"), asset("Mod-1.0.0.zip")];
        assert_eq!(pick_asset(&single, "x").unwrap().name, "Mod-1.0.0.zip");
        let several = [asset("SGMod-0.1.0.zip"), asset("SGNewSeed-0.1.0.zip")];
        assert_eq!(
            pick_asset(&several, "sgmod-").unwrap().name,
            "SGMod-0.1.0.zip"
        );
        let error = pick_asset(&several, "Other-").unwrap_err().to_string();
        assert!(error.contains("SGNewSeed-0.1.0.zip"), "{error}");
        assert!(pick_asset(&[asset("a.txt")], "a").is_err());
    }
}
