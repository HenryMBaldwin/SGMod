--- New items made at runtime from existing ones.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Clone = {}

---@class SG.CloneOptions
---@field id string Unique among the calling mod's clones: letters, digits and underscores.
---@field name string?
---@field description string? Supports the game's markup, such as <Math>1</>.
---@field rarity "common"|"rare"|"legendary"?
---@field price integer?
---@field effect_from SG.Item? An item whose gameplay effect the clone applies instead of its source's.
---@field effect string? The full path of a gameplay effect class the item applies, such as "/Game/Mods/MyMod/GE_Gale.GE_Gale_C".
---@field icon string? A texture's full path, such as "/Game/Mods/MyMod/T_Icon.T_Icon", usually from the mod's pak.
---@field unlock (string|false)? The unlock a player needs: the mod's unlock id or a full tag. false for none.
---@field set table<string, number>? Numbers of the copy's asset by property, such as Strength or "PhysicalDamage.BaseValue".
---@field kind string? The copy's kind when it differs from its source's, such as a mod's "hat".
---@field deity string? The deity a seed or blessing belongs to: an id from sg.content.deities, or the id of the mod's own deity.
---@field flavor string? The line under a weapon's name.
---@field weapon table? For a weapon: model, attacks, a slot such as primary, and upgrades. See sg.register.item.
---@field relic SG.Item? For a class: the relic it starts with.
---@field passive string? For a class: the line that describes its passive.

---@class SG.ClonedItem : SG.Item
---@field kind_given boolean? Whether the kind was passed, not taken from the source.
---@field source SG.Item? The item it was made from.
---@field local_id string The id it was made with.
---@field owner string The name of the mod that made it.

local RF_MARK_AS_ROOT_SET = 0x80
local TRANSIENT_PACKAGE = "/Engine/Transient"
local RARITY_VALUES = { common = 0, rare = 1, legendary = 2 }

-- The asset class of a plain item of a kind whose items are not NG_ItemAsset.
local PLAIN_CLASSES = {
    weapon = game_paths.classes.weapon_asset,
    class = game_paths.classes.class_asset,
}

local WEAPON_STATS = { "Strength", "Faith", "Intelligence", "Resilience", "Stamina", "Swiftness" }
local WEAPON_CLASS_NAME = game_paths.short_name(game_paths.classes.weapon_asset)

local function object_name(mod_name, id)
    return "SGMod_" .. mod_name:gsub("[^%w_]", "_") .. "_" .. id
end

local function find_existing(name, class)
    local existing = StaticFindObject(TRANSIENT_PACKAGE .. "." .. name)
    if util.valid(existing) and util.class_name(existing) == util.name(class) then
        return existing
    end
    return nil
end

-- The prayer tag of a deity named by its id in the catalog, or by the id the owner's own deity was declared with.
local function deity_tag(owner, id)
    local known = require("sgmod.content.deities").by_id(id)
    local own = "Gameplay.Prayer." .. tags.owner(owner) .. "_" .. id
    for _, tag in ipairs({ known and known.tag or own, own, "Gameplay.Prayer." .. id }) do
        if tags.registered(tag, "Gameplay.Prayer") then
            return tag
        end
    end
    error(string.format("the game does not know the deity %s", id))
end

local function apply(object, options, owner)
    if options.deity then
        object.PrayerTag = tags.struct(deity_tag(owner, options.deity))
    end
    if options.unlock ~= nil then
        object.UnlockedTag = tags.struct(require("sgmod.unlocks").item_tag(owner, options.unlock))
    end
    if options.name then
        object.ItemName = FText(options.name)
    end
    if options.description then
        object.ItemDescription = FText(options.description)
    end
    if options.flavor then
        object.ItemFlavor = FText(options.flavor)
    end
    if options.weapon then
        require("sgmod.register.weapon").apply(object, options.weapon)
    end
    if options.relic then
        object.UtilityItem = options.relic.object
    end
    if options.passive then
        object.PassiveText = FText(options.passive)
    end
    if options.rarity then
        object.ItemRarity = RARITY_VALUES[options.rarity]
    end
    if options.price then
        object.Price = options.price
    end
    if options.icon then
        object.SoftItemIcon = assert(require("sgmod.register.icon").reference(options.icon))
    end
    if options.effect_from then
        object.GameplayEffect = options.effect_from.object.GameplayEffect
    end
    if options.effect then
        local class = require("sgmod.assets").load(options.effect)
        if not util.valid(class) then
            error("no gameplay effect class at " .. options.effect)
        end
        object.GameplayEffect = class
    end
    if (options.effect or options.effect_from) and util.name(object:GetClass()) == WEAPON_CLASS_NAME then
        require("sgmod.register.weapon").card(object)
    end
    for path, number in pairs(options.set or {}) do
        local edits = require("sgmod.register.edits")
        if type(edits.number_at(object, path)) ~= "number" then
            error(string.format("the item has no number named %s", path))
        end
        edits.number_at(object, path, number)
    end
