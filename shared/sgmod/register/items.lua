--- Registration of runtime items with the game's item pool.

local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Register = {}

local registered = {}
local warned_tags = false

local tag_struct = tags.struct

-- Gives the item new_tag in place of old_tag, with the parent tags of what it then holds, which the game's queries match.
local function retag(object, old_tag, new_tag)
    local container, parents, seen = {}, {}, {}
    local names, holds_new = {}, false
    for _, name in ipairs(tags.names(object.ItemTagContainer.GameplayTags)) do
        name = name == old_tag and new_tag or name
        holds_new = holds_new or name == new_tag
        names[#names + 1] = name
    end
    if not holds_new then
        names[#names + 1] = new_tag
    end
    for _, name in ipairs(names) do
        container[#container + 1] = tag_struct(name)
        local parent = name:match("^(.+)%.[^.]+$")
        while parent do
            if not seen[parent] then
                seen[parent] = true
                parents[#parents + 1] = tag_struct(parent)
            end
            parent = parent:match("^(.+)%.[^.]+$")
        end
    end
    object.ItemTag = tag_struct(new_tag)
    object.ItemTagContainer = { GameplayTags = container, ParentTags = parents }
end

local function unregister(manager, entry)
    pcall(function()
        manager.ItemMap:Remove(tag_struct(entry.tag))
    end)
    items.remove(entry)
end

--- Adds an item from Clone.item or Asset.item to the game's item pool under its own gameplay tag.
---@param item SG.ClonedItem|SG.AssetItem
---@return boolean ok
---@return string? err
function Register.add(item)
    if type(item) ~= "table" or item.object == nil or item.local_id == nil then
        error("Register.add: item must come from Clone.item or Asset.item", 2)
    end
    local source_tag = item.source and item.source.tag
    local mod_name = item.owner or require("sgmod.mod").find_name() or "unknown"
    local family, kind = require("sgmod.register.kinds").resolve(mod_name, item.kind)
    if not family then
        family = source_tag and source_tag:match("^Item%.([^.]+)%.")
        if item.kind_given or not family then
            return false,
                item.kind_given and kind
                    or ("the source item has no Item.<Family>.<Name> tag: " .. tostring(source_tag))
        end
    else
        item.kind = kind
    end
    local id = tags.owner(mod_name) .. "_" .. item.local_id
    local tag = "Item." .. family .. "." .. id
    local manager = require("sgmod.find").first(game_paths.short_name(game_paths.classes.asset_manager))
    if not manager then
        return false, "NG_AssetManager not found"
    end
    local existing = util.safe(function()
        return manager.ItemMap:Find(tag_struct(tag))
    end)
    existing = existing and util.unwrap(existing)
    if util.valid(existing) and util.address(existing) ~= util.address(item.object) then
        return false, "another item already uses the tag " .. tag
    end
    local ok, err = pcall(function()
        retag(item.object, item.tag ~= tag and item.tag or source_tag, tag)
        manager.ItemMap:Add(tag_struct(tag), item.object)
    end)
    if not ok then
        return false, string.format("could not register %s: %s", tag, tostring(err))
    end
    item.tag = tag
    item.id = id
    items.add(item)

    if not tags.registered(tag, "Item." .. family) then
        local declared, declare_error = tags.declare(mod_name, tag)
        if not declared then
            log.core:warn("could not write the tag file for %s: %s", tag, tostring(declare_error))
        elseif not warned_tags then
            warned_tags = true
            log.core:warn("new item tags were added to NinjaGarden/Config/Tags; restart the game once to register them")
        end
    end

    if not registered[tag] then
        registered[tag] = true
        require("sgmod.unload").add(function()
            unregister(manager, item)
            registered[tag] = nil
        end)
    end
    require("sgmod.defaults").registered(item)
    return true
end

---@class SG.NewItemOptions
---@field id string Unique within the mod: letters, digits and underscores.
---@field from (SG.Item|string)? The item to copy, or "<kind>:<id>" such as "seed:HealStatBuff". Without from or asset, a plain item of kind with no effect.
---@field asset string? An item asset in the mod's pak, such as "/Game/Mods/MyMod/Item_Ember.Item_Ember". Not with from.
---@field kind SG.ItemKind? One of the game's kinds or a mod's, such as "hat" or "Hats.hat". Required with asset; a copy takes its source's kind without it.
---@field name string? Display name. Not with asset.
---@field description string? Supports the game's rich text. Not with asset.
---@field rarity ("common"|"rare"|"legendary")? Not with asset.
---@field price integer? Not with asset.
---@field effect_from (SG.Item|string)? An item, or "<kind>:<id>", whose effect the copy has. Not with asset.
---@field effect string? The full path of a gameplay effect class the item applies, such as one in the mod's pak. Not with asset or effect_from.
---@field icon string? A texture's full path. Not with asset.
---@field deity string? The deity a seed or blessing belongs to: an id from sg.content.deities, or your own deity's id. Not with asset.
---@field unlock (string|false)? The unlock a player needs: the mod's unlock id or a full tag. false for none.
---@field set table<string, number>? Numbers of the item's asset by property, such as Strength. Not with asset.
---@field flavor string? The line under a weapon's name. Not with asset.
---@field weapon SG.WeaponOptions? For a weapon: its model, attacks and upgrades. Not with asset.
---@field relic (SG.Item|string)? For a class: the relic it starts with, or "relic:<id>". Not with asset.
---@field passive string? For a class: the line that describes its passive. Not with asset.

---@class SG.WeaponOptions
---@field model (SG.Item|string)? The weapon whose model and stance it has, or an instance class's path.
---@field attacks (SG.Item|string)? The weapon whose attacks and upgrades it has.
---@field primary (SG.Item|string)? The weapon whose primary attack it has, or an ability class's path.
---@field primary_sprinting (SG.Item|string)?
---@field primary_falling (SG.Item|string)?
---@field secondary (SG.Item|string)?
---@field utility (SG.Item|string)?
---@field special (SG.Item|string)?
---@field defensive (SG.Item|string)?
---@field block (SG.Item|string)?
---@field upgrades (SG.Item|string)[]? The weapon masteries a player can find for it.

local COPY_FIELDS = {
    "name",
    "description",
    "flavor",
    "rarity",
    "price",
    "effect_from",
    "effect",
    "icon",
    "deity",
    "set",
    "weapon",
    "relic",
    "passive",
}

-- Returns the catalog item that an item or a "<kind>:<id>" string names, or nil, why, and whether the value was malformed.
local function resolve(value, field)
    if type(value) == "table" and value.object ~= nil then
        return value
    end
    local kind, id
    if type(value) == "string" then
        kind, id = value:match("^([%w_.]+):(.+)$")
    end
    if not kind or not (game_paths.item_families[kind] or kind:find(".", 1, true)) then
        return nil, string.format('options.%s must be an item or "<kind>:<id>"', field), true
    end
    local item = items.get(kind, id)
    if not item then
        return nil, string.format("%s: no %s named %s", field, kind, id)
    end
    return item
end

--- Adds a new item to the game: a copy of an existing item with changes, a plain item of a kind, or an item asset
--- from the mod's pak.
--- The game then offers it like its own items: rolled by rarity, filtered by deity and by what the player owns.
--- Its tag is Item.<Family>.<Mod>_<id>, and its id becomes <Mod>_<id>. A new tag works fully from the game's
--- next start: SGMod lists it in NinjaGarden/Config/Tags, and until then owning the item does not stop the game
--- offering it. The item leaves the pool when the mod unloads.
---@param options SG.NewItemOptions
---@return SG.Item? item
---@return string? err
function Register.item(options)
    local api = "sg.register.item"
    require("sgmod.core.arguments").check(api, "options", options, "table")
    local item, err
    if options.asset ~= nil then
        if options.from ~= nil then
            error(api .. ": pass from or asset, not both", 2)
        end
        for _, field in ipairs(COPY_FIELDS) do
            if options[field] ~= nil then
                error(string.format("%s: options.%s belongs in the asset when asset is given", api, field), 2)
            end
        end
        item, err = require("sgmod.register.asset").item(
            options.asset,
            { id = options.id, kind = options.kind, unlock = options.unlock }
        )
    else
        local source
        if options.from ~= nil or options.kind == nil then
            local source_err, malformed
            source, source_err, malformed = resolve(options.from, "from")
            if malformed then
                error(api .. ": " .. source_err, 2)
            end
            if not source then
                return nil, source_err
            end
        end
        local changes = { id = options.id, unlock = options.unlock, kind = options.kind }
        for _, field in ipairs(COPY_FIELDS) do
            changes[field] = options[field]
        end
        if options.relic ~= nil then
            local relic, relic_err, relic_malformed = resolve(options.relic, "relic")
            if relic_malformed then
                error(api .. ": " .. relic_err, 2)
            end
            if not relic then
                return nil, relic_err
            end
            changes.relic = relic
        end
        if options.effect_from ~= nil then
            local effect, effect_err, effect_malformed = resolve(options.effect_from, "effect_from")
            if effect_malformed then
                error(api .. ": " .. effect_err, 2)
            end
            if not effect then
                return nil, effect_err
            end
            changes.effect_from = effect
        end
        item, err = require("sgmod.register.clone").item(source, changes)
    end
    if not item then
        return nil, err
    end
    local ok, register_err = Register.add(item)
    if not ok then
        return nil, register_err
    end
    return item
end

return Register
