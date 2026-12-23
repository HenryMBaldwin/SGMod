--- Game events built on hooks, construction callbacks and timers. Handlers receive a table of fields; treat it as read-only.

local arguments = require("sgmod.core.arguments")
local deities = require("sgmod.content.deities")
local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local report = require("sgmod.core.report")
local util = require("sgmod.core.util")

local Events = {}

-- ENG_DeathState's value for a character that has started to die.
local DEATH_DYING = 2

--- Frames a newly constructed HUD widget has to reach the viewport before it is ignored.
Events.HUD_WAIT_FRAMES = 600

--- Frames a newly constructed game state has for the local pawn to appear in its world before it is ignored.
Events.MAP_WAIT_FRAMES = 600

---@alias SG.EventName
---| "catalog_ready" SGMod has read the game's items.
---| "hud_ready" The HUD appears.
---| "map_loaded" A new map has loaded and the player is in it.
---| "level_shown" A new stage of a run has loaded and the player is placed.
---| "item_equipped" A player gets an item.
---| "enemy_died" An enemy starts to die.
---| "progression_tag_added" A player gains a progression tag, such as an unlock; host only.
---| "loot_list_generated" A seed chest decides what to offer, on the game of the player who opens it.
---| "statue_group_constructed" A pair of prayer statues is created.
---| "statue_setup" One prayer statue is given its deity.

---@class SG.CatalogReadyEvent
---@field items SG.Item[]

---@class SG.HudReadyEvent
---@field root any The HUD's root widget.

---@class SG.MapLoadedEvent
---@field map string? The map's name, such as "L_Hub".
---@field pawn any The local player's pawn.

---@class SG.LevelShownEvent
---@field game_state any

---@class SG.ItemEquippedEvent
---@field item SG.Item? Nil when the item is not in the catalog.
---@field object any The game's item asset.
---@field level integer
---@field is_local boolean Whether the item went to this machine's player.
---@field player_state any The receiving player's state.

---@class SG.EnemyDiedEvent
---@field enemy any The enemy's actor, still in the world.
---@field is_boss boolean Whether it owns the tag Character.Type.Boss.
---@field players any[] The states of the players who damaged it, whom the game credits with the kill.

---@class SG.ProgressionTagAddedEvent
---@field tag string Such as "Progression.Item.Wildfire" or a mod's "Progression.Mod.<Mod>.<id>".
---@field count integer How many the game adds; repeatable tags count up.
---@field is_local boolean Whether the tag went to this machine's player.
---@field player_state any The receiving player's state.

---@class SG.LootListGeneratedEvent
---@field items SG.Item[] The offer, in the chest's order.
---@field objects any[] The game's item assets behind items.
---@field chest any

---@class SG.StatueGroupConstructedEvent
---@field group any The statue pair, before the game sets it up.

---@class SG.StatueSetupEvent
---@field deity SG.Deity?
---@field deity_tag string? Such as "Gameplay.Prayer.Matriarch".
---@field statue any
---@field group any

---@class SG.EventHandle
---@field name string
---@field active boolean False once removed or refused.
---@field reason string? Why the event cannot fire on this install.
local EventHandle = {}
EventHandle.__index = EventHandle

--- Stops the handler. Safe to call more than once.
function EventHandle:remove()
    self.active = false
end

local function tag_text(tag)
    local name = util.safe(function()
        return tag.TagName:ToString()
    end)
    if name == nil or name == "" or name == "None" then
        return nil
    end
    return name
end

local function same_object(a, b)
    local address = util.address(a)
    return address ~= nil and address == util.address(b)
end

local sources = {}

