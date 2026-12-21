# Installing and managing mods

This guide covers installing SGMod and mods that use it, keeping them up to
date, and fixing common problems. To write mods, see the
[author guide](author-guide.md).

- [What you need](#what-you-need)
- [Installing with the mod manager](#installing-with-the-mod-manager)
- [Using the mod manager](#using-the-mod-manager)
- [Installing with the command line](#installing-with-the-command-line)
- [Installing by hand](#installing-by-hand)
- [Troubleshooting](#troubleshooting)

## What you need

- Serpent's Gaze build 1.0.16307.
- A build of [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) newer than its v4.0.0
  release, which lacks a fix SGMod relies on to add items. The mod manager and
  the `sgmod` tool both offer to install one for you.

## Installing with the mod manager

### Windows

Download `sgmod-manager-windows.exe` from the
[releases page](https://github.com/HenryMBaldwin/sgmod/releases) and open it. If
Windows says it protected your PC, choose **More info**, then **Run anyway**.

### Linux

Run this in a terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/HenryMBaldwin/SGMod/main/install-linux.sh | sh
```

It installs the manager and the `sgmod` tool in `~/.local/bin` and adds **SGMod
Manager** to your app menu. Run it again to upgrade. To uninstall, delete
`~/.local/bin/sgmod-manager`, `~/.local/bin/sgmod` and
`~/.local/share/applications/sgmod-manager.desktop`.

Steam runs the game through Proton, which only loads UE4SS with a launch option.
Right-click the game in Steam, choose **Properties**, and set **Launch Options**
to:

```text
WINEDLLOVERRIDES="dwmapi=n,b" %command%
```

## Using the mod manager

When it opens, the manager looks for the game in your Steam libraries. The bar
at the top shows whether UE4SS and SGMod are installed, with buttons to install
them. When **Check for updates** finds a newer SGMod release, the bar offers to
upgrade it.

The **Installed** tab lists your mods in the order they load:

- Drag a mod, or use its arrows, to change the order. A mod always loads after
  the mods it depends on, and the manager refuses a move that would break that.
- Untick a mod to switch it off without removing it.
- **Remove** deletes the mod, including its settings and saved data.
- **Check for updates** looks for newer releases of the mods you installed from
  GitHub. Update them one at a time, or all at once.
- Click a mod's name to see its README. For a mod from GitHub, **Show versions**
  lists its releases with their notes, and you can install any of them. **Pin**
  keeps a mod at its version, so updates leave it alone until you unpin it. A
  pinned mod has a pin next to its version.

To install a mod, type its GitHub repository into the box at the top, such as
`someone/SomeMod`, and press **Install**. For a repository that holds several
mods, add `:` and the mod's name: `someone/their-mods:SomeMod`. You can also
paste a link to a zip, choose **Install from file…**, or drop a zip on the
window. Mods it depends on are installed too, when they're on GitHub.

The **Browse** tab searches GitHub for repositories with the topic
`serpents-gaze-mod`. Choose **Show mods** to list what a repository offers, and
**Install** to install one.

The **Settings** tab sets the game folder if the manager can't find the game,
and an optional GitHub token. GitHub allows 60 requests an hour without a token,
which checking many mods for updates can use up. A token with no permissions
raises the limit. Create one under **Settings > Developer settings > Personal
access tokens** on GitHub.

The log at the bottom shows what each action did, with problems in color.

## Installing with the command line

The `sgmod` tool does everything the manager does from a terminal. On Linux, the
install command above installs it as `sgmod`. On Windows, download
`sgmod-windows.exe` from the
[releases page](https://github.com/HenryMBaldwin/sgmod/releases), open a
terminal in the folder you downloaded it to, and type `.\sgmod-windows.exe`
wherever this guide writes `sgmod`.

Install SGMod into the game:

```sh
sgmod setup
```

If the game doesn't have UE4SS yet, `setup` offers to install UE4SS's current
build from its
[experimental-latest release](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/experimental-latest).
To install UE4SS yourself instead, download `UE4SS_v4.0.0-<number>-<commit>.zip`
from that page and follow UE4SS's
[installation steps](https://github.com/UE4SS-RE/RE-UE4SS#basic-installation).
On Linux, also set the Steam launch option described above.

Then install mods by GitHub repository, by link, or from a zip you downloaded:

```sh
sgmod install someone/SomeMod
sgmod install someone/their-mods:SomeMod
sgmod install https://example.com/SomeMod-1.0.0.zip
sgmod install SomeMod-1.0.0.zip
```

Add `@` and a version to install that release, such as
`sgmod install someone/SomeMod@1.0.0`. The mod stays pinned to it, so
`sgmod update` leaves it alone until you run `sgmod unpin SomeMod`.

| Command                  | What it does                                               |
| ------------------------ | ---------------------------------------------------------- |
| `sgmod setup`            | Installs SGMod, or upgrades it. Offers to install UE4SS.   |
| `sgmod install <source>` | Installs a mod and the mods it depends on, or upgrades it. |
| `sgmod update`           | Upgrades every mod installed from GitHub.                  |
| `sgmod update --check`   | Lists the upgrades without installing them.                |
| `sgmod list`             | Lists SGMod and your mods, with versions and sources.      |
| `sgmod versions <name>`  | Lists a mod's releases, newest first.                      |
| `sgmod pin <name> [ver]` | Keeps a mod at a version, installing it if needed.         |
| `sgmod unpin <name>`     | Lets `sgmod update` upgrade the mod again.                 |
| `sgmod remove <name>`    | Removes a mod, including its settings and saved data.      |

A mod keeps your settings when it upgrades. `sgmod` looks for the game in your
Steam libraries. If it can't find it, add `--game <folder>` to any command, or
set the `SG_GAME_DIR` environment variable, with the folder that contains
`NinjaGarden`. To open that folder, right-click the game in Steam and choose
**Manage > Browse local files**.

## Installing by hand

Installing by hand works, but isn't well supported. You don't get mods'
dependencies, updates, or a load order that respects dependencies, and mods that
add items may ask you to restart the game once. Use the manager or the `sgmod`
tool if you can.

1. Install UE4SS as its
   [installation steps](https://github.com/UE4SS-RE/RE-UE4SS#basic-installation)
   describe.
2. Extract `SGMod-<version>.zip` from the releases page into the game's folder,
   the one that contains `NinjaGarden`.
3. For each mod, copy the `mod` folder inside its zip into
   `NinjaGarden/Binaries/Win64/ue4ss/Mods` and rename the copy to the mod's
   name.
4. If a mod's zip has a `paks` folder, copy it into
   `NinjaGarden/Content/Paks/~mods` (make that folder if it's missing) and
   rename the copy to the mod's name.

SGMod's zip holds edited copies of a few of the game's Blueprints, in
`NinjaGarden/Content/Paks/~mods/SGMod`. They were made for one version of the
game. After a game update, delete every file there but the three named `SGMod_P`
until an SGMod release has new copies.

SGMod's zip also installs a file UE4SS needs to hook the game's Blueprint
functions, `ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua`. Without it,
UE4SS crashes the game at startup when a mod hooks Blueprint code. The fix was
merged into UE4SS in [#1522](https://github.com/UE4SS-RE/RE-UE4SS/pull/1522) but
isn't in a UE4SS release yet.

## Troubleshooting

**Mods don't do anything on Linux.** Check the Steam launch option described
under [Linux](#linux). Without it, Proton doesn't load UE4SS.

**The manager or `sgmod` can't find the game.** Set the game folder in the
manager's **Settings** tab, or pass `--game <folder>` to `sgmod`, with the
folder that contains `NinjaGarden`.

**A mod says to restart the game once.** Mods that add items need the game to
learn their names when it starts. The manager and `sgmod` handle this when they
install a mod, so you only see it for mods installed by hand. Restart once and
it won't come back.

**Something else went wrong.** Look in the logs, in the game's
`NinjaGarden/Binaries/Win64/ue4ss` folder. `UE4SS.log` covers UE4SS and SGMod,
and `Mods/<mod name>/<mod name>.log` covers each mod. SGMod logs a mod's errors
with the line they came from and keeps the game running.

**The game was updated and mods stopped working.** A game update can break parts
of SGMod until a new SGMod release supports the new version. Run `sgmod setup`,
or use the manager's upgrade button, once one is out.

SGMod and some mods replace a game file with an edited copy, such as the unlock
screen. A copy made for the old version can break the new one. Open the manager
or run any `sgmod` command, such as `sgmod list`, after a game update. Both
remove the copies that no longer match and tell you which.
