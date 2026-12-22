--- Drops: a chance for an enemy to drop an item or give an unlock when it dies, through the game's loot code.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Drops = {}

---@class SG.DropOptions
---@field enemy string? The enemy's class, such as "BP_BerserkerBoss". Its subclasses count too.
---@field enemy_tag string? A gameplay tag the enemy owns, such as "Character.Type.Boss".
---@field chance number From 0 to 1.
---@field item string? An item to drop as a pickup, "<kind>:<id>", such as "relic:Lantern".
---@field unlock string? An unlock to give: a bare id is the mod's own (sg.unlocks.declare), or a full tag.
---@field message string? Shown in the game's reward toast when the unlock is given.

---@class SG.Drop
---@field options SG.DropOptions
---@field unlock_tag string?
---@field owner string

local drops = {}
local hook

-- The enemy's class and superclasses, each without the _C suffix.
local function class_names(enemy)
    local names = {}
    local class = util.safe(function()
        return enemy:GetClass()
    end)
    while util.valid(class) do
        local name = util.name(class)
        if name then
            names[(name:gsub("_C$", ""))] = true
        end
        class = util.safe(function()
            return class:GetSuperStruct()
        end)
    end
    return names
end

--- Whether an actor owns a gameplay tag, as itself or as the parent of one it owns.
---@param enemy any
---@param tag string
---@return boolean
function Drops.owns_tag(enemy, tag)
    -- The container goes back into UE4SS badly, so match its tags and their parents here.
    local owned = util.safe(function()
        ---@diagnostic disable-next-line: undefined-field
        return StaticFindObject(game_paths.objects.tag_library):GetOwnedGameplayTags(enemy)
    end)
    if not owned then
        return false
    end
    for _, field in ipairs({ "GameplayTags", "ParentTags" }) do
        for _, name in ipairs(util.safe(tags.names, owned[field]) or {}) do
            if name == tag then
                return true
            end
        end
    end
    return false
end

local function matches(drop, enemy, enemy_classes)
    local options = drop.options
    if options.enemy and not enemy_classes[(options.enemy:gsub("_C$", ""))] then
        return false
    end
    if options.enemy_tag and not Drops.owns_tag(enemy, options.enemy_tag) then
        return false
    end
    return true
end

local function spawn_item(drop, enemy)
    local kind, id = drop.options.item:match("^([%w_]+):(.+)$")
    local item = require("sgmod.content.items").get(kind, id)
    if not item then
        log.core:warn("drop from %s: no %s named %s", drop.owner, kind, id)
        return
    end
    local ok, err = pcall(function()
        local manager_class = StaticFindObject(game_paths.objects.loot_manager_class)
        ---@diagnostic disable-next-line: undefined-field
        local manager = manager_class:GetLootManager(enemy)
        manager:SpawnLoot(item.object, manager:GetLootSpawnTransform(enemy), 1)
    end)
    if not ok then
        log.core:warn("drop from %s: could not spawn %s: %s", drop.owner, drop.options.item, tostring(err))
    end
end

local function give_unlocks(drop)
    local unlocks = require("sgmod.unlocks")
    for _, player in ipairs(unlocks.players()) do
        if not unlocks.has(drop.unlock_tag, player) and math.random() < drop.options.chance then
            local message = drop.options.message
            local granted, reason = unlocks.grant(drop.unlock_tag, player, message and { message = message } or nil)
            if not granted then
                log.core:warn("drop from %s: %s: %s", drop.owner, drop.unlock_tag, tostring(reason))
            end
        end
    end
end

local function on_enemy_loot(enemy)
    if not require("sgmod.player").is_host() then
        return
    end
    local enemy_classes = class_names(enemy)
    for _, drop in ipairs(drops) do
        if matches(drop, enemy, enemy_classes) then
            if drop.options.item and math.random() < drop.options.chance then
                spawn_item(drop, enemy)
            end
            if drop.unlock_tag then
                give_unlocks(drop)
            end
        end
    end
end

local function check(options)
    arguments.check("sg.register.drop", "options", options, "table", false, 4)
    arguments.check("sg.register.drop", "options.enemy", options.enemy, "string", true, 4)
    arguments.check("sg.register.drop", "options.enemy_tag", options.enemy_tag, "string", true, 4)
    arguments.check("sg.register.drop", "options.chance", options.chance, "number", false, 4)
    arguments.check("sg.register.drop", "options.item", options.item, "string", true, 4)
    arguments.check("sg.register.drop", "options.unlock", options.unlock, "string", true, 4)
    arguments.check("sg.register.drop", "options.message", options.message, "string", true, 4)
    if options.message and not options.unlock then
        error("sg.register.drop: message needs unlock", 3)
    end
    if not options.enemy and not options.enemy_tag then
        error("sg.register.drop: pass enemy, enemy_tag or both", 3)
    end
    if options.chance < 0 or options.chance > 1 then
        error("sg.register.drop: chance must be from 0 to 1", 3)
    end
    if not options.item and not options.unlock then
        error("sg.register.drop: pass item, unlock or both", 3)
    end
    if options.item and not options.item:match("^[%w_]+:.+$") then
        error('sg.register.drop: item must be "<kind>:<id>", such as "relic:Lantern"', 3)
    end
end

--- Gives an enemy a chance to drop an item or give an unlock when it dies. Runs on the host.
--- Each player rolls for an unlock on their own and never gets one twice; an item drops once for everyone.
---@param options SG.DropOptions
---@return SG.Drop
function Drops.drop(options)
    check(options)
    return Drops.add(require("sgmod.mod").find_name() or "unknown", options)
end

--- Drops.drop for the named mod, with options already checked.
---@param owner string
---@param options SG.DropOptions
---@return SG.Drop
function Drops.add(owner, options)
    local drop = { options = util.merge(options, {}), owner = owner }
    if options.unlock then
        drop.unlock_tag = options.unlock:find(".", 1, true) and options.unlock
            or require("sgmod.unlocks").tag(owner, options.unlock)
    end
    drops[#drops + 1] = drop
    if not hook then
        hook = require("sgmod.hooks").blueprint(game_paths.functions.try_spawn_loot, {
            after = function(context)
                on_enemy_loot(context:get())
            end,
        })
    end
    return drop
end

return Drops