-- Each definition starts its source on first subscription and returns a reason if it cannot.
-- Sticky events hand their last fields to handlers that subscribe later, while current(fields) holds.
local DEFINITIONS = {
    statue_group_constructed = {
        start = function(fire)
            require("sgmod.construct").on_construct(game_paths.classes.statue_group, function(group)
                fire({ group = group })
            end)
        end,
    },

    statue_setup = {
        start = function(fire)
            local hook = require("sgmod.hooks").blueprint(game_paths.functions.setup_statue, {
                after = function(context, statue_param)
                    local statue = util.unwrap(statue_param)
                    local child = util.safe(function()
                        return statue.ChildActor
                    end)
                    if util.valid(child) then
                        statue = child
                    end
                    local deity_tag = tag_text(util.safe(function()
                        return statue.PrayerTag
                    end))
                    fire({
                        group = context:get(),
                        statue = statue,
                        deity_tag = deity_tag,
                        deity = deity_tag and deities.by_tag(deity_tag) or nil,
                    })
                end,
            })
            return hook.reason
        end,
    },

    loot_list_generated = {
        start = function(fire)
            local hook = require("sgmod.hooks").blueprint(game_paths.functions.generate_loot_list, {
                after = function(context)
                    local chest = context:get()
                    local objects = util.list(util.safe(function()
                        return chest.LootList
                    end))
                    local entries = {}
                    for _, object in ipairs(objects) do
                        entries[#entries + 1] = items.from_object(object)
                    end
                    fire({ chest = chest, objects = objects, items = entries })
                end,
            })
            return hook.reason
        end,
    },

    item_equipped = {
        start = function(fire)
            local function equipped(context, item_param, level_param)
                local player_state = context:get()
                local object = util.unwrap(item_param)
                if not util.valid(object) then
                    return
                end
                fire({
                    player_state = player_state,
                    object = object,
                    item = items.from_object(object),
                    level = util.unwrap(level_param),
                    is_local = same_object(player_state, require("sgmod.player").state()),
                })
            end
            local hooks = require("sgmod.hooks")
            local item_hook = hooks.native(game_paths.functions.equip_item, { after = equipped })
            -- The hub's callings screen equips through this function, with no item when a calling is put down.
            local calling_hook = hooks.native(game_paths.functions.equip_default_calling, { after = equipped })
            return item_hook.reason or calling_hook.reason
        end,
    },

    enemy_died = {
        start = function(fire)
            local hook = require("sgmod.hooks").native(game_paths.functions.handle_death, {
                after = function(context, _, new_state)
                    local state = util.safe(function()
                        return new_state:get().DeathState
                    end)
                    local enemy = util.safe(function()
                        return context:get():GetOwner()
                    end)
                    if state ~= DEATH_DYING or not util.valid(enemy) or enemy:IsPlayerControlled() then
                        return
                    end
                    -- The game credits a kill to each player who damaged the enemy.
                    local players = {}
                    util.safe(function()
                        enemy.TotalDamageContribution:ForEach(function(player_state)
                            players[#players + 1] = player_state:get()
                        end)
                    end)
                    fire({
                        enemy = enemy,
                        is_boss = require("sgmod.register.drops").owns_tag(enemy, "Character.Type.Boss"),
                        players = players,
                    })
                end,
            })
            return hook.reason
        end,
    },

    progression_tag_added = {
        start = function(fire)
            local hook = require("sgmod.hooks").native(game_paths.functions.add_progression_tags, {
                before = function(context, infos_param)
                    local player_state = context:get()
                    local is_local = same_object(player_state, require("sgmod.player").state())
                    for _, entry in ipairs(util.list(util.unwrap(infos_param))) do
                        local info = util.unwrap(entry)
                        local tag = tag_text(info.Tag)
                        if tag then
                            fire({
                                tag = tag,
                                count = info.Count,
                                is_local = is_local,
                                player_state = player_state,
                            })
                        end
                    end
                end,
            })
            return hook.reason
        end,
    },

    map_loaded = {
        sticky = true,
        current = function(fields)
            return util.valid(fields.pawn)
        end,
        start = function(fire)
            local frames = require("sgmod.core.frames")
            local player = require("sgmod.player")
            local function local_pawn()
                local controller = player.controller()
                local pawn = controller
                    and util.safe(function()
                        return controller.Pawn
                    end)
                return util.valid(pawn) and pawn or nil
            end
            local function world_name(object)
                return util.safe(function()
                    return util.name(object:GetWorld())
                end)
            end
            local existing = local_pawn()
            if existing then
                fire({ map = world_name(existing), pawn = existing })
            end
            require("sgmod.construct").on_construct(game_paths.classes.game_state, function(game_state)
                local waited = 0
                local wait
                wait = frames.each(function()
                    waited = waited + 1
                    local map = util.valid(game_state) and world_name(game_state)
                    local pawn = map and local_pawn()
                    if pawn and world_name(pawn) == map then
                        wait:remove()
                        fire({ map = map, pawn = pawn })
                    elseif not util.valid(game_state) or waited >= Events.MAP_WAIT_FRAMES then
                        wait:remove()
                    end
                end)
            end)
        end,
    },

    level_shown = {
        start = function(fire)
            local hook = require("sgmod.hooks").native(game_paths.functions.level_shown, {
                after = function(context)
                    fire({ game_state = context:get() })
                end,
            })
            return hook.reason
        end,
    },

    hud_ready = {
        sticky = true,
        current = function(fields)
            return util.valid(fields.root)
        end,
        start = function(fire)
            local frames = require("sgmod.core.frames")
            local function in_viewport(widget)
                return util.safe(function()
                    return widget:IsInViewport()
                end) == true
            end
            local existing = require("sgmod.ui").root()
            if existing then
                fire({ root = existing })
            end
            require("sgmod.construct").on_construct(game_paths.classes.hud_root, function(widget)
                local waited = 0
                local wait
                wait = frames.each(function()
                    waited = waited + 1
                    if in_viewport(widget) then
                        wait:remove()
                        fire({ root = widget })
                    elseif not util.valid(widget) or waited >= Events.HUD_WAIT_FRAMES then
                        wait:remove()
                    end
                end)
            end)
        end,
    },

    catalog_ready = {
        sticky = true,
        start = function(fire)
            local fired = false
            local function try_fire()
                if not fired and items.ready() then
                    fired = true
                    fire({ items = items.all() })
                end
                return fired
            end
            if try_fire() then
                return
            end
            local watcher
            watcher = require("sgmod.construct").on_construct(game_paths.classes.player_state, function()
                require("sgmod.core.frames").next(function()
                    if try_fire() then
                        watcher:remove()
                    end
                end)
            end)
        end,
    },
}

local function emit(name, fields)
    local source = sources[name]
    if DEFINITIONS[name].sticky then
        source.last = fields
    end
    for _, subscriber in ipairs(source.subscribers) do
        if subscriber.handle.active then
            subscriber.call(fields)
        end
    end
end

--- Every event name, sorted.
---@return SG.EventName[]
function Events.names()
    local names = {}
    for name in pairs(DEFINITIONS) do
        names[#names + 1] = name
    end
    table.sort(names)
    return names
end

--- Calls fn with the event's fields each time it fires. Hooks behind the event register on the first subscription.
--- hud_ready and catalog_ready also call fn at once if they have already fired.
---@param name SG.EventName
---@param fn fun(event: table)
---@return SG.EventHandle
---@overload fun(name: "catalog_ready", fn: fun(event: SG.CatalogReadyEvent)): SG.EventHandle
---@overload fun(name: "hud_ready", fn: fun(event: SG.HudReadyEvent)): SG.EventHandle
---@overload fun(name: "map_loaded", fn: fun(event: SG.MapLoadedEvent)): SG.EventHandle
---@overload fun(name: "level_shown", fn: fun(event: SG.LevelShownEvent)): SG.EventHandle
---@overload fun(name: "item_equipped", fn: fun(event: SG.ItemEquippedEvent)): SG.EventHandle
---@overload fun(name: "enemy_died", fn: fun(event: SG.EnemyDiedEvent)): SG.EventHandle
---@overload fun(name: "progression_tag_added", fn: fun(event: SG.ProgressionTagAddedEvent)): SG.EventHandle
---@overload fun(name: "loot_list_generated", fn: fun(event: SG.LootListGeneratedEvent)): SG.EventHandle
---@overload fun(name: "statue_group_constructed", fn: fun(event: SG.StatueGroupConstructedEvent)): SG.EventHandle
---@overload fun(name: "statue_setup", fn: fun(event: SG.StatueSetupEvent)): SG.EventHandle
function Events.on(name, fn)
    arguments.check("sg.events.on", "name", name, "string")
    if not DEFINITIONS[name] then
        error(
            string.format("sg.events.on: unknown event %q; known events: %s", name, table.concat(Events.names(), ", ")),
            2
        )
    end
    arguments.check("sg.events.on", "fn", fn, "function")

    local source = sources[name]
    if not source then
        source = { subscribers = {} }
        sources[name] = source
        source.reason = DEFINITIONS[name].start(function(fields)
            emit(name, fields)
        end)
    end

    local handle = setmetatable({ name = name, active = source.reason == nil, reason = source.reason }, EventHandle)
    if not handle.active then
        return handle
    end
    local call = report.protect(fn, report.label("events.on " .. name, 2))
    source.subscribers[#source.subscribers + 1] = { handle = handle, call = call }
    local current = DEFINITIONS[name].current
    if source.last and (not current or current(source.last)) then
        call(source.last)
    end
    return handle
end

return Events
