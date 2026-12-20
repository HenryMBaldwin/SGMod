--- Rules that change what the game offers the player, such as the seeds in a chest.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Offers = {}

---@alias SG.OfferKind
---| "seed_chest" The seeds a chest offers when it is opened.

---@class SG.Offer
---@field kind SG.OfferKind
---@field items SG.Item[] What is offered. A rule changes this list in place.
---@field source any The game object making the offer, such as the chest.

---@class SG.OfferRule
---@field active boolean False once removed.
---@field kind SG.OfferKind
---@field fn fun(offer: SG.Offer)
---@field priority number
---@field owner string
local OfferRule = {}
OfferRule.__index = OfferRule

-- For each kind: the function hooked, and how to read and write the offer on the object it runs on.
local KINDS = {
    seed_chest = {
        hook = function(run)
            return require("sgmod.hooks").blueprint(game_paths.functions.generate_loot_list, {
                after = function(context)
                    run(context:get())
                end,
            })
        end,
        read = function(chest)
            return util.list(chest.LootList)
        end,
        write = function(chest, objects)
            chest.LootList = objects
        end,
    },
}

local rules = {}
local hooks = {}

-- Runs the kind's rules over the offer source makes, lowest priority first, and writes the result back if it changed.
local function run(kind, source)
    local spec = KINDS[kind]
    local before = spec.read(source)
    local offer = { kind = kind, source = source, items = {} }
    for index, object in ipairs(before) do
        offer.items[index] = items.from_object(object) or items.describe(object)
    end
    for _, rule in ipairs(rules[kind]) do
        local ok, err = pcall(rule.fn, offer)
        if not ok then
            log.core:error("%s's %s rule failed: %s", rule.owner, kind, tostring(err))
        end
    end
    local after, changed = {}, #offer.items ~= #before
    for index, item in ipairs(offer.items) do
        after[index] = item.object
        changed = changed or util.address(item.object) ~= util.address(before[index])
    end
    if changed then
        spec.write(source, after)
    end
end

--- Stops the rule. Safe to call more than once.
function OfferRule:remove()
    if not self.active then
        return
    end
    self.active = false
    local list = rules[self.kind]
    for index, rule in ipairs(list) do
        if rule == self then
            table.remove(list, index)
            break
        end
    end
end

---@class SG.OfferRuleOptions
---@field priority number? Rules run from the lowest to the highest. Default 0.

--- Adds a rule that runs each time the game makes an offer of this kind, on the host.
--- The rule changes offer.items in place: remove entries, reorder them, or put other items in.
--- Each mod's rules run in turn on what the mods before it left.
---@param kind SG.OfferKind
---@param fn fun(offer: SG.Offer)
---@param options SG.OfferRuleOptions?
---@return SG.OfferRule
function Offers.rule(kind, fn, options)
    arguments.check("sg.offers.rule", "kind", kind, "string")
    if not KINDS[kind] then
        local known = {}
        for name in pairs(KINDS) do
            known[#known + 1] = name
        end
        table.sort(known)
        error(string.format("sg.offers.rule: unknown kind %q; known kinds: %s", kind, table.concat(known, ", ")), 2)
    end
    arguments.check("sg.offers.rule", "fn", fn, "function")
    arguments.check("sg.offers.rule", "options", options, "table", true)
    local priority = options and options.priority or 0
    arguments.check("sg.offers.rule", "options.priority", priority, "number")

    local rule = setmetatable({
        active = true,
        kind = kind,
        fn = fn,
        priority = priority,
        owner = require("sgmod.mod").find_name() or "unknown",
    }, OfferRule)
    rules[kind] = rules[kind] or {}
    local list = rules[kind]
    local position = #list + 1
    for index, other in ipairs(list) do
        if other.priority > priority then
            position = index
            break
        end
    end
    table.insert(list, position, rule)

    if not hooks[kind] then
        hooks[kind] = KINDS[kind].hook(function(source)
            if require("sgmod.player").is_host() and #rules[kind] > 0 then
                run(kind, source)
            end
        end)
        if not hooks[kind].active then
            log.core:warn("%s offers cannot be changed: %s", kind, tostring(hooks[kind].reason))
        end
        require("sgmod.unload").add(function()
            for index = #rules[kind], 1, -1 do
                rules[kind][index]:remove()
            end
        end)
    end
    return rule
end

return Offers
