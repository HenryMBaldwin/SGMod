//! sgmod-manager: install, update and order Serpent's Gaze mods built on SGMod.

#![cfg_attr(windows, windows_subsystem = "windows")]

mod app;
mod model;
mod settings;

fn main() -> eframe::Result {
    let options = eframe::NativeOptions {
        viewport: eframe::egui::ViewportBuilder::default()
            .with_title("Serpent's Gaze mods")
            .with_inner_size([820.0, 600.0]),
        ..Default::default()
    };
    eframe::run_native(
        "sgmod-manager",
        options,
        Box::new(|_| Ok(Box::new(app::App::new(settings::Settings::load())))),
    )
}
