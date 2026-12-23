# Writing mods with SGMod

This guide shows you how to write a Lua mod for Serpent's Gaze with SGMod. It
assumes you can read and write a little Lua.

- [Getting set up](#getting-set-up)
- [Your first mod](#your-first-mod)
- [Editor support](#editor-support)
- [Releasing your mod](#releasing-your-mod)
- [Your mod's settings and saved data](#your-mods-settings-and-saved-data)
- [The game's items](#the-games-items)
- [Deities](#deities)
- [The player](#the-player)
- [Events](#events)
- [Adding new items](#adding-new-items)
- [Changing the game's items](#changing-the-games-items)
- [Changing the game's enemies](#changing-the-games-enemies)
- [Unlocks and drops](#unlocks-and-drops)
- [Data for other mods](#data-for-other-mods)
- [Meshes, textures and other assets](#meshes-textures-and-other-assets)
- [Items, effects and Blueprints of your own](#items-effects-and-blueprints-of-your-own)
- [Characters and objects to interact with](#characters-and-objects-to-interact-with)
- [Changing what the game offers](#changing-what-the-game-offers)
- [Hooks](#hooks)
- [Other tools](#other-tools)
- [Using UE4SS directly](#using-ue4ss-directly)
- [When the game updates](#when-the-game-updates)

## Getting set up

You need:

1. The game with UE4SS and SGMod installed, as described in the
   [user guide](user-guide.md). You'll test your mod in it.
2. The `sgmod` tool, which creates mod projects, copies them into the game while
   you work, and packages them for release. Download it from the
   [releases page](https://github.com/HenryMBaldwin/sgmod/releases). On Linux,
   the user guide's install command installs it as `sgmod`. On Windows, download
   `sgmod-windows.exe` and rename it to `sgmod.exe`. You can also build it with
   [Rust](https://rustup.rs/)'s package manager:

   ```sh
   cargo install --git https://github.com/HenryMBaldwin/sgmod sgmod
   ```

3. Only if your mod brings its own meshes or textures, Unreal Engine 5.8. See
   [Meshes, textures and other assets](#meshes-textures-and-other-assets).
4. Optionally, an editor with [lua-language-server](https://luals.github.io/),
   such as VS Code with the Lua extension, which gives you completion,
   documentation and error checking as you type.

`sgmod` looks for the game in your Steam libraries. If yours is elsewhere, pass
`--game <folder>` or set the `SG_GAME_DIR` environment variable to the folder
that contains `NinjaGarden`.

## Your first mod

Create a project. It can live anywhere, and it's an ordinary folder you can put
under version control:

```sh
sgmod new HelloBuild
cd HelloBuild
```

That gives you:

```text
HelloBuild/
  manifest.json      the mod's name, version and description
  README.md          shown on the mod's page when you publish it
  icon.png           a placeholder icon to replace with your own 256x256 PNG
  scripts/
    main.lua         your code
```

Replace `scripts/main.lua` with this:

```lua
local sg = require("sgmod")
local mod = sg.mod()

local panel = sg.ui.panel({ anchor = "top_right" })

local function show_build()
    local lines = { "My build" }
    for _, item in ipairs(sg.player.equipped_items()) do
        table.insert(lines, item.name)
    end
    panel:set_lines(lines)
end

sg.events.on("catalog_ready", show_build)
sg.events.on("item_equipped", show_build)

mod.log:info("HelloBuild is running")
```

Now start the tool in watch mode and leave it running:

```sh
sgmod dev --watch
```

It copies your mod into the game's `ue4ss/Mods/HelloBuild` folder and copies it
again every time you save. It leaves alone the logs, `config.lua` and
`state.lua`, which the game and players create there. Start the game. Once you
reach the hub, a panel in the top right corner lists the items you have
equipped, and it updates whenever you pick up a seed or a blessing.

Here's what each part of the code does:

- `require("sgmod")` loads the library. Every SGMod function hangs off the table
  it returns, which mods call `sg` by convention.
- `sg.mod()` gives you your mod's own logger, settings and saved data.
- `sg.ui.panel` puts a text panel on the HUD.
- `sg.ui.push` opens a screen of your own. See "Screens of your own".
- `sg.events.on` runs a function when something happens in the game.
  `catalog_ready` fires once SGMod has read the game's item list, and
  `item_equipped` fires whenever the player gets an item.
- `mod.log:info` writes a line to the UE4SS console and to `HelloBuild.log`,
  which you'll find in the game's `ue4ss/Mods/HelloBuild` folder.

If something goes wrong, look in that log first. SGMod catches errors in your
code, logs them with the line they came from, and keeps the game running.

The game loads mods when it starts, so restart it to try a change. If you set
`EnableHotReloadSystem = 1` in the game's `ue4ss/UE4SS-settings.ini`, pressing
**Ctrl+R** in game reloads every mod instead, which is much faster.

## Editor support

`sgmod new` and `sgmod dev` write a `.luarc.json` into your project that points
lua-language-server at the copy of SGMod in your game:

```json
{
  "runtime.version": "Lua 5.4",
  "workspace.library": [
    "<game folder>/NinjaGarden/Binaries/Win64/ue4ss/Mods/shared"
  ]
}
```

Open your project folder in your editor and completion for SGMod and UE4SS
works. The file contains a path on your machine, so the project's `.gitignore`
leaves it out of version control.

SGMod also installs types for the game's own classes, such as `ANG_PlayerState`,
so the editor knows the fields and functions of the game objects SGMod hands
you.

## Releasing your mod

When your mod is ready, set its version and description in `manifest.json` and
build a package:

```sh
sgmod package
```

This writes `dist/HelloBuild-<version>.zip` in the format
[Thunderstore](https://thunderstore.io/) uses, and refuses with a list of
problems if anything in the manifest, README or icon breaks Thunderstore's
rules.

The package holds your mod's files and paks. It leaves out `unreal`, `dist`,
hidden files and anything your `.gitignore` names. To leave out more, such as
build scripts, list them in a `.sgmodignore` file, written like a `.gitignore`.
`sgmod dev` copies the same files into the game.

To share it, attach the zip to a release of your mod's GitHub repository. Keep
the file name `sgmod package` gives it, `<ModName>-<version>.zip`.
`sgmod install` finds your mod by that name. Players then install it, and later
upgrade it, with:

```sh
sgmod install <your GitHub name>/<repository>
```

They can also install the zip from a link or a file, as the
[user guide](user-guide.md) describes. To have your mod show up under **Browse**
in the mod manager, add the topic `serpents-gaze-mod` to your repository on
GitHub.

The mod manager can also install your project from its folder. Choose **Install
from project folder…** or drop the folder on its window. It packages the project
as `sgmod package` does and installs the result.

List other mods your mod needs in `dependencies` in `manifest.json`, as
`<owner>-<name>-<version>`, such as `someone-SomeMod-1.0.0`. When a player
installs your mod from GitHub, `sgmod install` installs the ones they're
missing, looking in your repository first and then at
`github.com/<owner>/<name>`. SGMod adds your items after theirs.

### Several mods in one repository

Give each mod its own folder with its own `manifest.json`. `sgmod dev` and
`sgmod package` work in each folder, and `sgmod package --all` in the
repository's top folder packages every mod into `dist`.

Players name the mod after the repository:

```sh
sgmod install <your GitHub name>/<repository>:<ModName>
```

`sgmod install` takes the newest release that has `<ModName>-<version>.zip`, so
you can release one mod at a time or several together. To release each mod when
its version changes, copy [monorepo-release.yml](monorepo-release.yml) into your
repository as `.github/workflows/release.yml`. On every push to `main` it
packages each mod whose version has no release yet and publishes it as
`<ModName>-v<version>`.

Versions follow [semantic versioning](https://semver.org/): `1.2.3`, where you
raise the last number for fixes, the middle one for new features, and the first
for changes that break something players rely on.

## Your mod's settings and saved data

`sg.mod()` returns your mod's context. Pass it default settings and players can
override them without editing your code:

```lua
local mod = sg.mod({ config = { key = "F7", show_rarity = true } })

sg.input.bind(mod.config.key, function()
    panel:toggle()
end)
```

A player who wants a different key creates `config.lua` in the mod's folder in
the game, `ue4ss/Mods/HelloBuild`:

```lua
return { key = "F6" }
```

To remember something between sessions, store it in `mod.state` and call
`mod:save_state()`. SGMod writes it to `state.lua` in the same folder and loads
it again the next time the game starts:

```lua
mod.state.visible = panel.visible
mod:save_state()
```

To keep your mod's state with the player's game saves, pass `cloud_state`. Steam
Cloud then carries it to their other computers:

```lua
local mod = sg.mod({ cloud_state = true })

mod.state.hat = "vali"
mod:save_state()
```

SGMod then saves to `sgmod_<YourMod>.sav` next to the game's own saves. If the
mod already had a `state.lua`, the state in it is carried over the first time.
If the game's save folder can't be found, the state stays in `state.lua` and
your mod's log says so.

The context also has `mod.log` for logging, `mod.paths` with the installed
folder (`root`) and the paths of its `log`, `config` and `state` files, and
`mod:disable(reason)`, which logs the reason and switches your mod off:

```lua
mod.log:debug("reading settings from %s", mod.paths.config)

if type(mod.config.key) ~= "string" then
    mod:disable('config.lua must set key to a key name, such as "F7"')
end
```

Each log function takes a `string.format` pattern. Setting `log_level` in
`config.lua` to `"debug"` shows debug lines.

## The game's items

SGMod reads every item in the game into a catalog once the player exists. Each
item is a plain Lua table:

```lua
local seed = sg.content.items.get("seed", "KillHeal")
if seed then
    print(seed.name)   -- "Blessed Seedling"
    print(seed.rarity) -- "legendary"
    print(seed.deity)  -- "matriarch"
end
```

An item has these fields:

| Field         | Example                | Notes                                      |
| ------------- | ---------------------- | ------------------------------------------ |
| `id`          | `"KillHeal"`           | Unique within its kind.                    |
| `kind`        | `"seed"`               | See the list below.                        |
| `name`        | `"Blessed Seedling"`   | As shown in the game.                      |
| `description` |                        | Includes the game's text markup.           |
| `rarity`      | `"legendary"`          | `common`, `rare` or `legendary`.           |
| `price`       | `300`                  |                                            |
| `deity`       | `"matriarch"`          | An id from `sg.content.deities`, or nil.   |
| `tag`         | `"Item.Seed.KillHeal"` | The game's gameplay tag for the item.      |
| `object`      |                        | The game's own item object, for UE4SS use. |

Each kind is a category the game shows:

| Kind             | In the game      | Example                                       |
| ---------------- | ---------------- | --------------------------------------------- |
| `seed`           | Seeds            | `KillHeal`, "Blessed Seedling"                |
| `blessing`       | Blessings        | `AttackSpeed`, from a deity's statue          |
| `minor_blessing` | Minor Blessings  | none in the current version of the game       |
| `calling`        | Callings         | `Hubris`, `SpeedFreak` ("Galesworn")          |
| `weapon_mastery` | Weapon Masteries | `Mace.Special.Channel`                        |
| `relic`          | Relics           | `Windform`, "Bottled Djinn"                   |
| `attribute`      | Attributes       | `Swiftness`, which the game calls "Dexterity" |
| `weapon`         | Weapons          | `Broadsword`                                  |
| `class`          | Classes          | `Caster`, "Aspect of the Dreamer"             |

The ids are the game's internal names, which is why some differ from what the
game displays. With editor support set up, your editor suggests ids as you type
them.

To find items:

- `sg.content.items.get(kind, id)` returns one item, or nil.
- `sg.content.items.of_kind(kind)` and `sg.content.items.all()` return lists.
- `sg.content.items.by_tag(tag)` and `sg.content.items.by_path(path)` find an
  item by its tag or its object path.
- `sg.content.items.from_object(object)` turns one of the game's item objects,
  for example from a hook, into its catalog entry.
- `sg.content.items.ready()` tells you whether the catalog exists yet. Before
  the player exists, every lookup returns nothing. The `catalog_ready` event
  fires once lookups work.

For example, to count the legendary seeds once the catalog exists:

```lua
sg.events.on("catalog_ready", function()
    local legendary = 0
    for _, seed in ipairs(sg.content.items.of_kind("seed")) do
        if seed.rarity == "legendary" then
            legendary = legendary + 1
        end
    end
    mod.log:info("%d legendary seeds", legendary)
end)
```

`sg.content.items.dump()` writes the whole catalog to `item_catalog.tsv` in your
mod's folder in the game and returns its path. Open it in a spreadsheet to
browse ids.

## Deities

`sg.content.deities.all()` lists the game's seven deities, then any that mods
have added. Each has an `id` such as `"matriarch"`, a `name` such as
`"Weeping Matriarch"`, its gameplay `tag`, and the paths of its `symbol` and
`blessing_icon` textures. Look one up with `by_id` or `by_tag`, and list its
blessings with `blessings(id)`:

```lua
sg.events.on("catalog_ready", function()
    for _, deity in ipairs(sg.content.deities.all()) do
        local blessings = sg.content.deities.blessings(deity.id)
        mod.log:info("%s offers %d blessings", deity.name, #blessings)
    end
end)
```

A mod's deity has the id `<Mod>_<id>`, the name of its mod in `mod`, and the
`symbol` of the deity whose statue it uses.

## The player

`sg.player` has functions for the local player:

- `sg.player.equipped_items()` lists the items they have, as catalog entries.
- `sg.player.has(item, player_state)` says whether a player has an item. `item`
  is a catalog entry or `<kind>:<id>`. Without `player_state` it asks about the
  local player. `sg.player.equipped_objects()` lists the same items as the
  game's objects.
- `sg.player.map()` returns the current map's name, such as `"L_Hub"`.
- `sg.player.is_host()` tells you whether this machine runs the game, which is
  always true in single player.
- `sg.player.controller()` and `sg.player.state()` return the game's own player
  objects, for use with UE4SS.

All of them return nil or an empty list while the game is loading. They work in
the hub and in a run:

```lua
sg.input.bind("F8", function()
    local items = sg.player.equipped_items()
    mod.log:info("on %s with %d items", sg.player.map() or "no map", #items)
end)
```

## Events

Events let your code react to the game. `sg.events.on(name, fn)` calls `fn`
every time the event happens and passes it a table of details:

```lua
sg.events.on("item_equipped", function(event)
    if event.item and event.is_local then
        mod.log:info("picked up %s", event.item.name)
    end
end)
```

| Event                      | Happens when                                             | Details                                               |
| -------------------------- | -------------------------------------------------------- | ----------------------------------------------------- |
| `catalog_ready`            | SGMod has read the game's items                          | `items`                                               |
| `hud_ready`                | the HUD appears                                          | `root`                                                |
| `map_loaded`               | a new map has loaded and the player is in it             | `map`, `pawn`                                         |
| `level_shown`              | a new stage of a run has loaded and the player is placed | `game_state`                                          |
| `item_equipped`            | a player gets an item                                    | `item`, `object`, `level`, `is_local`, `player_state` |
| `enemy_died`               | an enemy starts to die                                   | `enemy`, `is_boss`, `players`                         |
| `loot_list_generated`      | a seed chest decides what to offer                       | `items`, `objects`, `chest`                           |
| `progression_tag_added`    | a player gains a progression tag, such as an unlock      | `tag`, `count`, `is_local`, `player_state`            |
| `statue_group_constructed` | a pair of prayer statues is created                      | `group`                                               |
| `statue_setup`             | one prayer statue is given its deity                     | `deity`, `deity_tag`, `statue`, `group`               |

- `catalog_ready`, `hud_ready` and `map_loaded` describe the current state of
  the game. If you subscribe after they've happened, your function runs straight
  away.
- The game keeps one HUD for the whole session, so `hud_ready` normally fires
  once.
- A whole run is a single map, `L_MasterLevel`. Each stage, and the room between
  stages, loads into it as it comes up, and `level_shown` fires for each one.
  Rooms within a stage don't load separately.
- When `map_loaded` fires, the game may not have moved the player to their
  starting spot yet. Use `level_shown` for anything that depends on where the
  player stands.
- `enemy_died` gives `players`, the states of the players who damaged the enemy.
  The game credits each of them with the kill.
- `loot_list_generated` fires on the game of the player who opens the chest.
  `progression_tag_added` only fires on the machine that hosts the game.
- `progression_tag_added` fires for the game's own tags, such as quest steps, as
  well as mods' unlocks. `count` is how many the game adds at once.
- Events can't change what the game does. A seed chest's offer has already been
  decided when `loot_list_generated` fires. To change it, use a rule. See
  "Changing what the game offers" below.

Your editor suggests event names as you type them, knows the fields each event
passes, and warns about a misspelled name or field.

Two more examples. This counts the stages and rooms a run has loaded:

```lua
local loaded = 0
sg.events.on("level_shown", function()
    loaded = loaded + 1
    mod.log:info("stage or room %d of this session", loaded)
end)
```

And this logs what each seed chest offers:

```lua
sg.events.on("loot_list_generated", function(event)
    local names = {}
    for _, item in ipairs(event.items) do
        table.insert(names, item.name)
    end
    mod.log:info("the chest offers %s", table.concat(names, ", "))
end)
```

`sg.events.on` returns a handle. Call `handle:remove()` to stop listening, for
example after the first time:

```lua
local handle
handle = sg.events.on("item_equipped", function(event)
    mod.log:info("first item of the session: %s", event.item and event.item.name)
    handle:remove()
end)
```

## Adding new items

SGMod can add items to the game. Describe yours in a file called `content.json`
in your project. Each item names its kind and what it does to the player who has
it:

```json
{
  "items": [
    {
      "id": "Gale",
      "kind": "seed",
      "name": "Gale",
      "description": "Gain 5 Critical Chance.",
      "rarity": "rare",
      "price": 275,
      "effect": {
        "modifiers": [{ "attribute": "CritChance", "add": 5 }]
      }
    }
  ]
}
```

SGMod adds the items in every enabled mod's `content.json` when the game starts.
A mod that only adds items needs no Lua. Delete its `scripts` folder, and the
mod is the manifest, `content.json`, README and icon. `examples/SGNewSeed` is a
mod made this way.

An effect is a list of modifiers. Each one names an attribute and gives one
operation with a number:

| Operation           | What it does to the attribute                        |
| ------------------- | ---------------------------------------------------- |
| `add`               | Adds the number.                                     |
| `multiply`          | Multiplies by the number. 1.5 is half as much again. |
| `multiply_compound` | Multiplies by the number after every `multiply`.     |
| `override`          | Sets the attribute to the number.                    |
| `add_final`         | Adds the number after everything else.               |

Several `multiply` modifiers on one attribute add up before they apply. Two of
1.5 make 2. Two `multiply_compound` modifiers of 1.5 make 2.25.

The attributes are the fields of `UNG_SharedAttributeSet` and
`UNG_PlayerAttributeSet` in `types/game/NinjaGarden.lua`, such as `MaxHealth`,
`CritChance` and `Strength`. The game shows `Swiftness` as Dexterity.

A number can be a list, with one number for each level of the item:

```json
{ "attribute": "MaxEnergy", "add": [10, 25, 40] }
```

The item adds 10 at level 1, 25 at level 2 and 40 at level 3. Past the last
number the game keeps going by the last step, so level 5 adds 70.

A number can also be a share of one of the player's attributes:

```json
{ "attribute": "BasePhysicalDamage", "add": { "of": "Strength", "times": 0.6 } }
```

A player with 20 Strength gets 12 from it, and the number follows their Strength
as it changes.

An effect can also grant abilities and gameplay tags for as long as the player
has the item:

```json
{
  "id": "Summoner",
  "kind": "seed",
  "name": "Summoner",
  "effect": {
    "modifiers": [{ "attribute": "Luck", "add": 2 }],
    "abilities": [
      "/Game/GameplayAbilitySystem/Seeds/ProcSummon/GA_Seed_ProcSummon.GA_Seed_ProcSummon_C"
    ],
    "tags": ["MyMod.Summoning"]
  }
}
```

An ability is the full path of a gameplay ability class, the game's or one from
your pak. In Lua, `GetFullName()` on a class gives its path. A tag can be one of
the game's or a new one. `sgmod dev` declares new tags to the game along with
your items' tags.

`sgmod dev` and `sgmod package` turn the effect into a gameplay effect class and
write it to `paks/<YourMod>_Generated_P`. You don't need Unreal Editor. They
stop with an error if the game has no attribute of a name you gave. The game
loads paks when it starts, so restart it after you change an effect. A new
project's `.gitignore` leaves the generated pak out of git, since the tool
writes it again each time.

`effect` can also be the path of a gameplay effect class in your pak, such as
`"/Game/Mods/MyMod/GE_Gale.GE_Gale_C"`. See "Items, effects and Blueprints of
your own" below.

Each item has these fields:

| Field         | Required | Meaning                                                                          |
| ------------- | -------- | -------------------------------------------------------------------------------- |
| `id`          | yes      | Letters, digits and underscores, unique within your mod.                         |
| `kind`        | yes      | The item's kind, such as `seed`. A copy takes its source's.                      |
| `effect`      |          | Modifiers, abilities and tags, or the path of a gameplay effect class.           |
| `from`        |          | A game item to copy, as `<kind>:<id>`.                                           |
| `name`        |          | The name the game shows.                                                         |
| `description` |          | Supports the game's markup, such as `<Math>1</>`.                                |
| `rarity`      |          | `common`, `rare` or `legendary`.                                                 |
| `price`       |          | A whole number.                                                                  |
| `effect_from` |          | An item, as `<kind>:<id>`, whose effect the copy takes.                          |
| `icon`        |          | A texture's full path, such as `/Game/Mods/MyMod/T_Icon.T_Icon`.                 |
| `unlock`      |          | The unlock a player needs: one of your unlocks, or a full tag. `false` for none. |
| `set`         |          | Numbers of the item to change, by property name, such as `{ "Strength": 12 }`.   |
| `flavor`      |          | For a weapon, the line under its name.                                           |
| `weapon`      |          | For a weapon, its model, attacks and upgrades. See "A new weapon" below.         |
| `relic`       |          | For a class, the relic it starts with, as `relic:<id>`.                          |
| `passive`     |          | For a class, the line on its card.                                               |
| `deity`       |          | The deity a seed or blessing belongs to: a deity's id, or your own deity's `id`. |

An icon is one of the game's textures or one from your mod's pak. For your own,
import the picture into your Unreal project as a texture (see "Meshes, textures
and other assets" below), and give its path.

Seed chests offer the new item as often as its rarity allows, it counts as its
deity's, and the game stops offering it once the player has it. SGMod checks
each file when the game starts. If a file has problems, SGMod logs all of them,
naming the item, and adds none of that file's items.

The new item's id is your mod's name from `manifest.json` and your id joined by
an underscore, such as `SGNewSeed_Quickening`. Other mods can find it with
`sg.content.items.get("seed", "SGNewSeed_Quickening")`.

Mods' items are added in dependency order. A mod's items come after those of the
mods listed in its manifest's `dependencies`. Mods that don't depend on each
other go in the order UE4SS's `mods.txt` lists them, then by name.

To build items in code, for example to compute their prices, use
`sg.register.item(options)`. The options are the same fields, with one
difference. `effect` takes only a class path, since modifiers are built into a
pak before the game starts. It returns the new item, or nil and a reason:

```lua
sg.events.on("catalog_ready", function()
    local item, err = sg.register.item({
        id = "Steadfast",
        kind = "seed",
        name = "Steadfast",
        description = "Gain 1 Toughness.",
        effect = "/Game/Mods/MyMod/Generated/Gale_Effect.Gale_Effect_C",
    })
    if not item then
        mod.log:error("could not add the seed: %s", err)
    end
end)
```

The effect generated for an item in `content.json` is at
`/Game/Mods/<YourMod>/Generated/<id>_Effect.<id>_Effect_C`.

New items have some limits:

- The game learns item names only when it starts. `sgmod dev` writes the names
  from `content.json` to `NinjaGarden/Config/Tags/SGMod_<your mod>.ini` before
  the game starts, so your items work fully on the first launch. For items built
  in code, or a mod copied in by hand, SGMod writes the file itself and logs a
  warning. Until the next launch, the game keeps offering the item after the
  player has it.
- A declared effect changes attributes and grants abilities and tags. A new
  ability is a Blueprint you build in Unreal Editor. See "Items, effects and
  Blueprints of your own" below.
- New items exist only while the game runs. SGMod adds them again each time the
  game starts.

### A copy of a game item

An item can start as a copy of one of the game's. Give `from` in place of
`kind`:

```json
{
  "items": [
    {
      "id": "Quickening",
      "from": "seed:HealStatBuff",
      "name": "Quickening",
      "description": "Gain 1 Dexterity.",
      "effect_from": "attribute:Swiftness"
    }
  ]
}
```

`effect_from` gives the copy another game item's effect. Here that is the
Dexterity attribute's +1 Dexterity.

A copy keeps everything you don't change, including the original's icon, its
deity and the unlock it needs. A copy of a weapon the player hasn't unlocked
stays hidden until you give it another `unlock`.

A copy shares its effect with the item the effect came from. If a mod changes
that item's effect, the copy changes too. A copy is also taken from the item as
it stands when your mod loads, after the edits of mods loaded before yours. Give
the copy an `effect` of its own to avoid both.

In Lua, `from` and `effect_from` take the `<kind>:<id>` strings or items from
`sg.content.items`.

## A new weapon

A weapon is an item of kind `weapon`. Its `weapon` fields say which of the
game's weapons it looks like and which attacks it has. Its effect says how hard
it hits:

```json
{
  "items": [
    {
      "id": "Stormhammer",
      "kind": "weapon",
      "name": "Stormhammer",
      "flavor": "Breaks the sky.",
      "weapon": {
        "model": "weapon:WinGreatsword",
        "attacks": "weapon:Warhammer",
        "special": "weapon:WinGreatsword",
        "upgrades": [
          "weapon_mastery:Mace.Primary.Finisher",
          "weapon_mastery:WindGreatsword.Special.Aoe"
        ]
      },
      "set": { "Strength": 3 },
      "effect": {
        "modifiers": [
          { "attribute": "BasePhysicalDamage", "add": 20 },
          {
            "attribute": "BasePhysicalDamage",
            "add": { "of": "Strength", "times": 0.6 }
          },
          { "attribute": "BaseFatigueDamage", "add": 100 }
        ]
      }
    }
  ]
}
```

| Field               | Meaning                                                                 |
| ------------------- | ----------------------------------------------------------------------- |
| `model`             | The weapon whose model and stance it has, or a model of your own.       |
| `attacks`           | The weapon whose attacks and upgrades it has.                           |
| `primary`           | The weapon whose primary attack it has, in place of `attacks`'s.        |
| `primary_sprinting` | The same for the attack made while sprinting.                           |
| `primary_falling`   | The same for the attack made while falling.                             |
| `secondary`         | The same for the secondary attack.                                      |
| `special`           | The same for the special attack.                                        |
| `utility`           | The same for the utility slot.                                          |
| `defensive`         | The same for the defensive slot.                                        |
| `block`             | The same for the block.                                                 |
| `upgrades`          | The weapon masteries a player can find for it, in place of `attacks`'s. |

A weapon is `weapon:<id>`. An attack can also be the full path of a gameplay
ability class from your pak. An attack plays its own animation, so an attack
taken from a sword swings the model like a sword.

The game takes a weapon's damage from its effect. `BasePhysicalDamage` is the
physical damage of a hit before the attack's own multiplier, and the game has
`BaseBlightDamage`, `BaseSoulDamage`, `BaseSanguineDamage`, `BaseFireDamage`,
`BaseLightningDamage` and `BaseFatigueDamage` beside it. The game's weapons add
a flat number and a share of one or more stats, as the example does. SGMod fills
the damage numbers on the weapon's card from the effect.

`set` gives the stats the weapon adds while it is held, which the game's weapon
screen lists: `Strength`, `Faith`, `Intelligence`, `Resilience`, `Stamina`,
`Swiftness`, `Finesse` and `Luck`.

`icon` is the art on the weapon's card.

The game's weapon screen lists the new weapon with its own. A weapon with no
`unlock` is there from the start. The game saves a player's choice only for its
own weapons, classes and callings, so SGMod remembers a choice of a mod's and
equips it again each time the hub loads.

### A weapon model of your own

The game shows a weapon as an actor in the player's hand. Yours is a Blueprint
in your Unreal project (see "Meshes, textures and other assets" below):

1. Import your model as a skeletal mesh. One bone is enough.
2. Run `sgmod unreal --standin BP_TreeWeaponActorBase`. It puts a stand-in for
   the game's weapon actor in your project.
3. In `Content/Mods/<YourMod>/`, make a Blueprint with `BP_TreeWeaponActorBase`
   as its parent, such as `BP_Blade`. Set its `Mesh` component's skeletal mesh
   to yours.
4. Size and place its `CapsuleCollider` to cover the part of the model that
   hits. An attack hits what the capsule touches.
5. Run `sgmod pak`.

Then give the weapon that actor and the game weapon it is held like:

```json
"weapon": {
  "model": {
    "actor": "/Game/Mods/MyMod/BP_Blade.BP_Blade_C",
    "stance": "weapon:Warhammer"
  },
  "attacks": "weapon:Warhammer"
}
```

| Field         | Meaning                                                            |
| ------------- | ------------------------------------------------------------------ |
| `actor`       | Your weapon actor's class.                                         |
| `stance`      | The weapon whose grip, idle pose and equip animations it has.      |
| `socket`      | The socket on the player it attaches to, in place of the stance's. |
| `translation` | Its offset from the socket in cm, as `[x, y, z]`.                  |
| `rotation`    | Its rotation at the socket in degrees, as `[pitch, yaw, roll]`.    |
| `scale`       | Its size, where 1 is the size you modelled it.                     |

The game's weapons attach to `hand_weaponslot_r`, `hand_r` or `hand_r_Socket`.
Model yours along the Z axis with the grip at the origin, as the game's are.

`sgmod dev` and `sgmod package` write the class that ties the actor to the
stance into `paks/<YourMod>_Generated_P`, beside the effects.

The game draws a weapon's trail between the sockets `Trail_Top` and
`Trail_Bottom` of its mesh, and starts hit effects at `Socket_Trail`. Add them
to your skeletal mesh to place those.

## A new class

A class is an item of kind `class`. It gives the player's starting attributes
and relic:

```json
{
  "items": [
    {
      "id": "Vanguard",
      "kind": "class",
      "name": "Vanguard",
      "flavor": "First through the gate.",
      "passive": "Gain 20 maximum health.",
      "relic": "relic:Windform",
      "icon": "/Game/Mods/MyMod/T_Vanguard.T_Vanguard",
      "set": {
        "Strength": 13,
        "Swiftness": 10,
        "Faith": 9,
        "Intelligence": 9,
        "Resilience": 12,
        "Stamina": 12
      },
      "effect": { "modifiers": [{ "attribute": "MaxHealth", "add": 20 }] }
    }
  ]
}
```

`set` holds the six attributes the class starts with. The game shows `Swiftness`
as Dexterity and `Resilience` as Toughness. `passive` is the line on the class's
card, and the effect is what does it. `icon` is the card's art.

The game's class screen lists the class with its own, and SGMod remembers the
player's choice of it as it does for a weapon.

## A new kind of item

A mod can add a kind of item the game doesn't have, such as a hat. List it in
`content.json` and give items that kind:

```json
{
  "kinds": ["hat"],
  "unlocks": [{ "id": "Crown", "card": "calling" }],
  "items": [
    {
      "id": "Crown",
      "kind": "hat",
      "name": "Crown",
      "description": "A hat that makes its wearer stronger.",
      "unlock": "Crown",
      "effect": { "modifiers": [{ "attribute": "Strength", "add": 1 }] }
    }
  ]
}
```

A kind has its own tag family, `Item.Mod.<your mod>.<kind>`. The game's chests,
shops and screens ask for items by family, so none of them lists your kind's
items. They are still items to the game: it finds one from its unlock, and
equipping one applies its effect.

Another mod names your kind by its full name, with your mod in its dependencies:

```json
{ "items": [{ "id": "Veil", "kind": "MyMod.hat", "name": "Veil" }] }
```

In Lua:

```lua
local hat = sg.register.kind("hat") -- "MyMod.hat"
sg.register.item({ id = "Crown", kind = "hat", from = "attribute:Strength" })

for _, item in ipairs(sg.content.items.of_kind(hat)) do
    print(item.id, item.name)
end

sg.player.state():EquipItem(sg.content.items.get(hat, "MyMod_Crown").object, 1, false)
```

A copy with a `kind` takes its look and effect from `from` and its family from
the kind. An item with a `kind` and no `from` is a plain item with no effect:

```json
{ "id": "Veil", "kind": "hat", "name": "Veil", "description": "A plain hat." }
```

The game only equips an item that has an effect, so give a plain item
`effect_from` if `EquipItem` should take it. What your kind's items do beyond
their effect, such as where they are picked and worn, is up to your mod.

## Changing the game's items

A mod can also change items the game already has. List the changes under `edits`
in `content.json`:

```json
{
  "edits": [
    { "item": "seed:Wildfire", "price": 150, "rarity": "legendary" },
    { "item": "relic:Taunt", "can_drop": false }
  ]
}
```

| Field         | Required | Meaning                                                          |
| ------------- | -------- | ---------------------------------------------------------------- |
| `item`        | yes      | The item to change, as `<kind>:<id>`.                            |
| `name`        |          | The name the game shows.                                         |
| `description` |          | Supports the game's markup, such as `<Math>1</>`.                |
| `rarity`      |          | `common`, `rare` or `legendary`.                                 |
| `price`       |          | A whole number.                                                  |
| `effect_from` |          | An item, as `<kind>:<id>`, whose effect this item takes.         |
| `can_drop`    |          | `false` stops the game offering the item.                        |
| `icon`        |          | A texture's full path, such as `/Game/Mods/MyMod/T_Icon.T_Icon`. |
| `unlock`      |          | The unlock a player needs, or `false` for none.                  |
| `set`         |          | Numbers of the item's asset, by property name.                   |
| `effect`      |          | Numbers of the item's gameplay effect, by attribute name.        |

`set` reaches the numbers that weapons and classes carry. A weapon has its eight
stats, such as `Strength` and `Swiftness`, numbers such as `MaxFatigue`, and a
base value for each kind of damage, written with a dot, as in
`"PhysicalDamage.BaseValue"`. A class has the eight stats. `UNG_TreeItemAsset`
and `UNG_ClassAsset` in `types/game/NinjaGarden.lua` list them.

```json
{
  "edits": [
    {
      "item": "weapon:Mace",
      "set": { "Strength": 12, "PhysicalDamage.BaseValue": 40 }
    }
  ]
}
```

`effect` reaches the numbers of the item's gameplay effect, by the attribute
each one changes. This is where a weapon's damage is. The Warhammer's effect
adds 12 to `BasePhysicalDamage`, and its `PhysicalDamage.BaseValue` doesn't
change what a hit deals:

```json
{
  "edits": [
    { "item": "weapon:Warhammer", "effect": { "BasePhysicalDamage": 16 } }
  ]
}
```

Only an effect's plain numbers can be changed. When an effect has two for one
attribute, the second is `"<Attribute>#2"`. If a name isn't one of them, SGMod's
log lists the names and values the effect has. Items that share an effect all
change, and so do copies of the item. `effect` can't be used with `effect_from`.

In code, `sg.register.edit(item, fields)` takes an item from `sg.content.items`
and the same fields, with an item in place of the `effect_from` string. It
returns a handle whose `remove()` undoes the change:

```lua
sg.events.on("catalog_ready", function()
    local wildfire = sg.content.items.get("seed", "Wildfire")
    if wildfire then
        sg.register.edit(wildfire, { price = 150 })
    end
end)
```

When two mods change the same field of an item, the one that loads later wins,
and SGMod logs both names. Changes are undone when the mod unloads, and an
item's other fields stay as they were.

## Changing the game's enemies

A mod can change the stats the game gives each kind of enemy, such as its health
or speed. List the changes under `enemies` in `content.json`:

```json
{
  "enemies": [
    { "enemy": "BP_Commoner", "set": { "MaxHealth": 40, "MovementSpeed": 500 } }
  ]
}
```

`enemy` is the enemy's class, as in a drop. `set` holds the stats to change.
Their names are the fields of `FEnemyData` in `types/game/NinjaGarden.lua`, such
as `MaxHealth`, `MovementSpeed`, `MaxFatigue` and `BasePhysicalDamage`. Only
stats that are numbers can be changed.

Enemies that spawn after the change have the new stats. The game scales some of
them when it spawns an enemy, so a Commoner with `MaxHealth` 300 can spawn
with 270. The changes run on the host.

In Lua, `sg.enemies.edit(enemy, fields)` makes the same change and returns a
handle whose `remove()` undoes it, or nil and a reason.
`sg.enemies.stats(enemy, names)` reads stats:

```lua
sg.events.on("catalog_ready", function()
    local edit, err = sg.enemies.edit("BP_Commoner", { MaxHealth = 40 })
    if not edit then
        return mod.log:error("could not change the Commoner: %s", err)
    end
    local stats = sg.enemies.stats("BP_Commoner", { "MaxHealth" })
    mod.log:info("Commoners now have %d health", stats.MaxHealth)
end)
```

When two mods change the same stat of an enemy, the one that loads later wins,
and SGMod logs both names. Changes are undone when the mod unloads.

## Unlocks and drops

An unlock is something a player earns once and keeps, such as a hat they can
wear from then on. SGMod stores unlocks as progression tags in the player's
save, as the game does, and Steam Cloud syncs them. List your unlocks in
`content.json`:

```json
{
  "unlocks": ["ValiCirclet"],
  "drops": [
    {
      "enemy": "BP_BerserkerBoss",
      "chance": 0.1,
      "unlock": "ValiCirclet",
      "message": "Vali's Circlet"
    },
    {
      "enemy_tag": "Character.Type.Elite",
      "chance": 0.05,
      "item": "relic:Windform"
    }
  ]
}
```

Each unlock's tag is `Progression.Mod.<your mod>.<id>`. Like item tags, the game
learns them when it starts. `sgmod dev` and `sgmod install` write them before it
does.

A drop gives an enemy a chance to give an unlock or drop an item when it dies:

| Field       | Meaning                                                                       |
| ----------- | ----------------------------------------------------------------------------- |
| `enemy`     | The enemy's class, such as `BP_BerserkerBoss`. Subclasses count too.          |
| `enemy_tag` | A tag the enemy has, such as `Character.Type.Boss` or `Character.Type.Elite`. |
| `chance`    | From 0 to 1.                                                                  |
| `unlock`    | One of your unlocks, or any unlock's full tag.                                |
| `item`      | An item to drop as a pickup, as `<kind>:<id>`.                                |
| `message`   | Shown in the pickup list when the unlock is given.                            |

A drop needs `enemy`, `enemy_tag` or both, and `unlock`, `item` or both. Bosses
have no tag of their own, so name a boss by its class. Each player rolls for an
unlock separately, and a player who already has it doesn't roll. An item drops
once, as the game's own pickup. Drops run on the host.

In Lua, the same things are `sg.unlocks.declare(id)`, which returns the tag, and
`sg.register.drop(options)`, which takes the fields above. To check or give an
unlock yourself:

```lua
if not sg.unlocks.has("ValiCirclet") then
    sg.unlocks.grant("ValiCirclet")
end
```

Both take an optional `PlayerState` for another player, and a bare id means your
own mod's unlock. `sg.unlocks.grant` only works on the host and returns false
and a reason when it gives nothing.

To tell the player, pass a message. The game shows it in the pickup list on the
right of the screen, where its own rewards appear:

```lua
sg.unlocks.grant("ValiCirclet", nil, { message = "Vali's Circlet" })
```

### An unlock on the game's unlock screen

The game's unlock screen shows what a player unlocked, each on a card with the
item it unlocks. An unlock of yours appears there when you give it a `card`:

```json
{
  "unlocks": [{ "id": "Thorn", "card": "seed" }],
  "items": [
    {
      "id": "Thorn",
      "kind": "seed",
      "name": "Thorn Seed",
      "unlock": "Thorn",
      "effect": { "modifiers": [{ "attribute": "Luck", "add": 2 }] }
    }
  ]
}
```

`card` is one of the game's five cards: `seed`, `relic`, `calling`, `weapon` or
`class`. The card shows the item that needs the unlock, whatever that item's
kind. The unlock's tag is then under the game's family for that card, such as
`Progression.Item.Mod.<your mod>.Thorn`. In Lua the same thing is
`sg.unlocks.declare("Thorn", { card = "seed" })`.

Under the focused card, the screen shows one line. The game has a line for each
card: a seed gets "Will be available in future runs", and a calling gets "Now
selectable at the blacksmith". Give your unlock a `caption` to show a line of
your own:

```json
{
  "unlocks": [
    { "id": "Crown", "card": "seed", "caption": "Now worn from the wardrobe" }
  ]
}
```

In Lua, pass `caption` beside `card` to `sg.unlocks.declare`. A caption needs a
`card`.

Captions rely on SGMod's edited copy of the game's unlock screen. After a game
update, that copy is removed until an SGMod release has one for the new game
files. Your unlock then shows the card's usual line.

An unlock with no `card` isn't shown on that screen.

If the game starts while a mod's tag file is missing, it drops that mod's
unlocks from the save the next time it writes it. SGMod keeps its own record of
the unlocks it has given the local player, in `sgmod_unlocks.sav` next to the
game's saves, and gives them back once the tags are there again. Resetting
progression in the game clears the record too. `sg.unlocks.recorded()` lists it.

## A new deity

A deity is a statue to pray at and the blessings it offers. List yours in
`content.json`:

```json
{
  "deities": [
    {
      "id": "Storm",
      "name": "the Storm",
      "statue": "heretic",
      "icon": "/Game/Mods/MyMod/T_Storm.T_Storm",
      "blessings": ["Gale", "blessing:Burning"]
    }
  ],
  "items": [
    {
      "id": "Gale",
      "kind": "blessing",
      "name": "Gale",
      "deity": "Storm",
      "effect": { "modifiers": [{ "attribute": "CritChance", "add": 5 }] }
    }
  ]
}
```

| Field       | Meaning                                                                                                |
| ----------- | ------------------------------------------------------------------------------------------------------ |
| `id`        | A letter, then letters, digits and underscores, unique within your mod.                                |
| `name`      | Shown in the statue's prompt, after "profess your devotion to".                                        |
| `statue`    | The game deity whose statue it has: `dream`, `heretic`, `keeper`, `matriarch`, `reflection` or `tree`. |
| `blessings` | What the statue offers. An id is one of your blessings, and `"<kind>:<id>"` is any item.               |
| `prompt`    | The statue's whole prompt, if you want other words. Optional.                                          |
| `icon`      | The texture in the middle of the choice screen, by full path. Optional.                                |
| `symbol`    | The deity's `symbol` in `sg.content.deities`, a texture by full path. Optional.                        |
| `model`     | A static mesh for the statue, by full path, such as `/Game/Mods/MyMod/SM_Storm.SM_Storm`. Optional.    |

The game then treats the deity like its own. It picks it for statues after a
stage, and praying there shows the usual choice screen with your blessings. The
screen shows four of them. The deity's tag is `Gameplay.Prayer.<your mod>_<id>`,
and its id in `sg.content.deities` is `<your mod>_<id>`.

Without `icon`, the choice screen shows the icon of the statue's deity. The
Keeper has none. Without `symbol`, the deity has the symbol of the statue's
deity.

With `model`, the statue is your mesh, standing where the game's would. Make it
in centimetres with its base at the origin and its front along Y. The game's
statues are one to two metres tall. Their material is
`/Game/Props/M_Prop_Master`, with the textures `Base`, `Normal` and `ORM`, and
an instance of it with your own textures works for yours.

A blessing's `deity` says whose it is. A copy belongs to its source's deity
until you give it yours. The card and sound of your deity's blessings are those
of the statue's deity.

`examples/SGStormDeity` is a mod made this way.

In Lua, `sg.register.deity(options)` takes the same fields. It returns a handle
whose `remove()` takes the deity out again, or nil and a reason.

A prayer offers up to six blessings. The game keeps a deity's fifth blessing
locked until the player has killed a boss while holding one of that deity's
blessings, and its sixth until they have killed three. Your deity follows the
same rule, and SGMod keeps the count.

Deities rely on SGMod's edited copies of the game's prayer statue, choice screen
and blessing card. After a game update, those copies are removed until an SGMod
release has them for the new game files. Without the statue's copy SGMod doesn't
add your deity, and its log says so.

## Data for other mods

A mod can read its own section from other mods' `content.json` files. A
framework mod, such as a cosmetics mod, can then take data from mods that have
no Lua. The section goes under the framework mod's name, and the framework mod
must be in your manifest's `dependencies`:

```json
{
  "SGCosmeticsFramework": {
    "cosmetics": [{ "id": "ValiCirclet", "slot": "head" }]
  }
}
```

The framework mod reads every enabled mod's section, in load order:

```lua
for _, section in ipairs(sg.content.section("SGCosmeticsFramework")) do
    mod.log:info("%s has %d cosmetics", section.mod, #section.value.cosmetics)
end
```

`section.mod` is the mod's name and `section.folder` its folder under `Mods`.
SGMod doesn't check a section's contents. That's up to the mod that reads it.

## Meshes, textures and other assets

A mod can bring its own meshes, textures and physics assets. You make them in
Unreal Engine 5.8, the version the game uses, and `sgmod` packs them into paks
that the game loads when it starts.

On Windows, install Unreal Engine 5.8 from the Epic Games Launcher. On Linux,
build it from source. `sgmod` looks for it in the usual places. If yours is
somewhere else, pass `--engine <folder>` or set `UE_ROOT` to the folder that
contains `Engine`.

In your mod project, run:

```sh
sgmod unreal
```

This creates an Unreal project in `unreal/`. It's called `NinjaGarden`, like the
game's project, so your assets end up with paths the game understands. Open
`unreal/NinjaGarden.uproject` in the editor and put your assets in
`Content/Mods/<YourMod>/`. Only that folder goes into the pak.

You can use the game's own materials. Make a stand-in in your project with the
same name and folder as the game's material, and use that. For example, the
game's `MI_BerserkerBoss_Armor` lives in
`/Game/Characters/Enemies/Majin/BerserkerBoss/Materials/`, so you'd make a
material instance with that name in that folder. The stand-in stays out of the
pak, and in the game your mesh uses the real material.

When your assets are ready, run:

```sh
sgmod pak
```

This cooks `Content/Mods/<YourMod>/`, maps included, and writes the paks into
`paks/`. If something goes wrong, the logs are in `unreal/Saved/sgmod/`.
`sgmod dev` copies the paks into the game, and `sgmod package` puts them in your
release. The game only loads paks when it starts, so restart it after a pak
changes.

On Linux, the editor can't compile shaders for the game, which runs on Windows.
Meshes, textures and physics assets are fine, and so are material instances of
the game's materials. A new material has to be cooked on Windows.

An asset's path is its folder followed by its name twice, with a dot between
them, such as `/Game/Mods/MyHat/SM_Hat.SM_Hat`. `sg.assets.load(path)` loads it.

To put a mesh on the player, use `sg.player.attach`:

```lua
local hat = sg.player.attach("/Game/Mods/MyHat/SK_Hat.SK_Hat", {
    bone = "head",
    physics = true,
})
```

The mesh appears on the player and comes back on every new map, until you call
`hat:remove()` or your mod unloads. Model it on the game's character in its
reference pose, and put its origin at the bone's rest position. It then sits on
the player where you modelled it. To adjust it, pass an `offset` with a
`location` in cm, a `rotation` in degrees or a `scale`.

`sg.player.bones` lists the character's bones. Bone names ignore case. Without a
`bone`, the mesh follows the character's origin, which is at its feet.

With `physics = true`, a skeletal mesh's physics asset is simulated, so chains
or tassels swing as the player moves. Bodies marked kinematic in the physics
asset stay fixed to the bone, which is how you hold the rest of the mesh in
place. To build a physics asset with springs that pull each joint back to rest,
call `unreal.SGModKitLibrary.create_physics_asset` from a Python script in the
editor.

If the mesh can't be attached, `hat.reason` says why and your mod's log has a
warning. `hat.component` is the mesh's component while it's on the player.

To put a mesh on another player in an online game, pass their `PlayerState` as
`player`. SGMod then follows that player's character from map to map, just as it
does yours.

For anything else, such as an enemy, use `sg.attach`:

```lua
sg.attach(enemy, "/Game/Mods/MyHat/SM_Hat.SM_Hat", { bone = "head" })
```

It takes the same options as `sg.player.attach` (except `player`), attaches to
the actor's mesh, and is gone when the actor is.

## Items, effects and Blueprints of your own

Your Unreal project has stand-ins for the game's C++ classes. `sgmod unreal`
writes them into `unreal/Source/`, with the same names and properties as the
real ones. You can make an asset of a game class, or a Blueprint with a game
class as its parent, and in the game it works as the real class. The stand-ins
never go into your pak.

### An item with its own effect

An item is an `NG_ItemAsset`. Its effect is a gameplay effect Blueprint.

1. In `Content/Mods/<YourMod>/`, make a Blueprint whose parent is
   `NG_Item_GameplayEffect`, such as `GE_Ember`. Give it modifiers. For example,
   add 3 to the `Swiftness` attribute of `NG_PlayerAttributeSet`, which the game
   shows as Dexterity.
2. Make a data asset of the class `NG_ItemAsset`, such as `Item_Ember`. Set its
   name, description, rarity, price and deity, and set its `GameplayEffect` to
   your Blueprint.
3. Run `sgmod pak`.
4. List the item in `content.json` with its kind and its path:

```json
{
  "items": [
    {
      "id": "Ember",
      "kind": "seed",
      "asset": "/Game/Mods/MyMod/Item_Ember.Item_Ember"
    }
  ]
}
```

SGMod adds it to the game like any other new item, and gives it the tag
`Item.<Family>.<YourMod>_<id>`. You don't need to set the item's tag in the
editor. An item with an `asset` takes its name, price and the rest from the
asset, so those fields aren't allowed beside it.

`examples/SGFusedRoot` is a mod made this way, with the script that built its
assets.

In Lua, pass the same fields to `sg.register.item`:
`sg.register.item({ id = "Ember", kind = "seed", asset = path })`.

`types/game/NinjaGarden.lua` lists the properties of `UNG_ItemAsset` and the
other classes.

### A curse

A curse is an `NG_CurseAsset`. What it does is in its card, a Blueprint whose
parent is `NG_CorruptionCard`.

1. In `Content/Mods/<YourMod>/`, make a Blueprint with the parent
   `NG_CorruptionCard`, such as `CC_Frost`. The game calls its events while the
   curse is active, among them `OnLevelStarted`, `OnNPCSpawned`, `OnNPCDeath`,
   `OnPlayerAdded` and `OnRemoved`.
2. Make a data asset of the class `NG_CurseAsset`, such as `CA_Frost`. Set its
   name, description and icon, and set `Class` to your card. `Weight` and
   `Conditions` decide when the game picks it. The conditions are the number of
   players, the stage of the run, and tags.
3. Run `sgmod pak`.
4. List the curse in `content.json`:

```json
{
  "curses": [{ "asset": "/Game/Mods/MyMod/CA_Frost.CA_Frost" }]
}
```

SGMod adds it to the curses the game rolls from when a run starts. In Lua,
`sg.register.curse(path)` does the same and returns a handle whose `remove()`
takes the curse out again, or nil and a reason. Curses are added on the host.

The card's behaviour can be in the card's event graph or in Lua. For Lua, give
the card an event node for each event you want and leave it empty. Then hook the
event by the card's path:

```lua
local CARD = "/Game/Mods/MyMod/CC_Frost.CC_Frost_C"

sg.hooks.blueprint(CARD .. ":OnNPCDeath", {
    after = function(card, enemy)
        mod.log:info("%s died under the curse", tostring(enemy:get():GetFullName()))
    end,
})
```

A script can add the event nodes with
`unreal.SGModKitLibrary.add_event(blueprint, "OnNPCDeath")`.

### An encounter between stages

After each stage of a run, the game sends the players to a room with an
encounter, such as a shrine or the blacksmith. A mod can add encounters for the
game to pick from. List them in `content.json`:

```json
{
  "encounters": [
    { "id": "Shrine", "room": "/Game/Mods/MyMod/L_Shrine.L_Shrine" },
    {
      "id": "Altar",
      "actor": "/Game/Mods/MyMod/BP_Altar.BP_Altar_C",
      "weight": 2
    }
  ]
}
```

| Field    | Meaning                                                                    |
| -------- | -------------------------------------------------------------------------- |
| `id`     | Letters, digits and underscores, unique within your mod.                   |
| `room`   | A map in your pak. The game loads it as the room.                          |
| `actor`  | An actor Blueprint class. The game spawns it at the room's encounter spot. |
| `weight` | How often the game picks the encounter. The game's own are mostly 1.       |

An encounter needs `room`, `actor` or both. With only an `actor`, the game uses
its usual room for that part of the run. A room needs two things from you:

- `PlayerStart` actors, for the players to appear at.
- An `NG_PortalSpawner` actor where the exit should be. Add one entry to its
  `Portals`, with `Class` set to
  `/Game/Blueprints/Portal/BP_Portal_EndOfLevel.BP_Portal_EndOfLevel_C` and
  `UseActorTransform` on. The game then puts its usual portal there, and the
  players leave through it.

In Lua, `sg.register.encounter(options)` takes the same fields and returns a
handle whose `remove()` takes the encounter out again. Encounters are added on
the host.

### A Blueprint based on one of the game's Blueprints

The game's Blueprints aren't in your project, so a Blueprint that uses one as
its parent needs a stand-in for it. Name the game's Blueprint and `sgmod` makes
the stand-in:

```sh
sgmod unreal --standin BP_Interactable_Base
```

The stand-in is a Blueprint in your project with the game's name and folder. It
has the game's parent class, components and variables in the order the game
stores them, and `sgmod` checks that order before it saves. A Blueprint in
`Content/Mods/<YourMod>/` with the stand-in as its parent has the game's
Blueprint as its parent in the game. A stand-in never goes into your pak.

A stand-in has no functions and no interfaces. To override one of the game
Blueprint's functions in yours, first give the stand-in that function, with the
same inputs and outputs, or the interface it comes from. The game's interactable
`BP_Interactable_Base` has the interface `NG_Interactable_Actor`. With that
interface added to its stand-in, your interactable can override
`GetInteractionInfo` to set its own prompt.

Seven of the game's Blueprints use structs that are the game's own assets, and
`sgmod unreal --standin` says so for those. In the editor's Python console,
`unreal.SGModKitLibrary.make_stand_in("BP_Interactable_Base")` does what the
command does.

### Keeping the stand-ins current

A new SGMod release can carry stand-ins for a newer game version. `sgmod pak`
tells you when your project's are out of date. Run:

```sh
sgmod unreal --update
```

This replaces `unreal/Source/` and the kit's plugin, and leaves your assets
alone.

### An edited copy of one of the game's Blueprints

A pak in `paks/` can hold an edited copy of a game Blueprint, which the game
loads in place of its own. List each one in `manifest.json`:

```json
{
  "overrides": [
    {
      "asset": "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue",
      "pak": "MyMod_Statue_P",
      "game_build": "1.0.16307",
      "game_files_sha256": "3d28321cdeda5bfc1ab6282677a2c0f80fe9091fb426f6e98066bee35d29926f"
    }
  ]
}
```

| Field               | What it holds                                                    |
| ------------------- | ---------------------------------------------------------------- |
| `asset`             | The game asset the copy replaces                                 |
| `pak`               | The name of its files in `paks/`, without an extension           |
| `game_build`        | The game version the copy was made from, shown in messages       |
| `game_files_sha256` | The sha256 of the game's `NinjaGarden-Windows.utoc` at that time |

A copy made from older game files can break the game, so `sgmod install` and
`sgmod dev` leave a copy out when the game's files have changed since, and say
so. The rest of the mod is installed. After a game update, the manager and every
`sgmod` command remove the copies that no longer match. Only one installed mod
can replace an asset, and installing a second one that replaces it fails.

## Screens of your own

A mod can open a screen built from the game's own widgets, so it looks like the
game's menus. The screen is a widget Blueprint in your Unreal project (see
"Meshes, textures and other assets" above), and your Lua opens it and hears its
buttons.

1. Run `sgmod unreal --standin W_MenuButton_Base`. It puts a stand-in for the
   game's menu button in your project. Other widgets of the game work the same
   way, such as `W_BlurOverlay`.
2. In `Content/Mods/<YourMod>/`, make a widget Blueprint whose parent is
   `W_MenuButton_Base`, such as `W_MyButton`, and add the event On Clicked to
   its graph. The event can be empty. UE4SS hears a click only where a Blueprint
   handles it, and the game's own button doesn't.
3. Make a widget Blueprint whose parent is `NG_CommonActivatableWidget`, such as
   `W_Picker`. Lay it out with your buttons. A button's label is its
   `ButtonText`, with `Override Button Text` ticked. In the screen's class
   defaults, set `InputConfig` to `Menu`, `GameMouseCaptureMode` to `No Capture`
   and tick `Is Back Handler`. The game's own menus have these. They give the
   screen the cursor and let the back input close it.
4. Override the function Get Desired Focus Target and return the widget a
   controller starts on. Without it a controller can't move around the screen.
5. Run `sgmod pak`.

```lua
local screen = assert(sg.ui.push("/Game/Mods/MyMod/W_Picker.W_Picker_C"))
assert(sg.ui.on_click(screen.Option1, function()
    mod.log:info("the player chose the first option")
    sg.ui.close(screen)
end))
```

`sg.ui.push` opens the screen on the player's menu layer, as the game opens its
own, and returns its widget, or nil and a reason. Each widget you ticked as a
variable is a field of it, such as `screen.Option1`. `sg.ui.on_click` returns a
handle whose `remove()` stops the calls, or nil and a reason when the button's
Blueprint has no click event. `sg.ui.close` closes the screen.

`sg.ui.on(widget, "BP_OnHovered", fn)` hears any other event of a widget in the
same way, such as a button's `BP_OnHovered`, `BP_OnUnhovered`,
`BP_OnFocusReceived` and `BP_OnFocusLost`, to show which button a mouse or
controller is on. The widget's Blueprint needs that event in its graph too.

For a list whose length you don't know ahead of time, make a widget Blueprint
for one row and add rows to a panel of the screen:

```lua
local row = assert(sg.ui.create("/Game/Mods/MyMod/W_Row.W_Row_C"))
screen.Rows:AddChild(row)
```

The game keeps a closed screen and hands it back the next time you open it, so
call `screen.Rows:ClearChildren()` before you fill it. Set a row button's label
with `row.Button:UpdateButtonText(FText("Dream"))` after the row is added.

When the widget a controller starts on is one of those rows, return a widget
variable from Get Desired Focus Target and set it once the rows are added:
`screen.FocusTarget = row`.

A script that builds the screen in the editor has the kit's
`unreal.SGModKitLibrary.add_event(blueprint, "BP_OnClicked")` for the events and
`set_focus_target(blueprint, "FocusTarget")` for the focus function.

The game's screens are drawn from its own textures, such as the frame and
backdrop of the callings screen. To use one, put a texture or material of any
content at the same path in your project and point your widget at it. It is not
packed, and the game's is drawn in its place.

To open a screen when the player takes an item, such as a calling in the hub or
a blessing at a statue, open it from `item_equipped`.

## Characters and objects to interact with

`sg.interactable.spawn` puts something on a map that the player can walk up to
and use, such as a character who sells hats. It is the game's own interactable,
so the game shows its usual prompt and handles the key, the range and which way
the player faces:

```lua
sg.interactable.spawn({
    map = "L_Hub",
    location = { X = 1200, Y = -340, Z = 20 },
    yaw = 180,
    mesh = "/Game/Mods/MyMod/SK_Tailor.SK_Tailor",
    animation = "/Game/Mods/MyMod/A_Tailor_Idle.A_Tailor_Idle",
    text = "Change cosmetics",
    on_interact = function(pawn)
        mod.log:info("%s wants a new hat", tostring(pawn:GetFullName()))
    end,
})
```

| Option        | Meaning                                               |
| ------------- | ----------------------------------------------------- |
| `map`         | The map's name, such as `"L_Hub"`.                    |
| `location`    | Where its feet go, in cm, as `X`, `Y` and `Z`.        |
| `yaw`         | Which way it faces, in degrees.                       |
| `mesh`        | A static or skeletal mesh, from the game or your pak. |
| `animation`   | An animation to loop on a skeletal mesh.              |
| `text`        | The prompt next to the interact key.                  |
| `description` | A second line under the prompt.                       |
| `on_interact` | Runs with the pawn of the player who used it.         |

To use a Blueprint of your own, pass `class` in place of `mesh`, `animation`,
`text` and `description`. The Blueprint must have the game's interactable as its
parent. See "A Blueprint based on one of the game's Blueprints" above. Its looks
and its prompt then come from the Blueprint:

```lua
sg.interactable.spawn({
    map = "L_Hub",
    location = { X = 1200, Y = -340, Z = 20 },
    class = "/Game/Mods/MyMod/BP_Tailor.BP_Tailor_C",
    on_interact = function(pawn)
        mod.log:info("%s wants a new hat", tostring(pawn:GetFullName()))
    end,
})
```

`on_interact` is optional with a `class`. It doesn't run if your Blueprint
replaces `PostInteract`.

It is placed again each time the map loads. `remove()` on the returned handle
takes it away, and so does unloading your mod. To find a location, stand where
you want it and log `sg.player.controller().Pawn:K2_GetActorLocation()`. That is
the middle of the player's body, so take about 90 off `Z` for the feet.

## Changing what the game offers

A rule changes an offer the game is about to make. `sg.offers.rule` takes the
kind of offer and a function. The function gets the offer and changes its
`items` in place. It can remove items, reorder them or put others in:

```lua
-- A chest offers two seeds at most.
sg.offers.rule("seed_chest", function(offer)
    while #offer.items > 2 do
        table.remove(offer.items)
    end
end)
```

| Kind               | The offer                                        | `offer.source`     |
| ------------------ | ------------------------------------------------ | ------------------ |
| `seed_chest`       | The seeds a chest draws from when it is opened   | The chest          |
| `prayer_statues`   | The deities a set of prayer statues picks from   | The statue group   |
| `blessing_choices` | The blessings a statue offers a player who prays | The prayer ability |
| `shop`             | What a shop sells a player                       | The shop           |

For `seed_chest`, `offer.items` holds items like those from `sg.content.items`,
and `offer.count` is how many of them the chest shows. The game sets it to 3, or
to 1 under Father's Favor. A chest with more items than `count` shows a random
few of them. To put another item in, add one from the catalog.

Change `count` by adding to it or taking from it. Several mods and the game's
own blessings then add up, in any order:

```lua
-- Seed chests show two more seeds.
sg.offers.rule("seed_chest", function(offer)
    offer.count = offer.count + 2
end)
```

A count below 1 becomes 1. When a rule raises `count` past the number of items,
SGMod has the game roll that many seeds and runs the rules once more on the new
list, holding `count`. The seed menu has room for six cards.

`offer.picks` is how many of those seeds the player may take, 1 in the game.
With more, the menu stays open after a pick and shows the seeds that are left.
The chest is used up after the last pick or when its last seed is taken. A
reroll after a pick deals as many new seeds as were left, and your rule sees
that number as `offer.count`:

```lua
-- Seed chests give one more pick.
sg.offers.rule("seed_chest", function(offer)
    offer.picks = offer.picks + 1
end)
```

`offer.upgrades` is true for a chest that offers upgrades of seeds the player
has. A rule can treat the two kinds of chest apart:

```lua
-- Upgrade chests give 2 picks. Other chests show 5 seeds.
sg.offers.rule("seed_chest", function(offer)
    if offer.upgrades then
        offer.picks = offer.picks + 1
    else
        offer.count = offer.count + 2
    end
end)
```

An upgrade chest opened by a player with no seeds acts as a plain chest, and
`upgrades` is false for it.

A rule can belong to an item. With `has`, it runs only for a player who has that
item, which is how the game's own blessings work: By Ancient Decree changes the
chests of the player who holds it.

```lua
-- A player with Indecisive sees two more seeds in their chests.
sg.offers.rule("seed_chest", function(offer)
    offer.count = offer.count + 2
end, { has = "blessing:MyMod_Indecisive" })
```

`offer.player` is the state of the player the offer is for, and
`sg.player.has(item, offer.player)` asks the same question inside a rule.

With the game's By Ancient Decree, which takes 2 from the count, that player's
chests show 3.

`offer.deities` limits the deities a chest's seeds come from. SGMod drops the
seeds of other deities and has the game roll for each one again until it gives a
seed of a deity you allow:

```lua
sg.offers.rule("seed_chest", function(offer)
    offer.deities = {
        sg.content.deities.by_id("dream"),
        sg.content.deities.by_id("heretic"),
        sg.content.deities.by_id("tree"),
    }
end)
```

A rule that finds `offer.deities` already set by another mod should take deities
out of it, not replace it.

More than one pick needs the edited seed chest in SGMod's own game files. On a
game without it, SGMod logs a warning and the chest gives one pick.

For `prayer_statues`, `offer.items` holds deities like those from
`sg.content.deities`, and `offer.count` is how many statues the set has, 1 or 2.
The rule runs when the set is created:

```lua
-- Statues only offer three deities, one statue at a time.
local KEPT = { heretic = true, tree = true, matriarch = true }

sg.offers.rule("prayer_statues", function(offer)
    for index = #offer.items, 1, -1 do
        if not KEPT[offer.items[index].id] then
            table.remove(offer.items, index)
        end
    end
    offer.count = 1
end)
```

When a rule changes the deities, SGMod picks each statue's deity at random from
the ones left. The game's own pick, which avoids deities the players have just
used, no longer applies to that set.

For `blessing_choices`, `offer.items` holds the blessings the statue offers and
`offer.deity` is the statue's deity. The game's choice screen has six places. It
keeps the fifth and sixth locked until the player has prayed to that deity
enough, and for a mod's deity they stay locked:

```lua
-- The Heretic also offers Daydreams, one of the Dream Thing's blessings.
sg.offers.rule("blessing_choices", function(offer)
    if offer.deity.id == "heretic" then
        table.insert(offer.items, 1, sg.content.items.get("blessing", "ChanceHoT"))
    end
end)
```

For `shop`, each entry of `offer.items` has an `item`, the `level` it is sold at
and its `cost` in blood. The shop rolls three seeds and three relics, each at a
random discount. The rule runs when the shop appears and after each reroll:

```lua
-- Shops sell everything at half price, and a Warcry relic for 50 blood.
sg.offers.rule("shop", function(offer)
    for _, entry in ipairs(offer.items) do
        entry.cost = entry.cost // 2
    end
    local warcry = sg.content.items.get("relic", "Warcry")
    if warcry then
        offer.items[#offer.items + 1] = { item = warcry, cost = 50 }
    end
end)
```

A new entry without `level` is sold at level 1, and without `cost` at the item's
price. Each player's game rolls its own stock.

Each player's game makes its own offers, so a rule runs in the game of the
player the offer is for, and each player needs the mod. A mod's rules run from
the lowest `priority` to the highest. Pass it as `{ priority = 10 }` in a third
argument. The default is 0. When several mods have rules for the same offer,
each mod's rules run on what the mods before it left, in the order the mods
load. `remove()` on the returned handle stops a rule.

## Hooks

A hook runs your code whenever one of the game's functions runs:

```lua
sg.hooks.native("NG_PlayerState:EquipItem", {
    after = function(context, item, level)
        local entry = sg.content.items.from_object(item:get())
        mod.log:info("EquipItem gave %s at level %d", entry and entry.name or "?", level:get())
    end,
})
```

Your function receives the object the function was called on, then the
function's arguments, each wrapped by UE4SS: call `:get()` to read the value.

`sg.hooks.native` hooks the game's C++ functions and `sg.hooks.blueprint` hooks
functions written in the game's Blueprint scripts. Blueprint hooks can only run
after the function:

```lua
sg.hooks.blueprint("BP_SeedChoice_Base_C:GenerateLootList", {
    after = function(context)
        local chest = context:get()
        mod.log:info("a chest rolled %d items", chest.LootList:GetArrayNum())
    end,
})
```

Name a function by its class and its own name, such as
`"NG_PlayerState:EquipItem"` or `"BP_SeedChoice_Base_C:GenerateLootList"`. Your
editor suggests every one of the game's functions as you type, and the game's
types show what each class has. A name the game doesn't have is an error at the
call. Functions outside the game's own code, such as the engine's, take a full
path: `"/Script/Engine.Actor:K2_DestroyActor"`.

If your function returns a value, it replaces the hooked function's result. When
a hook changes results like this, pass `mutates = true`. SGMod then makes sure
only one mod changes a given function. A second mod that tries gets an inactive
hook, and the log names the mod that already holds it. Check the handle to find
out:

```lua
local hook = sg.hooks.native("NG_ItemBlueprintFunctionLibrary:GetRandomItem", {
    after = function(context, result)
        -- return a different item here to replace the game's choice
    end,
    mutates = true,
})
if not hook.active then
    mod.log:warn("another mod already changes random items: %s", hook.reason)
end
```

- For functions that belong to no object, such as `GetRandomItem`, UE4SS passes
  the function's return value as the second argument, right after the object.
- A hook on a function the game hasn't loaded yet starts working as soon as the
  game loads it.
- Blueprint hooks only see calls made from Blueprint code. Calls from C++ don't
  reach them.
- Hooking a function that takes a player's network id (`FUniqueNetIdRepl`), such
  as `BP_PlayerController_C:Server_OnSeedSelected`, crashed the game. Use an
  event or another function instead. Taking a seed fires `item_equipped`.

## Other tools

- `sg.timer.after(ms, fn)` and `sg.timer.every(ms, fn)` run code later or
  repeatedly. `sg.timer.after_frames(n, fn)` and `sg.timer.every_frames(n, fn)`
  count frames instead. To wait for something in the game, prefer an event or a
  hook over checking on a timer.
- `sg.input.bind("F7", fn)` runs `fn` when a key is pressed. Pass `{ "ctrl" }`,
  `{ "shift" }` or `{ "alt" }` as a third argument for key combinations.
- `sg.on_construct(class, fn)` runs `fn` each time the game creates an object of
  a class, such as `"NG_PlayerState"`, before the object is set up. Changes you
  make to it there are still in place when the game sets it up.
- `sg.find.first(class)` and `sg.find.all(class)` find live objects by class
  name. `find.all` is slow, so avoid it in code that runs every frame.
- `sg.assets.load(path)` loads an asset, such as a texture, from the game or
  from a mod's pak. `sg.assets.find(path)` returns it only if it's already
  loaded.
- `sg.on_unload(fn)` runs `fn` when your mod is reloaded or switched off. Use it
  to undo changes your mod made to the game.

Here are several of them together:

```lua
sg.timer.after(5000, function()
    panel:set_visible(false)
end)

sg.input.bind("D", function()
    mod.log:info("debug key pressed")
end, { "ctrl", "shift" })

sg.on_construct("NG_PlayerState", function(state)
    mod.log:debug("player state created: %s", state:GetFullName())
end)

local chests = sg.find.all("BP_SeedChoice_Base_C")
mod.log:info("%d seed chests on this map", #chests)

local symbol = sg.assets.load(sg.content.deities.by_id("matriarch").symbol)

sg.on_unload(function()
    panel:remove()
end)
```

Everything that returns a handle (events, hooks, timers, key binds) gives you
`handle.active`, `handle.reason` (why it isn't active, if it isn't) and
`handle:remove()`. Calling a function with the wrong kind of argument raises an
error at the call.

## Using UE4SS directly

You can use UE4SS's own functions alongside SGMod. See the
[UE4SS Lua documentation](https://docs.ue4ss.com/lua-api.html). The game's
objects that SGMod hands you, such as `item.object` or `event.chest`, work with
UE4SS like any other.

Two mistakes crash the game outright, and `pcall` can't catch them:

- Passing an object from a hook or an array to a function that expects a struct.
  Build a plain Lua table with the struct's fields instead, such as this
  gameplay tag:

  ```lua
  local tag = { TagName = FName("Item.Seed.KillHeal") }
  ```

- Hooking functions from `KismetArrayLibrary`. SGMod refuses to, but plain UE4SS
  doesn't.

Arrays returned by function calls hold wrappers, so call `:get()` on each
element. Arrays read from an object's properties hold the objects directly.

## When the game updates

A game update can rename or move things SGMod relies on. When that happens,
parts of SGMod may stop working until a new SGMod release supports the new game
version. Blueprint hooks are the most likely to break, which would stop events
such as `loot_list_generated` and `statue_setup` from firing. Your mod's log and
the UE4SS log show what failed.
