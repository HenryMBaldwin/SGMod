--- Rules that change what the game offers the player, such as the seeds in a chest.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Offers = {}

---@alias SG.OfferKind
---| "seed_chest" The seeds a chest draws from when it is opened, and how many it shows.
---| "prayer_statues" The deities a set of prayer statues picks from, and how many statues it has.
---| "blessing_choices" The blessings a prayer statue offers the player who prays at it.
---| "shop" What a shop sells a player, with each entry's level and cost.

---@class SG.ShopEntry
---@field item SG.Item
---@field level integer? The level the item is sold at. Default 1.
---@field cost integer? Its price in blood. Default the item's price.

---@class SG.Offer
---@field kind SG.OfferKind
---@field items (SG.Item|SG.Deity|SG.ShopEntry)[] What is offered or picked from. A rule changes this list in place.
---@field count integer How many of items are shown: seeds for seed_chest, 1 or 2 statues for prayer_statues, and every entry for blessing_choices and shop.
---@field picks integer? For seed_chest, how many of the seeds shown the player may take. More than 1 needs SGMod's own game files.
---@field upgrades boolean? For seed_chest, whether the chest offers upgrades of seeds the player has.
---@field deities SG.Deity[]? For seed_chest, the deities its seeds may come from. Nil for any. SGMod draws the seeds a limit removes again, by the game's own roll.
---@field player any? The state of the player the offer is for. A set of statues is for the local player.
---@field deity SG.Deity? For blessing_choices, the statue's deity. A deity the game does not know has only its tag.
---@field source any The game object making the offer, such as the chest or the statue group.
---@field refilled boolean? Internal.
---@field filled boolean? Internal.
---@field taken integer? Internal.

---@class SG.OfferRule
---@field active boolean False once removed.
---@field kind SG.OfferKind
---@field fn fun(offer: SG.Offer)
---@field priority number
---@field has (SG.Item|string)?
---@field owner string
local OfferRule = {}
OfferRule.__index = OfferRule

local function pool_tags(offer)
    local names = {}
    for index, deity in ipairs(offer.items) do
        names[index] = tostring(deity.tag)
    end
    return names
end

local run_rules
local refilling = false

local PICK_AGAIN = "SGMod.PickAgain"
local PICKED = "SGMod.Picked"
-- A chest tag for each deity its seeds may come from, which every mod's Lua state reads.
local DEITY_PREFIX = "SGMod.Deity."
-- How many times the game's roll is tried for each seed a deity limit leaves a chest short of.
local DRAW_TRIES = 60
local SEED_CHEST_PAK = "SGModSeedChest_P"
local ROLL_PREFIX = "sgmod.seed_chest_roll."
-- The item family of the last of a shop's rolls.
local SHOP_LAST_ROLL = "Item.Utility"

local function tag_names(chest)
    local names = {}
    for index, name in ipairs(util.list(chest.Tags)) do
        names[index] = name:ToString()
    end
    return names
end

local function count_of(names, wanted)
    local count = 0
    for _, name in ipairs(names) do
        if name == wanted then
            count = count + 1
        end
    end
    return count
end

local rolls_begun = {}

-- True for the first mod whose rules see a roll of the chest. One frame later the chest has its own seed count
-- back, which keeps a reroll from adding to a count that rules already raised.
local function begins_roll(chest)
    local key = ROLL_PREFIX .. tostring(util.identity(chest))
    if rolls_begun[key] then
        return true
    end
    -- UE4SS's Types.lua omits GetSharedVariable's name parameter.
    ---@diagnostic disable-next-line: redundant-parameter
    if ModRef:GetSharedVariable(key) ~= nil then
        return false
    end
    local count = chest.NumberOfItems
    rolls_begun[key] = true
    ModRef:SetSharedVariable(key, count)
    require("sgmod.timer").after_frames(1, function()
        rolls_begun[key] = nil
        ModRef:SetSharedVariable(key, nil)
        if util.valid(chest) then
            chest.NumberOfItems = count
        end
    end)
    return true
end

