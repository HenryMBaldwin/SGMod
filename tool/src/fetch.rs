//! Getting a package zip from a file, a link or a GitHub release.

use std::path::PathBuf;
use std::sync::RwLock;

use anyhow::{Context, Result, bail};
use serde::Deserialize;
use sha2::Digest;

const MAX_DOWNLOAD_BYTES: u64 = 256 * 1024 * 1024;
const USER_AGENT: &str = "sgmod";
const RELEASES_PER_PAGE: usize = 100;
const MAX_RELEASE_PAGES: usize = 10;
const SEARCH_RESULTS: usize = 50;

static TOKEN: RwLock<Option<String>> = RwLock::new(None);

/// Sends a GitHub token with every request from now on, which raises GitHub's rate limits; None stops sending one.
pub fn set_token(token: Option<String>) {
    *TOKEN
        .write()
        .unwrap_or_else(|poisoned| poisoned.into_inner()) =
        token.filter(|token| !token.trim().is_empty());
}

/// A mod in a GitHub repository's releases: the repository, the mod's name when it has several, and a pinned version.
#[derive(Debug, Clone, PartialEq)]
pub struct GitHubMod {
    pub owner: String,
    pub repo: String,
    pub mod_name: Option<String>,
    pub version: Option<String>,
}

/// Where a package comes from.
#[derive(Debug, Clone, PartialEq)]
pub enum Source {
    File(PathBuf),
    Url(String),
    GitHub(GitHubMod),
}

impl GitHubMod {
    /// The source text that names this mod: owner/repo:ModName, with @version when pinned.
    pub fn to_source(&self) -> String {
        let mut source = format!("{}/{}", self.owner, self.repo);
        if let Some(name) = &self.mod_name {
            source = format!("{source}:{name}");
        }
        if let Some(version) = &self.version {
            source = format!("{source}@{version}");
        }
        source
    }
}

/// The newest release of a mod: its version and where it is.
#[derive(Debug, Clone, PartialEq)]
pub struct Latest {
    pub mod_name: String,
    pub version: semver::Version,
    pub tag: String,
}

/// One published release of a mod.
#[derive(Debug, Clone, PartialEq)]
pub struct ModRelease {
    pub version: semver::Version,
    pub tag: String,
    /// The release's description, as Markdown.
    pub notes: String,
    pub prerelease: bool,
}

/// A GitHub repository found by search.
#[derive(Debug, Clone, PartialEq, Deserialize)]
pub struct Repository {
    pub full_name: String,
    #[serde(default)]
    pub description: Option<String>,
    #[serde(default, rename = "stargazers_count")]
    pub stars: u64,
}

impl Source {
    /// Reads a source: an existing file, an http(s) link, or owner/repo with an optional :ModName and @version.
    pub fn parse(text: &str) -> Result<Self> {
        let path = PathBuf::from(text);
        if path.is_file() {
            return Ok(Self::File(path));
        }
        if text.starts_with("https://") || text.starts_with("http://") {
            return Ok(Self::Url(text.to_string()));
        }
        let (rest, version) = match text.split_once('@') {
            Some((rest, version)) => (rest, Some(version.to_string())),
            None => (text, None),
        };
        let (repository, mod_name) = match rest.split_once(':') {
            Some((repository, mod_name)) => (repository, Some(mod_name.to_string())),
            None => (rest, None),
        };
        let valid = |part: &str| {
            !part.is_empty()
                && part
                    .chars()
                    .all(|character| character.is_ascii_alphanumeric() || "-_.".contains(character))
        };
        match repository.split_once('/') {
            Some((owner, repo))
                if valid(owner) && valid(repo) && mod_name.as_deref().is_none_or(valid) =>
            {
                Ok(Self::GitHub(GitHubMod {
                    owner: owner.to_string(),
                    repo: repo.to_string(),
                    mod_name,
                    version,
                }))
            }
            _ => bail!(
                "{text} is not a file, a link, or a GitHub repository such as owner/repo, owner/repo:ModName or owner/repo@1.2.0"
            ),
        }
    }
}

/// A downloaded or read package.
#[derive(Debug)]
pub struct Fetched {
    pub bytes: Vec<u8>,
    pub from: String,
    /// The GitHub repository it came from, where its dependencies are looked for first.
    pub repository: Option<(String, String)>,
}

