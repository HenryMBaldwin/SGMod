//! The sgmod tool's operations, shared by its command line and the mod manager.

pub mod actions;
pub mod deploy;
pub mod effect;
pub mod fetch;
pub mod game;
pub mod install;
pub mod instance;
pub mod manifest;
pub mod new;
pub mod order;
pub mod overrides;
pub mod package;
pub mod pak;
pub mod project;
pub mod tags;
pub mod unreal;

#[cfg(test)]
mod testing;
