--- Game events built on hooks, construction callbacks and timers. Handlers receive a table of fields; treat it as read-only.

local arguments = require("sgmod.core.arguments")
local deities = require("sgmod.content.deities")
local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local report = require("sgmod.core.report")
local util = require("sgmod.core.util")

local Events = {}

--- Milliseconds between checks for a new or recreated HUD.
Events.HUD_POLL_MS = 500

--- Milliseconds between checks for the item catalog.
Events.CATALOG_POLL_MS = 1000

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
-- Sticky events hand their last fields to handlers that subscribe later.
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
            local hook = require("sgmod.hooks").native(game_paths.functions.equip_item, {
                after = function(context, item_param, level_param)
                    local player_state = context:get()
                    local object = util.unwrap(item_param)
                    fire({
                        player_state = player_state,
                        object = object,
                        item = items.from_object(object),
                        level = util.unwrap(level_param),
                        is_local = same_object(player_state, require("sgmod.player").state()),
                    })
                end,
            })
            return hook.reason
        end,
    },

    hud_ready = {
        sticky = true,
        start = function(fire)
            local last_address
            require("sgmod.timer").every(Events.HUD_POLL_MS, function()
                local root = require("sgmod.ui").root()
                local address = root and util.address(root)
                if not address then
                    last_address = nil
                    sources.hud_ready.last = nil
                elseif address ~= last_address then
                    last_address = address
                    fire({ root = root })
                end
            end)
        end,
    },

    catalog_ready = {
        sticky = true,
        start = function(fire)
            local poll
            poll = require("sgmod.timer").every(Events.CATALOG_POLL_MS, function()
                if items.ready() then
                    poll:remove()
                    fire({ items = items.all() })
                end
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
---@return string[]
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
---@param name string One of sg.events.names().
---@param fn fun(fields: table)
---@return SG.EventHandle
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
    if source.last then
        call(source.last)
    end
    return handle
end

return Events
