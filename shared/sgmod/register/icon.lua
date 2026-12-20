--- Item icons: textures from a mod's pak or the game, set by path.

local game_paths = require("sgmod.game.paths")
local util = require("sgmod.core.util")

local Icon = {}

--- A reference to the texture at path for an item's SoftItemIcon, or nil and why not.
---@param path string Full object path, such as "/Game/Mods/MyMod/T_Icon.T_Icon".
---@return any? reference
---@return string? err
function Icon.reference(path)
    local texture = require("sgmod.assets").load(path)
    if not texture then
        return nil, "no texture at " .. path
    end
    local class_name = util.safe(function()
        return util.name(texture:GetClass())
    end)
    if not (class_name and class_name:find("Texture2D", 1, true)) then
        return nil, string.format("%s is a %s, not a texture", path, tostring(class_name))
    end
    local library = StaticFindObject(game_paths.objects.system_library)
    ---@diagnostic disable-next-line: undefined-field
    return library:Conv_ObjectToSoftObjectReference(texture)
end

return Icon
