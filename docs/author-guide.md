# Writing an SGMod mod

## A first mod

A mod is a folder under `ue4ss/Mods` with `scripts/main.lua`:

```lua
local sg = require("sgmod")
local mod = sg.mod({ config = { key = "F7" } })

local panel = sg.ui.panel({ anchor = "top_right" })

local function show_build()
    local lines = { "Build" }
    for _, item in ipairs(sg.player.equipped_items()) do
        lines[#lines + 1] = item.name
    end
    panel:set_lines(lines)
end

sg.events.on("catalog_ready", show_build)
sg.events.on("item_equipped", show_build)
sg.input.bind(mod.config.key, function()
    panel:toggle()
end)
```

Put it in this repo under `examples/` or `mods/` and run `just install <Name>`,
or copy the folder into `ue4ss/Mods` yourself and add `<Name> : 1` to
`mods.txt` above the `Keybinds` line.

## Editor setup

Open the repo in an editor with lua-language-server. `just types` launches the
game once with no window and generates the game's classes into `types/game`;
run it after setup and after each game update. Mods that only use SGMod's API
work without it.

## The mod context

`sg.mod(options)` returns the calling mod's context, found from the script's
folder:

- `log`: `debug`, `info`, `warn`, `error` with `string.format` patterns, written
  to the console and `<Name>.log`. `config.log_level` sets the level.
- `config`: the defaults passed to the first `sg.mod()` call, overridden by the
  mod's `config.lua` (a file returning a table).
- `state` and `save_state()`: a table saved to `state.lua`. Saving writes
  `state.lua.tmp` and then replaces `state.lua`; if the game stops between the
  two, the next load reads the `.tmp` file.
- `paths`: the mod's folder, log and state paths.
- `disable(reason)`: logs the reason and uninstalls the mod.

## Game knowledge

- `sg.content.items`: every item in the game, built from the game's item list
  once the local player exists. `get(kind, id)`, `by_tag`, `by_path`,
  `from_object`, `of_kind`, `all`, `dump`. Kinds: `seed`, `blessing`,
  `ability_upgrade`, `utility`, `mushroom`, `weed` (attribute items), `weapon`,
  `class`. An entry has `id`, `kind`, `tag`, `name`, `description`, `deity`,
  `deity_tag`, `rarity`, `price`, `path` and `object`, the game's asset.
- `sg.content.deities`: the seven deities with `id`, `name`, `tag`, `symbol` and
  `blessing_icon`; `blessings(id)` lists a deity's blessings.
- `sg.player`: `controller()`, `state()`, `is_host()`, `map()`,
  `equipped_items()`, `equipped_objects()`. Nil or empty before the player
  exists. The hub has a player; boot and map transitions do not.
- `sg.game.paths`: the game's classes, functions, objects and map names SGMod
  uses, regenerated for each game build.
- `sg.ui.panel(options)`: a text panel on the HUD with `set_lines`,
  `set_visible`, `toggle` and `remove`. It reattaches when the HUD is recreated.

## Events

`sg.events.on(name, fn)` calls `fn(fields)` each time the event fires and
returns a handle. Events report; they never change outcomes.

| Event                      | Fires when                                     | Fields                                                  |
| -------------------------- | ---------------------------------------------- | ------------------------------------------------------- |
| `map_loaded`               | the local pawn is in a newly loaded map        | `map`, `pawn`                                           |
| `level_shown`              | a run level was streamed in, player placed     | `game_state`                                            |
| `hud_ready`                | the HUD appeared or was recreated              | `root`                                                  |
| `catalog_ready`            | the item catalog was built                     | `items`                                                 |
| `item_equipped`            | a player was granted an item                   | `player_state`, `object`, `item`, `level`, `is_local`   |
| `loot_list_generated`      | a seed chest picked its offer (host only)      | `chest`, `objects`, `items`                             |
| `statue_group_constructed` | a prayer statue pair exists, before setup      | `group`                                                 |
| `statue_setup`             | one statue received its deity (twice per pair) | `group`, `statue`, `deity_tag`, `deity`                 |

- `map_loaded`, `hud_ready` and `catalog_ready` fire at once for handlers that
  subscribe later.
- `hud_ready` fires once per session: the game keeps its HUD across maps.
- A run is one map, `L_MasterLevel`. Each stage (rooms ending in a boss) and the
  room between stages is a streamed level: `level_shown` fires for each, after
  the player is placed. Rooms inside a stage are not separate loads.
  `map_loaded` fires before the game moves the pawn to its start.
