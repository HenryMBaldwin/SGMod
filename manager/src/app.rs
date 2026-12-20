//! The manager's window: the installed mods in load order, GitHub search, and settings.

use std::collections::BTreeMap;
use std::path::PathBuf;
use std::sync::mpsc::{Receiver, channel};

use egui_commonmark::{CommonMarkCache, CommonMarkViewer};

use eframe::egui::{self, Color32, RichText};
use sgmod::actions;
use sgmod::fetch::{Latest, ModRelease, Repository};

use crate::model::{Done, Job, Model, TOPIC};
use crate::settings::Settings;

const LOG_LINES: usize = 200;
const NAME_WIDTH: f32 = 180.0;
const VERSION_WIDTH: f32 = 60.0;
const DETAILS_TEXT_HEIGHT: f32 = 180.0;
const WARNING: Color32 = Color32::from_rgb(230, 170, 60);
const ERROR: Color32 = Color32::from_rgb(230, 90, 80);

#[derive(Debug, Clone, Copy, PartialEq)]
enum Tab {
    Installed,
    Browse,
    Settings,
}

struct Running {
    label: String,
    result: Receiver<anyhow::Result<Done>>,
}

pub struct App {
    model: Model,
    settings: Settings,
    tab: Tab,
    running: Option<Running>,
    log: Vec<String>,
    source: String,
    confirm_ue4ss: bool,
    confirm_remove: Option<String>,
    search: Option<Vec<Repository>>,
    repo_mods: BTreeMap<String, Vec<Latest>>,
    /// The installed mod whose details are shown.
    selected: Option<String>,
    /// Each mod's releases, once read, and which of them is picked.
    versions: BTreeMap<String, (Vec<ModRelease>, usize)>,
    pin_picked: bool,
    markdown: CommonMarkCache,
    game_dir: String,
    token: String,
}

impl App {
    pub fn new(settings: Settings) -> Self {
        sgmod::fetch::set_token(settings.github_token.clone());
        let model = Model::load(settings.game_dir.as_deref());
        let game_dir = match &model.game {
            Ok(game) => game.root().display().to_string(),
            Err(_) => settings
                .game_dir
                .as_ref()
                .map(|path| path.display().to_string())
                .unwrap_or_default(),
        };
        let mut log = vec![model.describe()];
        log.extend(model.removed.iter().cloned());
        Self {
            token: settings.github_token.clone().unwrap_or_default(),
            log,
            model,
            settings,
            tab: Tab::Installed,
            running: None,
            source: String::new(),
            confirm_ue4ss: false,
            confirm_remove: None,
            search: None,
            repo_mods: BTreeMap::new(),
            selected: None,
            versions: BTreeMap::new(),
            pin_picked: true,
            markdown: CommonMarkCache::default(),
            game_dir,
        }
    }

    fn note(&mut self, line: impl Into<String>) {
        self.log.push(line.into());
        let excess = self.log.len().saturating_sub(LOG_LINES);
        self.log.drain(..excess);
    }

    fn start(&mut self, ctx: &egui::Context, job: Job) {
        let game = match self.model.game() {
            Ok(game) => game.clone(),
            Err(error) => return self.note(format!("error: {error:#}")),
        };
        let (sender, result) = channel();
        let label = job.label();
        let repaint = ctx.clone();
        std::thread::spawn(move || {
            let _ = sender.send(crate::model::run(job, &game));
            repaint.request_repaint();
        });
        self.running = Some(Running { label, result });
    }

    fn poll(&mut self) {
        let Some(running) = &self.running else {
            return;
        };
        let Ok(result) = running.result.try_recv() else {
            return;
        };
        let label = running.label.clone();
        self.running = None;
        match result {
            Ok(Done::Changed(lines)) => {
                for line in lines {
                    self.note(line);
                }
                self.model.refresh();
            }
            Ok(Done::Updates {
                updates,
                library,
                failed,
            }) => {
                self.note(match (updates.len(), failed.is_empty()) {
                    (0, true) => "every mod installed from GitHub is up to date".to_string(),
                    (0, false) => "no updates found for the mods that could be checked".to_string(),
                    (count, _) => format!("{count} updates available"),
                });
                for (name, error) in failed {
                    self.note(format!("warning: could not check {name}: {error}"));
                }
                if let Some(version) = &library {
                    self.note(format!("SGMod {version} is available"));
                }
                self.model.updates = updates;
                self.model.library_update = library;
            }
            Ok(Done::Search(repositories)) => {
                self.note(format!(
                    "found {} repositories with the topic {TOPIC}",
                    repositories.len()
                ));
                self.search = Some(repositories);
            }
            Ok(Done::Mods { repo, mods }) => {
                if mods.is_empty() {
                    self.note(format!("warning: {repo} has no release with a mod zip"));
                }
                self.repo_mods.insert(repo, mods);
            }
            Ok(Done::Versions { name, releases }) => {
                if releases.is_empty() {
                    self.note(format!("warning: no releases of {name} found"));
                }
                self.versions.insert(name, (releases, 0));
            }
            Err(error) => self.note(format!("error: {label}: {error:#}")),
        }
    }