end

local function check_options(source, options)
    local name = "sg.register.item"
    if source ~= nil and (type(source) ~= "table" or source.object == nil) then
        error(name .. ": source must be an item from sg.content.items", 4)
    end
    arguments.check(name, "options", options, "table")
    if source == nil and options.kind == nil then
        error(name .. ": an item with no source needs options.kind", 4)
    end
    arguments.check(name, "options.flavor", options.flavor, "string", true)
    arguments.check(name, "options.passive", options.passive, "string", true)
    if options.relic ~= nil and (type(options.relic) ~= "table" or options.relic.object == nil) then
        error(name .. ": options.relic must be an item from sg.content.items", 4)
    end
    if options.weapon ~= nil then
        local problem = require("sgmod.register.weapon").problems(options.weapon)[1]
        if problem then
            error(name .. ": " .. problem, 4)
        end
    end
    if type(options.id) ~= "string" or not options.id:match("^[%w_]+$") then
        error(name .. ": options.id must be letters, digits and underscores", 4)
    end
    arguments.check(name, "options.name", options.name, "string", true)
    arguments.check(name, "options.description", options.description, "string", true)
    arguments.check(name, "options.icon", options.icon, "string", true)
    arguments.check(name, "options.deity", options.deity, "string", true)
    if options.unlock ~= nil and not require("sgmod.unlocks").is_item_option(options.unlock) then
        error(name .. ": options.unlock must be an unlock's id or tag, or false for none", 4)
    end
    arguments.check(name, "options.kind", options.kind, "string", true)
    arguments.check(name, "options.set", options.set, "table", true)
    for path, number in pairs(options.set or {}) do
        if type(path) ~= "string" or type(number) ~= "number" then
            error(name .. ": options.set must map property names to numbers", 4)
        end
        local current = source
            and util.safe(function()
                return require("sgmod.register.edits").number_at(source.object, path)
            end)
        if source and type(current) ~= "number" then
            error(string.format("%s: %s has no number named %s", name, tostring(source.id), path), 4)
        end
    end
    if options.rarity ~= nil and RARITY_VALUES[options.rarity] == nil then
        error(name .. ': options.rarity must be "common", "rare" or "legendary"', 4)
    end
    if options.price ~= nil and math.type(options.price) ~= "integer" then
        error(name .. ": options.price must be an integer", 4)
    end
    if options.effect_from ~= nil and (type(options.effect_from) ~= "table" or options.effect_from.object == nil) then
        error(name .. ": options.effect_from must be an item from sg.content.items", 4)
    end
    arguments.check(name, "options.effect", options.effect, "string", true)
    if options.effect ~= nil and options.effect_from ~= nil then
        error(name .. ": pass effect or effect_from, not both", 4)
    end
end

--- Makes a new item from an existing one, or a plain one from no source, with the changes in options, and keeps it
--- alive until the game exits.
--- Calling it again with the same id, as on hot reload, reuses the existing object and reapplies the options.
---@param source SG.Item?
---@param options SG.CloneOptions
---@return SG.ClonedItem? item
---@return string? err
function Clone.item(source, options)
    check_options(source, options)
    return Clone.make(require("sgmod.mod").find_name() or "unknown", source, options)
end

--- Clone.item for a named mod, with options already checked.
---@param owner string
---@param source SG.Item?
---@param options SG.CloneOptions
---@return SG.ClonedItem? item
---@return string? err
function Clone.make(owner, source, options)
    local name = object_name(owner, options.id)
    local ok, result = pcall(function()
        local class = source and source.object:GetClass()
            or StaticFindObject(PLAIN_CLASSES[options.kind] or game_paths.classes.item_asset)
        local object = find_existing(name, class)
            or StaticConstructObject(
                class,
                StaticFindObject(TRANSIENT_PACKAGE),
                FName(name),
                RF_MARK_AS_ROOT_SET,
                0,
                false,
                false,
                source and source.object or nil
            )
        if not util.valid(object) then
            error("StaticConstructObject returned no object")
        end
        if not source and options.kind == "weapon" then
            -- A new weapon asset starts with 10 in each, and the game's weapons set them to 0.
            ---@type any
            local asset = object
            for _, stat in ipairs(WEAPON_STATS) do
                asset[stat] = 0
            end
        end
        apply(object, options, owner)
        return object
    end)
    if not ok then
        local from = source and tostring(source.id) or "a plain item"
        return nil, string.format("could not clone %s as %s: %s", from, options.id, tostring(result))
    end
    local entry = items.describe(result) --[[@as SG.ClonedItem]]
    entry.id = options.id
    entry.local_id = options.id
    entry.kind = options.kind or (source and source.kind) or "unknown"
    entry.kind_given = options.kind ~= nil
    entry.source = source
    entry.owner = owner
    return entry
end

return Clone