#[derive(Debug, Deserialize)]
struct Release {
    tag_name: String,
    #[serde(default)]
    draft: bool,
    #[serde(default)]
    prerelease: bool,
    #[serde(default)]
    body: Option<String>,
    assets: Vec<Asset>,
}

#[derive(Debug, Deserialize)]
struct Asset {
    name: String,
    browser_download_url: String,
    /// GitHub's digest of the file, such as sha256:<hex>; missing on assets uploaded before GitHub added them.
    #[serde(default)]
    digest: Option<String>,
}

/// Reads or downloads the package. A GitHub mod is the newest release file named <ModName>-<version>.zip.
pub fn fetch(source: &Source) -> Result<Fetched> {
    match source {
        Source::File(path) => Ok(Fetched {
            bytes: std::fs::read(path)
                .with_context(|| format!("could not read {}", path.display()))?,
            from: path.display().to_string(),
            repository: None,
        }),
        Source::Url(url) => Ok(Fetched {
            bytes: download(url)?,
            from: url.clone(),
            repository: None,
        }),
        Source::GitHub(github) => {
            let releases = github_releases(&github.owner, &github.repo)?;
            let (release, asset) = choose(&releases, github)
                .map_err(|error| anyhow::anyhow!("{}/{} {error}", github.owner, github.repo))?;
            Ok(Fetched {
                bytes: download_asset(asset)?,
                from: format!(
                    "{}/{} {} ({})",
                    github.owner, github.repo, release.tag_name, asset.name
                ),
                repository: Some((github.owner.clone(), github.repo.clone())),
            })
        }
    }
}

/// The newest release of the mod, without downloading it.
pub fn latest(github: &GitHubMod) -> Result<Latest> {
    let releases = github_releases(&github.owner, &github.repo)?;
    let (release, asset) = choose(&releases, github)
        .map_err(|error| anyhow::anyhow!("{}/{} {error}", github.owner, github.repo))?;
    let (mod_name, version) = mod_asset(&asset.name).expect("choose only returns mod files");
    Ok(Latest {
        mod_name: mod_name.to_string(),
        version,
        tag: release.tag_name.clone(),
    })
}

/// Every published release of the named mod, pre-releases included, newest version first.
pub fn versions(github: &GitHubMod) -> Result<Vec<ModRelease>> {
    let Some(mod_name) = &github.mod_name else {
        bail!(
            "name the mod, such as {}/{}:ModName",
            github.owner,
            github.repo
        );
    };
    Ok(mod_releases(
        &github_releases(&github.owner, &github.repo)?,
        mod_name,
    ))
}

fn mod_releases(releases: &[Release], mod_name: &str) -> Vec<ModRelease> {
    let mut found: Vec<ModRelease> = Vec::new();
    for release in releases.iter().filter(|release| !release.draft) {
        for asset in &release.assets {
            let Some((name, version)) = mod_asset(&asset.name) else {
                continue;
            };
            if name.eq_ignore_ascii_case(mod_name)
                && !found.iter().any(|known| known.version == version)
            {
                found.push(ModRelease {
                    version,
                    tag: release.tag_name.clone(),
                    notes: release.body.clone().unwrap_or_default(),
                    prerelease: release.prerelease,
                });
            }
        }
    }
    found.sort_by(|a, b| b.version.cmp(&a.version));
    found
}

/// Every mod in the repository's regular releases, with its newest version, by name.
pub fn list_mods(owner: &str, repo: &str) -> Result<Vec<Latest>> {
    Ok(newest_per_mod(&github_releases(owner, repo)?))
}

fn newest_per_mod(releases: &[Release]) -> Vec<Latest> {
    let mut newest: Vec<Latest> = Vec::new();
    for release in releases
        .iter()
        .filter(|release| !release.draft && !release.prerelease)
    {
        for asset in &release.assets {
            let Some((name, version)) = mod_asset(&asset.name) else {
                continue;
            };
            match newest
                .iter_mut()
                .find(|known| known.mod_name.eq_ignore_ascii_case(name))
            {
                Some(known) if known.version >= version => {}
                Some(known) => {
                    known.version = version;
                    known.tag = release.tag_name.clone();
                }
                None => newest.push(Latest {
                    mod_name: name.to_string(),
                    version,
                    tag: release.tag_name.clone(),
                }),
            }
        }
    }
    newest.sort_by(|a, b| a.mod_name.cmp(&b.mod_name));
    newest
}

