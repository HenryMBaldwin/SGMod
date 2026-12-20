--- New curses from curse assets in a mod's pak.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Curses = {}

---@class SG.Curse
---@field active boolean False once removed.
---@field asset string The curse asset's path.
---@field object any The curse asset.
---@field owner string
local Curse = {}
Curse.__index = Curse

local registered = {}
local unload_registered = false

local function manager()
    return require("sgmod.find").first(game_paths.short_name(game_paths.classes.asset_manager))
end

-- The game's curse list as a Lua list, without the object at address.
local function without(list, address)
    local kept = {}
    for _, curse in ipairs(util.list(list)) do
        if util.address(curse) ~= address then
            kept[#kept + 1] = curse
        end
    end
    return kept
end

--- Takes the curse out of the game's list. Safe to call more than once.
function Curse:remove()
    if not self.active then
        return
    end
    self.active = false
    registered[self.asset] = nil
    local asset_manager = manager()
    if util.valid(asset_manager) then
        pcall(function()
            asset_manager.Curses = without(asset_manager.Curses, util.address(self.object))
        end)
    end
end

--- Adds a curse asset from the mod's pak to the curses the game rolls from when a run starts. Runs on the host.
--- The asset's weight and conditions decide when the game picks it, as for the game's own curses.
---@param asset string The curse asset's full path, such as "/Game/Mods/MyMod/CA_Frost.CA_Frost".
---@return SG.Curse? curse
---@return string? err
function Curses.curse(asset)
    arguments.check("sg.register.curse", "asset", asset, "string")
    return Curses.add(require("sgmod.mod").find_name() or "unknown", asset)
end

--- Curses.curse for the named mod, with arguments already checked.
---@param owner string
---@param asset string
---@return SG.Curse? curse
---@return string? err
function Curses.add(owner, asset)
    if registered[asset] then
        return nil, string.format("%s already added %s", registered[asset].owner, asset)
    end
    local asset_manager = manager()
    if not util.valid(asset_manager) then
        return nil, "NG_AssetManager not found"
    end
    local object = assets.load(asset)
    if not util.valid(object) then
        return nil, "no curse asset at " .. asset
    end
    if util.safe(function()
        return object.Conditions
    end) == nil then
        return nil, string.format("%s is a %s, not a curse asset", asset, util.class_name(object) or "?")
    end
    local ok, err = pcall(function()
        local curses = without(asset_manager.Curses, util.address(object))
        curses[#curses + 1] = object
        asset_manager.Curses = curses
    end)
    if not ok then
        return nil, string.format("could not add %s: %s", asset, tostring(err))
    end
    local curse = setmetatable({ active = true, asset = asset, object = object, owner = owner }, Curse)
    registered[asset] = curse
    if not unload_registered then
        unload_registered = true
        require("sgmod.unload").add(function()
            for _, each in pairs(registered) do
                each:remove()
            end
        end)
    end
    log.core:info("added the curse %s for %s", asset, owner)
    return curse
end

return Curses
