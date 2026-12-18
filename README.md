# SGMod

A Lua modding library for Serpent's Gaze on UE4SS. Each mod is an ordinary UE4SS
mod that calls `require("sgmod")` for game knowledge (items, deities, the player,
events, the HUD), a thin layer over UE4SS's common calls, and registration of new
items with the game.

## Requirements

- Serpent's Gaze build 1.0.16307 (other builds install without Blueprint hooks).
- UE4SS v4.0.0-40-g69732ea2 installed in the game, with `HookEngineTick = 1`.
- [just](https://github.com/casey/just), bash and rsync for the installer.

## Install

```sh
just install SGBuildOverlay        # the library plus the named mods
just dry-run SGBuildOverlay        # show every change first
just uninstall SGBuildOverlay      # remove a mod, its mods.txt line and tag file
```

`just install` copies `shared/sgmod` to `ue4ss/Mods/shared/sgmod` and each named
mod from `mods/` or `examples/` to `ue4ss/Mods/<Name>`. On the supported build it
also installs the Blueprint-hook signature from `compat/` and enables
`HookProcessLocalScriptFunction`.

## Writing a mod

See [docs/author-guide.md](docs/author-guide.md). The `examples/` folder holds
working mods: `SGBuildOverlay` (a HUD panel of the equipped build) and
`SGNewSeed` (a new seed registered with the game).

## Development

Working on SGMod itself also needs Lua 5.4 (through nix-shell) for the unit
tests, Python 3.11 for the generators, lua-language-server for `just check`,
and stylua, prettier and markdownlint for `just fmt`.

```sh
just test          # Lua unit tests, installer tests, generator tests
just check         # lua-language-server diagnostics
just fmt           # stylua, prettier and markdownlint
just types         # generate the game's LuaLS types into types/game
just game-update   # after a game update: capture, regenerate and check, unattended
just probe MOD     # run a mod from mods/ unattended (--with MOD for companions)
```

`just game-update` and `just probe` launch the game through Steam with no window,
back up and restore saves and settings, and restore `mods.txt` afterwards.

`mods/` holds development mods: `SGGameUpdate` and `SGTypes` (the generators),
`SGCheckRegistration` with `SGCheckRegistrationItem` (run by `just game-update`),
and `SGConstraintCheck` (engine checks that need a player, F8 for a report).