/// GitHub repositories with the topic, most starred first.
pub fn search_topic(topic: &str) -> Result<Vec<Repository>> {
    #[derive(Deserialize)]
    struct Results {
        items: Vec<Repository>,
    }
    let url = format!(
        "https://api.github.com/search/repositories?q=topic:{topic}&sort=stars&per_page={SEARCH_RESULTS}"
    );
    let results: Results = serde_json::from_str(&read_text(&url)?)
        .with_context(|| format!("unexpected answer from {url}"))?;
    Ok(results.items)
}

/// Downloads the zip whose name starts with prefix from the release tagged tag.
pub fn fetch_tagged(owner: &str, repo: &str, tag: &str, prefix: &str) -> Result<Fetched> {
    let url = format!("https://api.github.com/repos/{owner}/{repo}/releases/tags/{tag}");
    let release: Release = serde_json::from_str(&read_text(&url)?)
        .with_context(|| format!("unexpected answer from {url}"))?;
    let Some(asset) = release.assets.iter().find(|asset| {
        asset.name.starts_with(prefix) && asset.name.to_lowercase().ends_with(".zip")
    }) else {
        bail!("{owner}/{repo} release {tag} has no {prefix}*.zip");
    };
    Ok(Fetched {
        bytes: download_asset(asset)?,
        from: format!("{owner}/{repo} {tag} ({})", asset.name),
        repository: Some((owner.to_string(), repo.to_string())),
    })
}

/// The mod name and version in a release file named <ModName>-<version>.zip.
fn mod_asset(name: &str) -> Option<(&str, semver::Version)> {
    let stem = name.strip_suffix(".zip")?;
    let (mod_name, version) = stem.split_once('-')?;
    let valid_name = !mod_name.is_empty()
        && mod_name
            .chars()
            .all(|character| character.is_ascii_alphanumeric() || character == '_');
    let version = semver::Version::parse(version).ok()?;
    valid_name.then_some((mod_name, version))
}

/// The release and file for a mod: the pinned version from any release, or the newest regular release that has it.
fn choose<'a>(releases: &'a [Release], wanted: &GitHubMod) -> Result<(&'a Release, &'a Asset)> {
    let published = releases.iter().filter(|release| !release.draft);
    let mod_name = match &wanted.mod_name {
        Some(name) => name.clone(),
        None => {
            let mut names: Vec<&str> = published
                .clone()
                .filter(|release| !release.prerelease || wanted.version.is_some())
                .flat_map(|release| release.assets.iter())
                .filter_map(|asset| mod_asset(&asset.name).map(|(name, _)| name))
                .collect();
            names.sort_unstable();
            names.dedup();
            match names.as_slice() {
                [only] => only.to_string(),
                [] => bail!("has no release with a mod zip named <ModName>-<version>.zip"),
                _ => bail!(
                    "has several mods ({}); name one, such as {}/{}:{}",
                    names.join(", "),
                    wanted.owner,
                    wanted.repo,
                    names[0]
                ),
            }
        }
    };
    for release in published {
        if release.prerelease && wanted.version.is_none() {
            continue;
        }
        for asset in &release.assets {
            let Some((name, version)) = mod_asset(&asset.name) else {
                continue;
            };
            let version_matches = wanted
                .version
                .as_deref()
                .is_none_or(|pinned| version.to_string() == pinned.trim_start_matches('v'));
            if name.eq_ignore_ascii_case(&mod_name) && version_matches {
                return Ok((release, asset));
            }
        }
    }
    match &wanted.version {
        Some(version) => bail!("has no release with {mod_name} {version}"),
        None => bail!("has no release with {mod_name}"),
    }
}

fn get(url: &str) -> Result<ureq::http::Response<ureq::Body>> {
    get_with(url, None)
}

fn get_with(url: &str, etag: Option<&str>) -> Result<ureq::http::Response<ureq::Body>> {
    let mut request = ureq::get(url).header("User-Agent", USER_AGENT);
    if let Some(etag) = etag {
        request = request.header("If-None-Match", etag);
    }
    let token = TOKEN
        .read()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
        .clone();
    if let Some(token) = token.filter(|_| url.starts_with("https://api.github.com/")) {
        request = request.header("Authorization", format!("Bearer {token}"));
    }
    request
        .call()
        .with_context(|| format!("could not download {url}"))
}

