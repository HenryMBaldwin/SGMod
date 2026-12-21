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

On Windows, download `sgmod-manager-windows.exe` from the
[releases page](https://github.com/HenryMBaldwin/sgmod/releases) and open it. On
Linux, run:

```sh
curl -fsSL https://raw.githubusercontent.com/HenryMBaldwin/SGMod/main/install-linux.sh | sh
```

The mod manager then installs UE4SS and SGMod into the game, and installs,
updates and orders your mods. The [user guide](docs/user-guide.md) covers what
you need, the Steam launch option Linux requires, the `sgmod` command-line tool,
installing by hand and troubleshooting.

## Writing a mod

Start with the [author guide](docs/author-guide.md). It shows you how to install
the `sgmod` tool, create a mod project and try it in the game, and then covers
everything SGMod offers.

## Example mods

The `examples` folder holds small mods to read alongside the guide or copy as a
starting point. You don't need them to play.

- `examples/SGBuildOverlay` shows the items you have equipped in a panel on the
  HUD. Press F7 to hide or show it.
- `examples/SGNewSeed` adds a new seed, Quickening, which seed chests offer like
  any other seed. It has no Lua, only a `content.json` that says what the seed
  does.
- `examples/SGEliteSpoils` gives elite enemies and the Berserker boss a chance
  to drop an item when they die. It also has only a `content.json`.
- `examples/SGFusedRoot` adds a seed with an effect of its own, built in Unreal
  Editor and shipped in the mod's pak.
- `examples/SGStormDeity` adds a deity with a prayer statue and blessings. It
  also has only a `content.json`.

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

The `mods` folder holds development mods. `SGGameUpdate` and `SGTypes` capture
data for the commands above. `SGCheckRegistration` checks item registration
during `just game-update`. `SGConstraintCheck` covers the engine checks that
need a person at the keyboard. `SGTestRoom` and the `SGProbe` mods each check
one fact about the game.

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
- [x] Changes to enemies' stats, and new curses.
- [x] New rooms between stages, and copies of weapons, classes and callings.
- [x] Rules that change what a seed chest offers.
- [ ] New deities, and new weapons with their own moves.