-- Drops the chest's seeds of other deities and draws as many again from the deities allowed, by the game's roll.
local function limit_to_deities(chest, offer)
    local allowed = {}
    for _, deity in ipairs(offer.deities) do
        allowed[deity.tag] = true
    end
    local kept, ignored = {}, {}
    for _, item in ipairs(offer.items) do
        if allowed[item.deity_tag] then
            kept[#kept + 1] = item
        end
        ignored[#ignored + 1] = tags.struct(item.tag)
    end
    for _, object in
        ipairs(util.list(util.safe(function()
            return offer.player:GetEquippedItems({}, {})
        end)))
    do
        ignored[#ignored + 1] = tags.struct(object.ItemTag.TagName:ToString())
    end
    local missing = math.min(offer.count, #offer.items) - #kept
    local library = require("sgmod.assets").find(game_paths.objects.item_library) --[[@as any]]
    local controller = require("sgmod.player").controller()
    local family = { GameplayTags = { tags.struct(chest["Item Type Tag"].TagName:ToString()) }, ParentTags = {} }
    for _ = 1, missing * DRAW_TRIES do
        if missing == 0 then
            break
        end
        local object = util.unwrap(
            library:GetRandomItem(controller, family, { GameplayTags = ignored, ParentTags = {} }, true, true)
        )
        local item = util.valid(object) and (items.from_object(object) or items.describe(object))
        if item and allowed[item.deity_tag] then
            kept[#kept + 1] = item
            ignored[#ignored + 1] = tags.struct(item.tag)
            missing = missing - 1
        end
    end
    offer.items = kept
end

-- For each kind: how to watch for the offer, read it from the game object, tell whether rules changed it, and
-- write it back.
local KINDS = {
    seed_chest = {
        -- The chest rolls on the game of the player who opens it.
        any_player = true,
        hook = function(run)
            return require("sgmod.hooks").blueprint(game_paths.functions.generate_loot_list, {
                after = function(context)
                    if not refilling then
                        run(context:get())
                    end
                end,
            })
        end,
        read = function(chest)
            local offered = {}
            for index, object in ipairs(util.list(chest.LootList)) do
                offered[index] = items.from_object(object) or items.describe(object)
            end
            local names = tag_names(chest)
            local again, taken = count_of(names, PICK_AGAIN), count_of(names, PICKED)
            local first = begins_roll(chest)
            local limited
            for _, name in ipairs(names) do
                if name:sub(1, #DEITY_PREFIX) == DEITY_PREFIX then
                    local tag = name:sub(#DEITY_PREFIX + 1)
                    limited = limited or {}
                    limited[#limited + 1] = require("sgmod.content.deities").by_tag(tag) or { tag = tag }
                end
            end
            -- A reroll after a pick deals as many seeds as were left.
            return {
                deities = limited,
                player = util.unwrap(util.safe(function()
                    return chest.PlayerStateRef
                end)),
                items = offered,
                count = first and math.max(chest.NumberOfItems - taken, 1) or chest.NumberOfItems,
                picks = first and 1 or again + taken + 1,
                taken = taken,
                upgrades = chest.UpgradesOnly == true,
                filled = first and again + taken > 0,
            }
        end,
        signature = function(offer)
            local parts = {}
            for index, item in ipairs(offer.items) do
                parts[index] = tostring(util.address(item.object))
            end
            local limit = offer.deities and table.concat(pool_tags({ items = offer.deities }), ",") or "any"
            return limit
                .. "|"
                .. table.concat(parts, ",")
                .. "|"
                .. tostring(offer.count)
                .. "|"
                .. tostring(offer.picks)
        end,
        -- The chest shows NumberOfItems seeds drawn from LootList. When rules ask for more than the list holds, the
        -- game rolls a longer list and the rules run once more on it with the count held.
        write = function(chest, offer, before)
            if math.type(offer.count) ~= "integer" then
                error("count must be a whole number, not " .. tostring(offer.count))
            end
            if math.type(offer.picks) ~= "integer" then
                error("picks must be a whole number, not " .. tostring(offer.picks))
            end
            offer.count = math.max(offer.count, 1)
            local raised = offer.count > tonumber(before:match("|(%-?%d+)|[^|]*$"))
            if raised and offer.count > #offer.items and not offer.refilled then
                local favor = chest.FathersFavor
                refilling = true
                chest.FathersFavor = false
                chest.NumberOfItems = offer.count
                local ok, err = pcall(function()
                    chest:GenerateLootList()
                end)
                chest.FathersFavor = favor
                refilling = false
                if not ok then
                    error(err, 0)
                end
                return run_rules("seed_chest", chest, offer.count)
            end
            chest.NumberOfItems = offer.count
            if offer.deities and not offer.upgrades then
                limit_to_deities(chest, offer)
            end
            local objects = {}
            for index, item in ipairs(offer.items) do
                objects[index] = item.object
            end
            chest.LootList = objects

            local again = math.max(offer.picks - 1 - offer.taken, 0)
            if again > 0 and not require("sgmod.capabilities").edited_copy(SEED_CHEST_PAK) then
                log.core:warn("a seed chest gives one pick: SGMod's %s is not installed", SEED_CHEST_PAK)
                again = 0
            end
            local names = {}
            for _, name in ipairs(tag_names(chest)) do
                if name ~= PICK_AGAIN and name:sub(1, #DEITY_PREFIX) ~= DEITY_PREFIX then
                    names[#names + 1] = FName(name)
                end
            end
            for _, deity in ipairs(offer.deities or {}) do
                names[#names + 1] = FName(DEITY_PREFIX .. deity.tag)
            end
            for _ = 1, again do
                names[#names + 1] = FName(PICK_AGAIN)
            end
            chest.Tags = names
        end,
    },
    prayer_statues = {
        -- Each player's game picks the deities of its own statues.
        any_player = true,
        hook = function(run)
            require("sgmod.construct").on_construct(game_paths.classes.statue_group, run)
            return { active = true }
        end,
        read = function(group)
            local deities = require("sgmod.content.deities")
            local pool = {}
            for index, name in ipairs(tags.names(group.PrayerTags)) do
                pool[index] = deities.by_tag(name) or { tag = name }
            end
            return {
                items = pool,
                count = group.DisableSecondStatue and 1 or 2,
                player = require("sgmod.player").state(),
            }
        end,
        signature = function(offer)
            return table.concat(pool_tags(offer), ",") .. "|" .. tostring(offer.count)
        end,
        -- The game does not pick from PrayerTags, so a changed pool is applied by pinning each statue to a deity
        -- drawn from it.
        write = function(group, offer, before)
            if offer.count ~= 1 and offer.count ~= 2 then
                error("count must be 1 or 2, not " .. tostring(offer.count))
            end
            if #offer.items == 0 then
                error("the deity pool is empty")
            end
            local count = math.min(offer.count, #offer.items)
            local pool_changed = before:match("^[^|]*") ~= table.concat(pool_tags(offer), ",")
            if pool_changed then
                local remaining = pool_tags(offer)
                for _, property in ipairs({ "OverrideTag_Statue1", "OverrideTag_Statue2" }) do
                    if #remaining > 0 and (property == "OverrideTag_Statue1" or count == 2) then
                        group[property] = tags.struct(table.remove(remaining, math.random(#remaining)))
                    end
                end
            end
            group.DisableSecondStatue = count == 1
        end,
    },
}

-- Each player's game rolls its own stock for a shop: seeds first, then relics.
KINDS.shop = {
    any_player = true,
    hook = function(run)
        return require("sgmod.hooks").blueprint(game_paths.functions.generate_shop_items, {
            after = function(context, item_type)
                if item_type:get().TagName:ToString() == SHOP_LAST_ROLL then
                    run(context:get())
                end
            end,
        })
    end,
    read = function(shop)
        local stock = {}
        for index, sold in ipairs(util.list(shop.Items)) do
            stock[index] = {
                item = items.from_object(sold.Item) or items.describe(sold.Item),
                level = sold.Level,
                cost = sold.Cost,
            }
        end
        return { items = stock, count = #stock }
    end,
    signature = function(offer)
        local parts = {}
        for index, entry in ipairs(offer.items) do
            local item = entry.item or entry
            parts[index] = string.format(
                "%s:%s:%s",
                tostring(util.address(item.object)),
                tostring(entry.level),
                tostring(entry.cost)
            )
        end
        return table.concat(parts, ",")
    end,
    -- A rule may put a catalog item in the list in place of an entry.
    write = function(shop, offer)
        local stock = {}
        for index, entry in ipairs(offer.items) do
            local item = entry.item or entry
            if type(item) ~= "table" or item.object == nil then
                error("entry " .. index .. " has no item")
            end
            local level, cost = entry.level or 1, entry.cost or item.object.Price
            if math.type(level) ~= "integer" or math.type(cost) ~= "integer" then
                error(string.format("entry %d needs a whole level and cost, not %s and %s", index, level, cost))
            end
            stock[index] = { Item = item.object, Level = level, Cost = cost }
        end
        shop.Items = stock
    end,
}

-- The prayer ability lists its choices for the player praying, on that player's own game.
KINDS.blessing_choices = {
    any_player = true,
    fills = true,
    hook = function(run)
        return require("sgmod.hooks").blueprint(game_paths.assets.prayer_choices_ready, {
            after = function(context)
                run(context:get())
            end,
        })
    end,
    -- The game has no list for a mod's deity, so its blessings come from the catalog, once, in whichever Lua state
    -- sees the empty list first.
    read = function(ability)
        local offered = {}
        for index, choice in ipairs(util.list(ability.Array)) do
            offered[index] = items.from_object(choice.Item) or items.describe(choice.Item)
        end
        local deities = require("sgmod.content.deities")
        local tag = ability.PrayerTag.TagName:ToString()
        local deity = deities.by_tag(tag) or { tag = tag }
        local filled = #offered == 0 and deity.mod ~= nil
        if filled then
            offered = deities.blessings(deity.id)
        end
        local player = util.unwrap(util.safe(function()
            return ability:GetOwningActorFromActorInfo().PlayerState
        end))
        return { items = offered, count = #offered, deity = deity, filled = filled, player = player }
    end,
    signature = function(offer)
        local parts = {}
        for index, item in ipairs(offer.items) do
            parts[index] = tostring(util.address(item.object))
        end
        return table.concat(parts, ",")
    end,
    -- The ability gives every choice level 1 and no cost.
    write = function(ability, offer)
        local choices = {}
        for index, item in ipairs(offer.items) do
            choices[index] = { Item = item.object, Level = 1, Cost = -1 }
        end
        ability.Array = choices
    end,
}

local rules = {}
local hooks = {}

-- Runs the kind's rules over the offer source makes, lowest priority first, and writes the result back if it changed.
---@param held_count integer? Set on the second pass over a refilled seed chest.
run_rules = function(kind, source, held_count)
    local spec = KINDS[kind]
    local offer = spec.read(source)
    offer.kind, offer.source = kind, source
    offer.refilled = held_count ~= nil
    local before = spec.signature(offer)
    for _, rule in ipairs(rules[kind] or {}) do
        if rule.has == nil or require("sgmod.player").has(rule.has, offer.player) then
            local ok, err = pcall(rule.fn, offer)
            if not ok then
                log.core:error("%s's %s rule failed: %s", rule.owner, kind, tostring(err))
            end
            offer.count = held_count or offer.count
        end
    end
    if spec.signature(offer) == before and not offer.filled then
        return
    end
    local ok, err = pcall(spec.write, source, offer, before)
    if not ok then
        log.core:error("the %s offer was left as the game made it: %s", kind, tostring(err))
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

--- Starts watching for offers of a kind, which SGMod itself needs for some kinds when no rule is set.
---@param kind SG.OfferKind
function Offers.watch(kind)
    if hooks[kind] then
        return
    end
    rules[kind] = rules[kind] or {}
    hooks[kind] = KINDS[kind].hook(function(source)
        local runs_here = KINDS[kind].any_player or require("sgmod.player").is_host()
        if runs_here and (#rules[kind] > 0 or KINDS[kind].fills) then
            run_rules(kind, source)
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

---@class SG.OfferRuleOptions
---@field priority number? Rules run from the lowest to the highest. Default 0.
---@field has (SG.Item|string)? An item, or "<kind>:<id>". The rule runs only for a player who has it: the offer's player, or the local player for an offer with none.

--- Adds a rule that runs each time the game makes an offer of this kind, on the game of the player it is for.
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
    local has = options and options.has
    if has ~= nil and type(has) ~= "string" and not (type(has) == "table" and has.tag ~= nil) then
        error('sg.offers.rule: options.has must be an item or "<kind>:<id>"', 2)
    end

    local rule = setmetatable({
        active = true,
        kind = kind,
        fn = fn,
        priority = priority,
        has = has,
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

    Offers.watch(kind)
    return rule
end

return Offers