    fn busy(&self) -> bool {
        self.running.is_some()
    }

    fn status_bar(&mut self, ui: &mut egui::Ui) {
        egui::Panel::top("status").show(ui, |ui| {
            ui.add_space(4.0);
            match &self.model.game {
                Err(error) => {
                    ui.colored_label(ERROR, format!("Game not found: {error}"));
                    ui.label("Set the game folder in Settings.");
                }
                Ok(game) => {
                    ui.label(
                        RichText::new(format!("Serpent's Gaze at {}", game.root().display()))
                            .weak(),
                    );
                    ui.horizontal(|ui| {
                        if self.model.ue4ss {
                            ui.label("UE4SS installed");
                        } else {
                            ui.colored_label(WARNING, "UE4SS is not installed");
                            if ui
                                .add_enabled(!self.busy(), egui::Button::new("Install UE4SS…"))
                                .clicked()
                            {
                                self.confirm_ue4ss = true;
                            }
                        }
                        ui.separator();
                        match &self.model.library {
                            Some(version) => {
                                ui.label(format!("SGMod {version}"));
                                if let Some(newer) = self.model.library_update.clone() {
                                    let button = egui::Button::new(format!("Upgrade to {newer}"));
                                    if ui.add_enabled(!self.busy(), button).clicked() {
                                        self.start(ui.ctx(), Job::SetupLibrary);
                                    }
                                }
                            }
                            None => {
                                ui.colored_label(WARNING, "SGMod is not installed");
                                let enabled = !self.busy() && self.model.ue4ss;
                                if ui
                                    .add_enabled(enabled, egui::Button::new("Install SGMod"))
                                    .clicked()
                                {
                                    self.start(ui.ctx(), Job::SetupLibrary);
                                }
                            }
                        }
                    });
                }
            }
            ui.add_space(2.0);
            ui.horizontal(|ui| {
                ui.selectable_value(&mut self.tab, Tab::Installed, "Installed");
                ui.selectable_value(&mut self.tab, Tab::Browse, "Browse");
                ui.selectable_value(&mut self.tab, Tab::Settings, "Settings");
            });
            ui.add_space(2.0);
        });
    }

    fn log_panel(&mut self, ui: &mut egui::Ui) {
        egui::Panel::bottom("log")
            .resizable(true)
            .default_size(150.0)
            .min_size(60.0)
            .show(ui, |ui| {
                ui.horizontal(|ui| {
                    match &self.running {
                        Some(running) => {
                            ui.spinner();
                            ui.label(format!("{}…", running.label));
                        }
                        None => {
                            ui.label(RichText::new("Log").strong());
                        }
                    }
                    if ui.small_button("Clear").clicked() {
                        self.log.clear();
                    }
                });
                egui::ScrollArea::vertical()
                    .stick_to_bottom(true)
                    .auto_shrink([false, false])
                    .show(ui, |ui| {
                        for line in &self.log {
                            let text = RichText::new(line).monospace();
                            if line.starts_with("error:") {
                                ui.colored_label(ERROR, text);
                            } else if line.starts_with("warning:") {
                                ui.colored_label(WARNING, text);
                            } else {
                                ui.label(text);
                            }
                        }
                    });
            });
    }

