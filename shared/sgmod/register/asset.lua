--- New items from item assets in a mod's pak.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local items = require("sgmod.content.items")
local util = require("sgmod.core.util")

local Asset = {}

---@class SG.AssetItemOptions
---@field id string Unique within the mod: letters, digits and underscores.
---@field kind SG.ItemKind One of the game's kinds, such as "seed", or a mod's, such as "hat" or "Hats.hat".
---@field unlock (string|false)? The unlock a player needs: the mod's unlock id or a full tag. false for none.

---@class SG.AssetItem : SG.Item
---@field kind_given boolean? Whether the kind was passed, not taken from a source.
---@field local_id string The id it was made with.
---@field owner string The name of the mod that made it.

local function check_options(path, options)
    local name = "sg.register.item"
    arguments.check(name, "path", path, "string")
    arguments.check(name, "options", options, "table")
    if type(options.id) ~= "string" or not options.id:match("^[%w_]+$") then
        error(name .. ": options.id must be letters, digits and underscores", 4)
    end
    if type(options.kind) ~= "string" then
        error(name .. ': options.kind must be an item kind, such as "seed"', 4)
    end
    if options.unlock ~= nil and not require("sgmod.unlocks").is_item_option(options.unlock) then
        error(name .. ": options.unlock must be an unlock's id or tag, or false for none", 4)
    end
end

--- Loads an item asset from a mod's pak as a new item, ready for Register.add.
---@param path string The asset's full path, such as "/Game/Mods/MyMod/Item_Ember.Item_Ember".
---@param options SG.AssetItemOptions
---@return SG.AssetItem? item
---@return string? err
function Asset.item(path, options)
    check_options(path, options)
    return Asset.make(require("sgmod.mod").find_name() or "unknown", path, options)
end

--- Asset.item for a named mod, with options already checked.
---@param owner string
---@param path string
---@param options SG.AssetItemOptions
---@return SG.AssetItem? item
---@return string? err
function Asset.make(owner, path, options)
    local object = assets.load(path)
    if not util.valid(object) then
        return nil, "no item asset at " .. path
    end
    local class_name = util.class_name(object) or "?"
    if util.safe(function()
        return object.ItemTagContainer
    end) == nil then
        return nil, string.format("%s is a %s, not an item asset", path, class_name)
    end
    if options.unlock ~= nil then
        object.UnlockedTag = require("sgmod.core.tags").struct(require("sgmod.unlocks").item_tag(owner, options.unlock))
    end
    local entry = items.describe(object) --[[@as SG.AssetItem]]
    entry.id = options.id
    entry.local_id = options.id
    entry.kind = options.kind
    entry.kind_given = true
    entry.owner = owner
    return entry
end

return Asset
