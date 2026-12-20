--- New items from item assets in a mod's pak.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local util = require("sgmod.core.util")

local Asset = {}

---@class SG.AssetItemOptions
---@field id string Unique within the mod: letters, digits and underscores.
---@field kind SG.ItemKind What the game treats it as, such as "seed" or "relic".

---@class SG.AssetItem : SG.Item
---@field local_id string The id passed to sg.register.asset.
---@field owner string The name of the mod that made it.

local function check_options(path, options)
    local name = "sg.register.asset"
    arguments.check(name, "path", path, "string")
    arguments.check(name, "options", options, "table")
    if type(options.id) ~= "string" or not options.id:match("^[%w_]+$") then
        error(name .. ": options.id must be letters, digits and underscores", 4)
    end
    if type(options.kind) ~= "string" or not game_paths.item_families[options.kind] then
        error(name .. ': options.kind must be an item kind, such as "seed"', 4)
    end
end

--- Loads an item asset from a mod's pak as a new item, ready for sg.register.item.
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
    local entry = items.describe(object) --[[@as SG.AssetItem]]
    entry.id = options.id
    entry.local_id = options.id
    entry.kind = options.kind
    entry.owner = owner
    return entry
end

return Asset
