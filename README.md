# SGMod

SGMod is a library for writing Lua mods for
[Serpent's Gaze](https://store.steampowered.com/app/3069050/). It runs on
[UE4SS](https://github.com/UE4SS-RE/RE-UE4SS), the scripting system used by many
Unreal Engine games, and adds what UE4SS doesn't know: the game's items and
deities, the player, game events, a simple HUD panel, and a way to add new items
that the game treats as its own.

SGMod doesn't do anything on its own. You install it, then install mods that use
it.

## Installing

You need Serpent's Gaze build 1.0.16307 and a build of UE4SS newer than its
v4.0.0 release, which lacks a fix SGMod relies on to add items. Download
`UE4SS_v4.0.0-<number>-<commit>.zip` from UE4SS's
[experimental-latest release](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/experimental-latest).

1. Install that UE4SS build into the game by following UE4SS's
   [installation steps](https://github.com/UE4SS-RE/RE-UE4SS#basic-installation).
2. Download `SGMod-<version>.zip` from the
   [releases page](https://github.com/HenryMBaldwin/sgmod/releases) and extract
   it into the game's folder, the one that contains `NinjaGarden`. On Steam,
   right-click the game and choose **Manage > Browse local files** to open it.
3. For each mod, open its zip, copy the `mod` folder inside it into
   `NinjaGarden/Binaries/Win64/ue4ss/Mods`, and rename the copy to the mod's
   name.

That's all. Each mod switches itself on, and UE4SS's default settings already
enable everything SGMod needs. A mod that adds new items may ask you to restart
the game once after its first launch. To remove a mod, delete its folder from
`Mods`.

SGMod's zip also installs a file UE4SS needs to hook the game's Blueprint
functions, `ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua`. Without it
UE4SS crashes the game at startup when a mod hooks Blueprint code. The fix was
merged into UE4SS in [#1522](https://github.com/UE4SS-RE/RE-UE4SS/pull/1522) but
isn't in a UE4SS release yet.

## Writing a mod

Start with the [author guide](docs/author-guide.md). It shows you how to install
the `sgmod` tool, create a mod project and try it in the game, and then covers
everything SGMod offers.

## Example mods

The `examples` folder holds two small mods written to show how SGMod is used.
They aren't part of SGMod and you don't need them to play; read them alongside
the guide, or copy one as a starting point.

- `examples/SGBuildOverlay` shows the items you have equipped in a panel on the
  HUD. Press F7 to hide or show it.
- `examples/SGNewSeed` adds a new seed, Quickening, which seed chests offer like
  any other seed.

Each example is a mod project like the ones the guide shows you how to create.
To try one, open its folder and run `sgmod dev`.

## Working on SGMod

This repository holds the library, its tests and the tools that keep it in step
with the game. You need it only to change SGMod itself.

Working on it needs [just](https://github.com/casey/just), bash, rsync, Python
3.11, Rust, Lua 5.4 (the tests run it through nix-shell), lua-language-server,
and stylua, prettier and markdownlint for formatting. The `sgmod` tool's source
is in `tool`.

| Command                 | What it does                                                        |
| ----------------------- | ------------------------------------------------------------------- |
| `just install [mods]`   | Installs the library and the named mods into your game.             |
| `just uninstall <mods>` | Removes mods from your game, including their gameplay tag files.    |
| `just test`             | Runs the Lua, installer, generator and tool tests.                  |
| `just check`            | Type-checks the Lua and lints the tool.                             |
| `just fmt`              | Formats the Lua, Rust and Markdown.                                 |
| `just package`          | Builds the release zips into `dist`.                                |
| `just types`            | Generates editor types for the game's classes.                      |
| `just game-update`      | After a game update: captures game data, regenerates and checks it. |
| `just probe <mod>`      | Runs a development mod in the game on its own and collects results. |

`just game-update`, `just types` and `just probe` launch the game through Steam
without a window, back up your saves and settings first, and put everything back
afterwards.

The `mods` folder holds development mods only: `SGGameUpdate` and `SGTypes`
capture data for the commands above, `SGCheckRegistration` checks item
registration during `just game-update`, and `SGConstraintCheck` covers the
engine checks that need a person at the keyboard.

## Roadmap

- [ ] A first release of SGMod and the `sgmod` tool on the releases page.
- [ ] Publishing and installing mods through
      [Thunderstore](https://thunderstore.io/) and
      [r2modman](https://github.com/ebkr/r2modmanPlus), once Serpent's Gaze has
      a community there.
- [ ] Mods made of data files alone, such as new items described in JSON, with
      no Lua needed.
- [ ] New items that work fully on their first launch, without a restart.
- [x] Names for every game function and class, so hooks never need a raw path.
- [ ] Support for more of the game: enemies, rooms and new deities.