/// Reads a URL as text, answering GitHub API requests from a cache GitHub confirms is current.
fn read_text(url: &str) -> Result<String> {
    let cache = url
        .starts_with("https://api.github.com/")
        .then(cache_directory)
        .flatten();
    let cached = cache
        .as_ref()
        .and_then(|directory| cache_read(directory, url));
    let mut response = get_with(url, cached.as_ref().map(|entry| entry.etag.as_str()))?;
    if response.status() == ureq::http::StatusCode::NOT_MODIFIED
        && let Some(entry) = cached
    {
        return Ok(entry.body);
    }
    let etag = response
        .headers()
        .get("etag")
        .and_then(|value| value.to_str().ok())
        .map(str::to_string);
    let body = response
        .body_mut()
        .read_to_string()
        .with_context(|| format!("could not download {url}"))?;
    if let (Some(directory), Some(etag)) = (cache, etag) {
        cache_write(
            &directory,
            url,
            &CacheEntry {
                etag,
                body: body.clone(),
            },
        );
    }
    Ok(body)
}

#[derive(serde::Serialize, Deserialize)]
struct CacheEntry {
    etag: String,
    body: String,
}

/// SGMOD_CACHE_DIR, or sgmod's folder in %LOCALAPPDATA% on Windows and $XDG_CACHE_HOME or ~/.cache elsewhere.
fn cache_directory() -> Option<PathBuf> {
    if let Some(directory) = std::env::var_os("SGMOD_CACHE_DIR") {
        return Some(PathBuf::from(directory));
    }
    let base = if cfg!(windows) {
        std::env::var_os("LOCALAPPDATA").map(PathBuf::from)
    } else {
        std::env::var_os("XDG_CACHE_HOME")
            .map(PathBuf::from)
            .or_else(|| std::env::var_os("HOME").map(|home| PathBuf::from(home).join(".cache")))
    };
    base.map(|base| base.join("sgmod").join("github"))
}

fn cache_path(directory: &std::path::Path, url: &str) -> PathBuf {
    let name: String = sha2::Sha256::digest(url.as_bytes())
        .iter()
        .map(|byte| format!("{byte:02x}"))
        .collect();
    directory.join(format!("{name}.json"))
}

fn cache_read(directory: &std::path::Path, url: &str) -> Option<CacheEntry> {
    serde_json::from_str(&std::fs::read_to_string(cache_path(directory, url)).ok()?).ok()
}

/// Stores an answer; a cache that can't be written is skipped.
fn cache_write(directory: &std::path::Path, url: &str, entry: &CacheEntry) {
    if std::fs::create_dir_all(directory).is_ok()
        && let Ok(text) = serde_json::to_string(entry)
    {
        let _ = std::fs::write(cache_path(directory, url), text);
    }
}

/// Downloads a release file and checks it against the digest GitHub publishes for it.
fn download_asset(asset: &Asset) -> Result<Vec<u8>> {
    let bytes = download(&asset.browser_download_url)?;
    if let Some(digest) = &asset.digest {
        check_digest(&bytes, digest)
            .with_context(|| format!("{} failed its integrity check", asset.name))?;
    }
    Ok(bytes)
}

fn check_digest(bytes: &[u8], digest: &str) -> Result<()> {
    let Some(expected) = digest.strip_prefix("sha256:") else {
        return Ok(());
    };
    let actual: String = sha2::Sha256::digest(bytes)
        .iter()
        .map(|byte| format!("{byte:02x}"))
        .collect();
    if !actual.eq_ignore_ascii_case(expected) {
        bail!("its SHA-256 is {actual}, but GitHub lists {expected}");
    }
    Ok(())
}

fn download(url: &str) -> Result<Vec<u8>> {
    get(url)?
        .body_mut()
        .with_config()
        .limit(MAX_DOWNLOAD_BYTES)
        .read_to_vec()
        .with_context(|| format!("could not download {url}"))
}

