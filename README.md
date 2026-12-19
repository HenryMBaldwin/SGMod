# SGMod

SGMod is a library for writing Lua mods for
[Serpent's Gaze](https://store.steampowered.com/app/3069050/). It runs on
[UE4SS](https://github.com/UE4SS-RE/RE-UE4SS), the scripting system used by many
Unreal Engine games. SGMod gives mods the game's items and deities, the player's
state, game events and a HUD panel, and lets them add new items to the game's
item pool, with or without writing Lua.

SGMod doesn't do anything on its own. You install it, then install mods that use
it.

## Installing

You need Serpent's Gaze build 1.0.16307 and a build of
[UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) newer than its v4.0.0 release,
which lacks a fix SGMod relies on to add items.

### With the mod manager

#### Windows

Download `sgmod-manager-windows.exe` from the
[releases page](https://github.com/HenryMBaldwin/sgmod/releases) and open it. If
Windows says it protected your PC, choose **More info**, then **Run anyway**.

#### Linux

Run this in a terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/HenryMBaldwin/SGMod/main/install-linux.sh | sh
```

It installs the manager and the `sgmod` tool in `~/.local/bin` and adds
**SGMod Manager** to your app menu. Run it again to upgrade. To uninstall, delete
`~/.local/bin/sgmod-manager`, `~/.local/bin/sgmod` and
`~/.local/share/applications/sgmod-manager.desktop`.

Steam runs the game through Proton, which only loads UE4SS with a launch option.
Right-click the game in Steam, choose **Properties**, and set **Launch Options**
to `WINEDLLOVERRIDES="dwmapi=n,b" %command%`.

#### Using it

The manager finds the game in your Steam libraries and offers to install UE4SS
and SGMod.

- **Installed** lists your mods in load order. Drag a mod, or use its arrows, to
  change the order, and untick it to switch it off. A mod can't be moved above a
  mod it depends on. Install a mod by typing its GitHub repository, from a zip
  you downloaded, or by dropping a zip on the window.
- **Browse** searches GitHub for repositories with the topic
  `serpents-gaze-mod` and lists the mods in each.
- **Settings** sets the game folder if the manager can't find it, and an
  optional GitHub token.

### With the command line

1. On Linux, run the install command above, which also installs `sgmod`. On
   Windows, download `sgmod-windows.exe` from the
   [releases page](https://github.com/HenryMBaldwin/sgmod/releases).
2. Install SGMod into the game:

   ```sh
   sgmod setup
   ```

   On Windows, open the terminal in the folder you downloaded it to and type
   `.\sgmod-windows.exe` in place of `sgmod`.

   If the game doesn't have UE4SS yet, `setup` offers to install UE4SS's current
   build from its
   [experimental-latest release](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/experimental-latest).
   To install UE4SS yourself instead, download
   `UE4SS_v4.0.0-<number>-<commit>.zip` from that page and follow UE4SS's
   [installation steps](https://github.com/UE4SS-RE/RE-UE4SS#basic-installation).

3. On Linux, Steam runs the game through Proton, which only loads UE4SS with a
   launch option. Right-click the game in Steam, choose **Properties**, and set
   **Launch Options** to `WINEDLLOVERRIDES="dwmapi=n,b" %command%`.
4. Install mods by GitHub repository, by link, or from a zip you downloaded. For
   a repository that holds several mods, add `:` and the mod's name.
   Dependencies come along when they're on GitHub:

   ```sh
   sgmod install someone/SomeMod
   sgmod install someone/their-mods:SomeMod
   sgmod install https://example.com/SomeMod-1.0.0.zip
   sgmod install SomeMod-1.0.0.zip
   ```

`sgmod list` shows what's installed, `sgmod remove SomeMod` removes a mod,
`sgmod update` upgrades every mod installed from GitHub, and running
`sgmod setup` again upgrades SGMod. A mod keeps your
settings when it upgrades. `sgmod` looks for the game in your Steam libraries;
if it can't find it, add `--game <folder>` with the folder that contains
`NinjaGarden`. To open that folder, right-click the game in Steam and choose
**Manage > Browse local files**.

UE4SS's default settings already enable everything SGMod needs.

### By hand

To install without the tool, extract `SGMod-<version>.zip` from the releases
page into the game's folder. For each mod, copy the `mod` folder inside its zip
into `NinjaGarden/Binaries/Win64/ue4ss/Mods` and rename the copy to the mod's
name. A mod installed this way that adds new items may ask you to restart the
game once after its first launch.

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

The `examples` folder holds two small mods to read alongside the guide or copy
as a starting point. You don't need them to play.

- `examples/SGBuildOverlay` shows the items you have equipped in a panel on the
  HUD. Press F7 to hide or show it.
- `examples/SGNewSeed` adds a new seed, Quickening, which seed chests offer like
  any other seed. It has no Lua, only a `content.json`.

Each example is a mod project like the ones the guide shows you how to create.
To try one, open its folder and run `sgmod dev`.

## Working on SGMod

This repository holds the library, its tests, and the tools that regenerate its
game data after a game update. You need it only to change SGMod itself.

Working on it needs [just](https://github.com/casey/just), bash, rsync, Python
3.11, Rust, Lua 5.4 (the tests run it through nix-shell), lua-language-server,
and stylua, prettier and markdownlint for formatting. The `sgmod` tool's source
is in `tool` and the manager's in `manager`.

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

- [x] A first release of SGMod, the `sgmod` tool and the mod manager on the
      releases page.
- [ ] Publishing and installing mods through
      [Thunderstore](https://thunderstore.io/) and
      [r2modman](https://github.com/ebkr/r2modmanPlus), once Serpent's Gaze has
      a community there.
- [x] Mods made of data files alone, such as new items described in JSON, with
      no Lua needed.
- [ ] New items that work fully on their first launch, without a restart.
- [x] Names for every game function and class, so hooks never need a raw path.
- [ ] Support for more of the game: enemies, rooms and new deities.