- Events built on Blueprint hooks (`statue_setup`, `loot_list_generated`) need
  the Blueprint-hook signature; without it `on` returns an inactive handle with
  the reason.
- Event names follow the game's function names in snake case, past tense for
  finished steps: `GenerateLootList` becomes `loot_list_generated`.

## New items

```lua
sg.events.on("catalog_ready", function()
    local seed, err = sg.register.clone(sg.content.items.get("seed", "HealStatBuff"), {
        id = "Quickening",
        name = "Quickening",
        description = "Gain 1 Dexterity.",
        rarity = "rare",
        effect_from = sg.content.items.get("weed", "Swiftness"),
    })
    if seed then
        local ok, register_error = sg.register.item(seed)
    end
end)
```

- `sg.register.clone(source, options)` copies an existing item and sets `name`,
  `description`, `rarity`, `price` and `effect_from` (an item whose gameplay
  effect the copy applies). New effect values, meshes and abilities are not
  possible this way.
- `sg.register.item(clone)` adds it to the game's item pool under the tag
  `Item.<Family>.<Mod>_<id>`. The game then offers it like its own items, by
  rarity, deity and what the player owns. Its catalog id is `<Mod>_<id>`; other
  mods find it with `sg.content.items.get(kind, "<Mod>_<id>")`.
- The game registers item tags at startup from `NinjaGarden/Config/Tags`. SGMod
  writes a new tag to `SGMod_<Mod>.ini` there and logs a warning; until the game
  restarts once, owning the item does not stop the game offering it.
- Registered items exist while the game runs and leave the pool when the mod
  unloads. The game has no run saves to carry them.
- `just uninstall <Name>` removes the tag file. Deleting a mod folder by hand
  leaves the file; the unused tag is harmless.

## Hooks and other wrappers

- `sg.hooks.native(path, { before, after, mutates })` and
  `sg.hooks.blueprint(path, { after, mutates })` hook a function by its full
  path. A non-nil return from a callback overrides the result. Set
  `mutates = true` when a callback changes the result or state the function
  produced: SGMod refuses a second mod's mutating hook on the same function,
  naming the holder.
- Blueprint hooks run after the function only, and only for calls through the
  Blueprint interpreter.
- A hook on a function that is not loaded yet registers when the first object
  of its owning class is constructed, before that object's `BeginPlay`.
- For static functions such as `GetRandomItem`, UE4SS passes the return value
  second, right after the object.
- `sg.on_construct(class_path, fn)` runs at construction, before the object is
  initialized or placed; property writes there survive into its setup.
- `sg.timer.after(ms, fn)`, `every(ms, fn)`, `after_frames(n, fn)`,
  `every_frames(n, fn)`. Prefer events, hooks and frames over millisecond
  polling for game state.
- `sg.input.bind("F7", fn, { "ctrl" })` runs `fn` on the game thread, up to a
  frame after the key press.
- `sg.find.first(class)`, `sg.find.all(class)`, `sg.assets.load(path)`,
  `sg.assets.find(path)`.
- `sg.on_unload(fn)` runs cleanup when the mod unloads. Do not assign
  `ModRef.OnUnload` directly.
- Every handle has `active`, `reason` and `remove()`. Wrong argument types raise
  an error at the call; missing capabilities return an inactive handle.

## Errors

SGMod calls mod code under a guard: an error is logged to the mod's log with a
traceback, repeats are summarized every 10 seconds, and the game keeps running.

## Working with game objects

Fields such as `item.object`, `fields.chest` or `sg.player.state()` are the
game's own objects; read and call them as UE4SS documents. Rules that crash the
game:

- Never pass a hook parameter, array element or other userdata to a struct
  parameter; pass a plain Lua table. `pcall` cannot catch the crash.
- Never hook `KismetArrayLibrary` functions; SGMod refuses them.
- `StaticFindObject` only finds loaded assets; use `sg.assets.load`.

Arrays returned by a function call hold parameter wrappers that need `:get()`;
arrays read from a property hold objects directly.

## Game updates

After a game update the installer leaves the Blueprint-hook signature in place
and warns that it is untested on the new build; Blueprint hooks may fail until
SGMod ships an updated signature. The installer swaps each folder in whole, but
not the install as a whole: if it is interrupted, run it again.

## Everything else

Dumps, console commands, mod management, custom properties and anything else
not listed here are plain UE4SS: see the
[UE4SS documentation](https://docs.ue4ss.com/).