/// The repository's releases, newest first.
fn github_releases(owner: &str, repo: &str) -> Result<Vec<Release>> {
    let mut releases = Vec::new();
    for page in 1..=MAX_RELEASE_PAGES {
        let url = format!(
            "https://api.github.com/repos/{owner}/{repo}/releases?per_page={RELEASES_PER_PAGE}&page={page}"
        );
        let batch: Vec<Release> = serde_json::from_str(&read_text(&url)?)
            .with_context(|| format!("unexpected answer from {url}"))?;
        let last = batch.len() < RELEASES_PER_PAGE;
        releases.extend(batch);
        if last {
            break;
        }
    }
    Ok(releases)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn release(tag: &str, assets: &[&str]) -> Release {
        Release {
            tag_name: tag.to_string(),
            draft: false,
            prerelease: false,
            body: Some(format!("notes for {tag}")),
            assets: assets
                .iter()
                .map(|name| Asset {
                    name: name.to_string(),
                    browser_download_url: format!("https://example.invalid/{name}"),
                    digest: None,
                })
                .collect(),
        }
    }

    fn wanted(mod_name: Option<&str>, version: Option<&str>) -> GitHubMod {
        GitHubMod {
            owner: "you".to_string(),
            repo: "mods".to_string(),
            mod_name: mod_name.map(str::to_string),
            version: version.map(str::to_string),
        }
    }

    fn chosen(releases: &[Release], mod_name: Option<&str>, version: Option<&str>) -> String {
        let (release, asset) = choose(releases, &wanted(mod_name, version)).unwrap();
        format!("{} {}", release.tag_name, asset.name)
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
        let Source::GitHub(github) = Source::parse("you/sg-mods:QuickSeeds@1.2.0").unwrap() else {
            panic!("not a GitHub source");
        };
        assert_eq!(github, {
            let mut expected = wanted(Some("QuickSeeds"), Some("1.2.0"));
            expected.repo = "sg-mods".to_string();
            expected
        });
        assert!(matches!(
            Source::parse("you/mods").unwrap(),
            Source::GitHub(GitHubMod {
                mod_name: None,
                version: None,
                ..
            })
        ));
        assert!(Source::parse("missing.zip").is_err());
        assert!(Source::parse("a/b/c").is_err());
        assert!(Source::parse("a/b:").is_err());
    }

    #[test]
    fn reads_mod_names_and_versions_from_file_names() {
        assert_eq!(
            mod_asset("QuickSeeds-1.2.0.zip"),
            Some(("QuickSeeds", semver::Version::new(1, 2, 0)))
        );
        assert_eq!(mod_asset("UE4SS_v4.0.0-49-gb35c8f21.zip"), None);
        assert_eq!(mod_asset("Quick-Seeds-1.2.0.zip"), None);
        assert_eq!(mod_asset("notes.txt"), None);
    }

    #[test]
    fn finds_a_mod_in_the_newest_release_that_has_it() {
        let releases = [
            release("Other-v2.0.0", &["Other-2.0.0.zip"]),
            release("QuickSeeds-v1.1.0", &["QuickSeeds-1.1.0.zip"]),
            release("bundle-1", &["QuickSeeds-1.0.0.zip", "Other-1.0.0.zip"]),
        ];
        assert_eq!(
            chosen(&releases, Some("QuickSeeds"), None),
            "QuickSeeds-v1.1.0 QuickSeeds-1.1.0.zip"
        );
        assert_eq!(
            chosen(&releases, Some("quickseeds"), Some("1.0.0")),
            "bundle-1 QuickSeeds-1.0.0.zip"
        );
        assert_eq!(
            chosen(&releases, Some("Other"), None),
            "Other-v2.0.0 Other-2.0.0.zip"
        );
        let error = choose(&releases, &wanted(Some("Gone"), None))
            .unwrap_err()
            .to_string();
        assert!(error.contains("no release with Gone"), "{error}");
    }

    #[test]
    fn a_repository_with_one_mod_needs_no_name_and_one_with_several_lists_them() {
        let single = [release("v1.0.0", &["Solo-1.0.0.zip", "notes.txt"])];
        assert_eq!(chosen(&single, None, None), "v1.0.0 Solo-1.0.0.zip");
        let several = [release(
            "v1",
            &["SGMod-0.1.0.zip", "SGNewSeed-0.1.0.zip", "sgmod.exe"],
        )];
        let error = choose(&several, &wanted(None, None))
            .unwrap_err()
            .to_string();
        assert!(
            error.contains("SGMod, SGNewSeed") && error.contains("you/mods:SGMod"),
            "{error}"
        );
        assert_eq!(chosen(&several, Some("SGMod"), None), "v1 SGMod-0.1.0.zip");
    }

    #[test]
    fn lists_each_mods_newest_regular_version() {
        let mut beta = release("beta", &["Solo-9.0.0.zip"]);
        beta.prerelease = true;
        let releases = [
            beta,
            release("Solo-v1.1.0", &["Solo-1.1.0.zip"]),
            release(
                "bundle",
                &["Solo-1.0.0.zip", "Other-0.2.0.zip", "sgmod.exe"],
            ),
        ];
        let listed: Vec<String> = newest_per_mod(&releases)
            .into_iter()
            .map(|latest| format!("{} {} {}", latest.mod_name, latest.version, latest.tag))
            .collect();
        assert_eq!(listed, ["Other 0.2.0 bundle", "Solo 1.1.0 Solo-v1.1.0"]);
    }

    #[test]
    fn caches_an_answer_by_url() {
        let folder = tempfile::tempdir().unwrap();
        let url = "https://api.github.com/repos/you/mods/releases";
        assert!(cache_read(folder.path(), url).is_none());
        let entry = CacheEntry {
            etag: "W/\"abc\"".to_string(),
            body: "[]".to_string(),
        };
        cache_write(&folder.path().join("github"), url, &entry);
        let read = cache_read(&folder.path().join("github"), url).unwrap();
        assert_eq!(
            (read.etag.as_str(), read.body.as_str()),
            ("W/\"abc\"", "[]")
        );
        assert!(cache_read(&folder.path().join("github"), &format!("{url}?page=2")).is_none());
    }

    #[test]
    fn checks_a_download_against_its_sha256_digest() {
        let empty = "sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855";
        assert!(check_digest(b"", empty).is_ok());
        assert!(check_digest(b"", &empty.to_uppercase().replace("SHA256", "sha256")).is_ok());
        let error = check_digest(b"changed", empty).unwrap_err().to_string();
        assert!(error.contains("GitHub lists e3b0"), "{error}");
        assert!(check_digest(b"anything", "md5:0000").is_ok());
    }

    #[test]
    fn names_a_mod_as_source_text() {
        assert_eq!(wanted(Some("Solo"), None).to_source(), "you/mods:Solo");
        assert_eq!(wanted(None, None).to_source(), "you/mods");
        assert_eq!(
            wanted(Some("Solo"), Some("1.2.0")).to_source(),
            "you/mods:Solo@1.2.0"
        );
    }

    #[test]
    fn lists_every_version_of_a_mod_newest_first_with_its_notes() {
        let mut beta = release("beta", &["Solo-2.0.0-beta.1.zip"]);
        beta.prerelease = true;
        let mut draft = release("draft", &["Solo-3.0.0.zip"]);
        draft.draft = true;
        let releases = [
            draft,
            beta,
            release("Solo-v1.1.0", &["Solo-1.1.0.zip", "Other-0.2.0.zip"]),
            release("v1.0.0", &["Solo-1.0.0.zip"]),
        ];
        let listed: Vec<String> = mod_releases(&releases, "solo")
            .into_iter()
            .map(|found| {
                format!(
                    "{} {} {} {}",
                    found.version, found.tag, found.prerelease, found.notes
                )
            })
            .collect();
        assert_eq!(
            listed,
            [
                "2.0.0-beta.1 beta true notes for beta",
                "1.1.0 Solo-v1.1.0 false notes for Solo-v1.1.0",
                "1.0.0 v1.0.0 false notes for v1.0.0",
            ]
        );
    }

    #[test]
    fn skips_drafts_and_pre_releases_unless_a_version_is_pinned() {
        let mut beta = release("v2.0.0-beta", &["Solo-2.0.0.zip"]);
        beta.prerelease = true;
        let mut draft = release("draft", &["Solo-3.0.0.zip"]);
        draft.draft = true;
        let releases = [draft, beta, release("v1.0.0", &["Solo-1.0.0.zip"])];
        assert_eq!(
            chosen(&releases, Some("Solo"), None),
            "v1.0.0 Solo-1.0.0.zip"
        );
        assert_eq!(
            chosen(&releases, Some("Solo"), Some("2.0.0")),
            "v2.0.0-beta Solo-2.0.0.zip"
        );
        assert!(choose(&releases, &wanted(Some("Solo"), Some("3.0.0"))).is_err());
    }
}