    fn installed_tab(&mut self, ui: &mut egui::Ui) {
        if self.model.game.is_err() {
            return;
        }
        if !self.model.ue4ss {
            ui.label("Install UE4SS to manage mods.");
            return;
        }
        ui.horizontal(|ui| {
            let field = egui::TextEdit::singleline(&mut self.source)
                .hint_text("owner/repo, owner/repo:ModName, a link or a zip file")
                .desired_width(360.0);
            let response = ui.add(field);
            let submitted =
                response.lost_focus() && ui.input(|input| input.key_pressed(egui::Key::Enter));
            let can_install = !self.busy() && !self.source.trim().is_empty();
            if (ui
                .add_enabled(can_install, egui::Button::new("Install"))
                .clicked()
                || submitted)
                && can_install
            {
                let source = self.source.trim().to_string();
                self.source.clear();
                self.start(ui.ctx(), Job::Install(source));
            }
        });
        ui.horizontal(|ui| {
            if ui
                .add_enabled(!self.busy(), egui::Button::new("Install from file…"))
                .clicked()
                && let Some(zip) = rfd::FileDialog::new()
                    .add_filter("Mod zip", &["zip"])
                    .pick_file()
            {
                self.start(ui.ctx(), Job::Install(zip.display().to_string()));
            }
            if ui
                .add_enabled(
                    !self.busy(),
                    egui::Button::new("Install from project folder…"),
                )
                .on_hover_text(
                    "Packages a mod project, the folder with its manifest.json, and installs it",
                )
                .clicked()
                && let Some(folder) = rfd::FileDialog::new().pick_folder()
            {
                self.start(ui.ctx(), Job::InstallProject(folder));
            }
        });
        ui.horizontal(|ui| {
            if ui
                .add_enabled(!self.busy(), egui::Button::new("Check for updates"))
                .clicked()
            {
                self.start(ui.ctx(), Job::CheckUpdates);
            }
            let updates = self.model.updates.clone();
            if !updates.is_empty() {
                let button = egui::Button::new(format!("Update all ({})", updates.len()));
                if ui.add_enabled(!self.busy(), button).clicked() {
                    self.start(ui.ctx(), Job::ApplyUpdates(updates));
                }
            }
        });
        ui.separator();
        if self.model.mods.is_empty() {
            ui.label("No mods installed yet.");
            return;
        }
        ui.label(
            RichText::new(
                "Drag mods to change the load order. Mods load top to bottom. Drop a mod zip or project folder here to install it.",
            )
            .weak(),
        );
        let mut moved: Option<(usize, usize)> = None;
        let mut toggled: Option<(usize, bool)> = None;
        let mut update: Option<actions::Update> = None;
        let mut selected: Option<Option<String>> = None;
        let count = self.model.mods.len();
        egui::ScrollArea::vertical()
            .id_salt("installed mods")
            .auto_shrink([false, true])
            .max_height(ui.available_height() * 0.5)
            .show(ui, |ui| {
                for (index, info) in self.model.mods.iter().enumerate() {
                    let row = ui.horizontal(|ui| {
                        ui.dnd_drag_source(egui::Id::new(("mod", &info.name)), index, |ui| {
                            ui.label(RichText::new("☰").size(16.0))
                                .on_hover_text("Drag to reorder");
                        });
                        if ui
                            .add_enabled(index > 0, egui::Button::new("⏶").small())
                            .clicked()
                        {
                            moved = Some((index, index - 1));
                        }
                        if ui
                            .add_enabled(index + 1 < count, egui::Button::new("⏷").small())
                            .clicked()
                        {
                            moved = Some((index, index + 1));
                        }
                        let mut enabled = info.enabled;
                        if ui
                            .checkbox(&mut enabled, "")
                            .on_hover_text("On or off")
                            .changed()
                        {
                            toggled = Some((index, enabled));
                        }
                        let name = RichText::new(&info.name).strong();
                        let name = if info.enabled { name } else { name.weak() };
                        let is_selected = self.selected.as_deref() == Some(info.name.as_str());
                        if ui
                            .add_sized(
                                [NAME_WIDTH, ui.spacing().interact_size.y],
                                egui::Button::selectable(is_selected, name),
                            )
                            .on_hover_text("Show its README and versions")
                            .clicked()
                        {
                            selected = Some((!is_selected).then(|| info.name.clone()));
                        }
                        let version = match info.pinned() {
                            Some(_) => format!("{} 📌", info.version),
                            None => info.version.clone(),
                        };
                        column(ui, VERSION_WIDTH, RichText::new(version));
                        if let Some(available) = self.model.update_for(&info.name) {
                            let button =
                                egui::Button::new(format!("Update to {}", available.latest));
                            if ui.add_enabled(self.running.is_none(), button).clicked() {
                                update = Some(available.clone());
                            }
                        }
                        if let Some(source) = &info.source {
                            ui.label(RichText::new(source).weak().small());
                        }
                        ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                            if ui
                                .add_enabled(self.running.is_none(), egui::Button::new("Remove"))
                                .clicked()
                            {
                                self.confirm_remove = Some(info.name.clone());
                            }
                        });
                    });
                    let response = row.response;
                    if response.dnd_hover_payload::<usize>().is_some() {
                        let stroke = ui.visuals().selection.stroke;
                        ui.painter()
                            .hline(response.rect.x_range(), response.rect.top(), stroke);
                    }
                    if let Some(dragged) = response.dnd_release_payload::<usize>() {
                        moved = Some((*dragged, index));
                    }
                }
            });
        if let Some((from, to)) = moved
            && let Err(error) = self.model.move_mod(from, to)
        {
            self.note(format!("warning: {error:#}"));
        }
        if let Some((index, enabled)) = toggled
            && let Err(error) = self.model.set_enabled(index, enabled)
        {
            self.note(format!("error: {error:#}"));
        }
        if let Some(update) = update {
            self.start(ui.ctx(), Job::ApplyUpdates(vec![update]));
        }
        if let Some(selected) = selected {
            self.selected = selected;
        }
        self.details(ui);
    }

    /// The selected mod's README, its releases with their notes, and pinning.
    fn details(&mut self, ui: &mut egui::Ui) {
        let Some(name) = self.selected.clone() else {
            return;
        };
        let Some(info) = self
            .model
            .mods
            .iter()
            .find(|info| info.name == name)
            .cloned()
        else {
            self.selected = None;
            return;
        };
        ui.separator();
        ui.horizontal(|ui| {
            ui.heading(&info.name);
            ui.label(&info.version);
            if let Some(source) = &info.source {
                ui.label(RichText::new(source).weak());
            }
        });
        let source = info.source.clone();
        if let Some(source) = &source {
            ui.horizontal(|ui| {
                match info.pinned() {
                    Some(version) => {
                        ui.label(format!("Pinned to {version}, so updates leave it alone."));
                        if ui
                            .add_enabled(!self.busy(), egui::Button::new("Unpin"))
                            .clicked()
                            && let Err(error) = self.model.set_pin(&name, None)
                        {
                            self.note(format!("error: {error:#}"));
                        }
                    }
                    None => {
                        if ui
                            .add_enabled(
                                !self.busy(),
                                egui::Button::new(format!("Pin to {}", info.version)),
                            )
                            .on_hover_text("Updates leave a pinned mod alone")
                            .clicked()
                            && let Err(error) = self.model.set_pin(&name, Some(&info.version))
                        {
                            self.note(format!("error: {error:#}"));
                        }
                    }
                }
                if ui
                    .add_enabled(!self.busy(), egui::Button::new("Show versions"))
                    .clicked()
                {
                    let job = Job::Versions {
                        name: name.clone(),
                        source: source.clone(),
                    };
                    self.start(ui.ctx(), job);
                }
            });
        }
        ui.columns(2, |columns| {
            columns[0].label(RichText::new("README").strong());
            egui::ScrollArea::vertical()
                .id_salt("readme")
                .max_height(DETAILS_TEXT_HEIGHT)
                .show(&mut columns[0], |ui| {
                    let text = self
                        .model
                        .game()
                        .ok()
                        .and_then(|game| sgmod::install::readme(game, &name))
                        .unwrap_or_else(|| "This mod has no README.".to_string());
                    CommonMarkViewer::new().show(ui, &mut self.markdown, &text);
                });
            let busy = self.running.is_some();
            let Some((releases, picked)) = self.versions.get_mut(&name) else {
                return;
            };
            let ui = &mut columns[1];
            if releases.is_empty() {
                ui.label("No releases found.");
                return;
            }
            let label = |release: &ModRelease| {
                let kind = if release.prerelease {
                    " (pre-release)"
                } else {
                    ""
                };
                format!("{}{kind}", release.version)
            };
            *picked = (*picked).min(releases.len() - 1);
            egui::ComboBox::from_label("Version")
                .selected_text(label(&releases[*picked]))
                .show_ui(ui, |ui| {
                    for (index, release) in releases.iter().enumerate() {
                        ui.selectable_value(picked, index, label(release));
                    }
                });
            let release = releases[*picked].clone();
            egui::ScrollArea::vertical()
                .id_salt("release notes")
                .max_height(DETAILS_TEXT_HEIGHT)
                .show(ui, |ui| {
                    let notes = if release.notes.trim().is_empty() {
                        "No release notes."
                    } else {
                        release.notes.as_str()
                    };
                    CommonMarkViewer::new().show(ui, &mut self.markdown, notes);
                });
            let mut install = None;
            ui.horizontal(|ui| {
                ui.checkbox(&mut self.pin_picked, "Pin to it");
                let button = egui::Button::new(format!("Install {}", release.version));
                if ui.add_enabled(!busy, button).clicked() {
                    install = Some(release.version.to_string());
                }
            });
            if let (Some(version), Some(source)) = (install, source.clone()) {
                let unpinned = match sgmod::fetch::Source::parse(&source) {
                    Ok(sgmod::fetch::Source::GitHub(github)) => sgmod::fetch::GitHubMod {
                        version: None,
                        ..github
                    }
                    .to_source(),
                    _ => source,
                };
                let job = Job::InstallVersion {
                    name: name.clone(),
                    source: unpinned,
                    version,
                    pin: self.pin_picked,
                };
                self.start(ui.ctx(), job);
            }
        });
    }

    fn browse_tab(&mut self, ui: &mut egui::Ui) {
        ui.horizontal(|ui| {
            if ui
                .add_enabled(!self.busy(), egui::Button::new("Search GitHub"))
                .clicked()
            {
                self.start(ui.ctx(), Job::Search);
            }
            ui.label(RichText::new(format!("Repositories with the topic {TOPIC}")).weak());
        });
        ui.separator();
        let Some(repositories) = self.search.clone() else {
            ui.label("Search to list mods published on GitHub.");
            return;
        };
        if repositories.is_empty() {
            ui.label("No repositories have the topic yet.");
        }
        let mut job: Option<Job> = None;
        egui::ScrollArea::vertical()
            .auto_shrink([false, true])
            .show(ui, |ui| {
                for repository in &repositories {
                    ui.group(|ui| {
                        ui.horizontal(|ui| {
                            ui.label(RichText::new(&repository.full_name).strong());
                            ui.label(RichText::new(format!("★ {}", repository.stars)).weak());
                            ui.hyperlink_to(
                                "GitHub",
                                format!("https://github.com/{}", repository.full_name),
                            );
                        });
                        if let Some(description) = &repository.description {
                            ui.label(description);
                        }
                        match self.repo_mods.get(&repository.full_name) {
                            None => {
                                if ui
                                    .add_enabled(
                                        self.running.is_none(),
                                        egui::Button::new("Show mods"),
                                    )
                                    .clicked()
                                {
                                    job = Some(Job::ListMods(repository.full_name.clone()));
                                }
                            }
                            Some(mods) => {
                                for latest in mods {
                                    ui.horizontal(|ui| {
                                        ui.label(&latest.mod_name);
                                        ui.label(latest.version.to_string());
                                        if self.model.is_installed(&latest.mod_name) {
                                            ui.label(RichText::new("installed").weak());
                                        } else {
                                            let can = self.running.is_none() && self.model.ue4ss;
                                            if ui
                                                .add_enabled(can, egui::Button::new("Install"))
                                                .clicked()
                                            {
                                                job = Some(Job::Install(format!(
                                                    "{}:{}",
                                                    repository.full_name, latest.mod_name
                                                )));
                                            }
                                        }
                                    });
                                }
                            }
                        }
                    });
                }
            });
        if let Some(job) = job {
            self.start(ui.ctx(), job);
        }
    }

    fn settings_tab(&mut self, ui: &mut egui::Ui) {
        ui.label(RichText::new("Game folder").strong());
        ui.label(RichText::new("The folder that contains NinjaGarden. Leave it empty to look in your Steam libraries.").weak());
        ui.horizontal(|ui| {
            ui.add(egui::TextEdit::singleline(&mut self.game_dir).desired_width(420.0));
            if ui
                .add_enabled(!self.busy(), egui::Button::new("Use"))
                .clicked()
            {
                let trimmed = self.game_dir.trim();
                self.settings.game_dir = (!trimmed.is_empty()).then(|| PathBuf::from(trimmed));
                self.save_settings();
                self.model = Model::load(self.settings.game_dir.as_deref());
                match &self.model.game {
                    Ok(game) => {
                        self.game_dir = game.root().display().to_string();
                        self.note(format!("using the game at {}", game.root().display()));
                        for line in self.model.removed.clone() {
                            self.note(line);
                        }
                    }
                    Err(error) => self.note(format!("error: {error}")),
                }
            }
        });
        ui.add_space(12.0);
        ui.label(RichText::new("GitHub token").strong());
        ui.label(
            RichText::new(
                "Optional. GitHub allows 60 requests an hour without one; a token with no permissions raises that.",
            )
            .weak(),
        );
        ui.horizontal(|ui| {
            ui.add(
                egui::TextEdit::singleline(&mut self.token)
                    .password(true)
                    .desired_width(420.0),
            );
            if ui.button("Save").clicked() {
                let token = self.token.trim().to_string();
                self.settings.github_token = (!token.is_empty()).then_some(token);
                sgmod::fetch::set_token(self.settings.github_token.clone());
                self.save_settings();
                self.note("saved the GitHub token");
            }
        });
        ui.add_space(12.0);
        ui.label(RichText::new("Publishing a mod").strong());
        ui.label(format!(
            "Add the topic {TOPIC} to your mod's GitHub repository and attach the zip sgmod package builds to a release; \
             it then shows up under Browse."
        ));
    }

    /// Installs the first mod zip or project folder dropped on the window.
    fn dropped_files(&mut self, ctx: &egui::Context) {
        let dropped: Vec<PathBuf> = ctx.input(|input| {
            input
                .raw
                .dropped_files
                .iter()
                .filter_map(|file| file.path.clone())
                .collect()
        });
        let Some(path) = dropped.into_iter().next() else {
            return;
        };
        if self.busy() {
            return self
                .note("warning: wait for the current job to finish, then drop the file again");
        }
        if path.is_dir() {
            self.start(ctx, Job::InstallProject(path));
        } else {
            self.start(ctx, Job::Install(path.display().to_string()));
        }
    }

    fn save_settings(&mut self) {
        if let Err(error) = self.settings.save() {
            self.note(format!("error: {error:#}"));
        }
    }

    fn dialogs(&mut self, ui: &mut egui::Ui) {
        let ctx = ui.ctx().clone();
        if self.confirm_ue4ss {
            let location = self
                .model
                .game
                .as_ref()
                .map(|game| game.binaries_dir().display().to_string())
                .unwrap_or_default();
            let mut close = false;
            let mut install = false;
            egui::Modal::new(egui::Id::new("confirm-ue4ss")).show(&ctx, |ui| {
                ui.set_max_width(460.0);
                ui.heading("Install UE4SS?");
                ui.colored_label(WARNING, format!("UE4SS is not installed in {location}."));
                ui.label(actions::UE4SS_WARNING);
                ui.add_space(8.0);
                ui.horizontal(|ui| {
                    install = ui.button("Install UE4SS").clicked();
                    close = ui.button("Cancel").clicked();
                });
            });
            if install {
                self.confirm_ue4ss = false;
                self.start(&ctx, Job::InstallUe4ss);
            } else if close {
                self.confirm_ue4ss = false;
                self.note(format!(
                    "SGMod needs UE4SS; install it from {}",
                    actions::UE4SS_RELEASE_PAGE
                ));
            }
        }
        if let Some(name) = self.confirm_remove.clone() {
            let mut decided: Option<bool> = None;
            egui::Modal::new(egui::Id::new("confirm-remove")).show(&ctx, |ui| {
                ui.heading(format!("Remove {name}?"));
                ui.label("This deletes the mod's folder, including its settings and saved data.");
                ui.add_space(8.0);
                ui.horizontal(|ui| {
                    if ui.button("Remove").clicked() {
                        decided = Some(true);
                    }
                    if ui.button("Cancel").clicked() {
                        decided = Some(false);
                    }
                });
            });
            match decided {
                Some(true) => {
                    self.confirm_remove = None;
                    match self.model.remove(&name) {
                        Ok(()) => self.note(format!("removed {name}")),
                        Err(error) => self.note(format!("error: {error:#}")),
                    }
                }
                Some(false) => self.confirm_remove = None,
                None => {}
            }
        }
    }
}

/// A label in a fixed-width, left-aligned column, cut short with an ellipsis when it doesn't fit.
fn column(ui: &mut egui::Ui, width: f32, text: RichText) {
    let size = egui::vec2(width, ui.spacing().interact_size.y);
    ui.allocate_ui_with_layout(
        size,
        egui::Layout::left_to_right(egui::Align::Center),
        |ui| {
            ui.set_min_width(width);
            ui.add(egui::Label::new(text).truncate());
        },
    );
}

impl eframe::App for App {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        self.poll();
        self.dropped_files(ui.ctx());
        self.status_bar(ui);
        self.log_panel(ui);
        egui::CentralPanel::default().show(ui, |ui| match self.tab {
            Tab::Installed => self.installed_tab(ui),
            Tab::Browse => self.browse_tab(ui),
            Tab::Settings => self.settings_tab(ui),
        });
        self.dialogs(ui);
    }
}
