--- Every Serpent's Gaze class, function, object and map name the SDK uses, from game/generated/paths.lua.

local generated = require("sgmod.game.generated.paths")

local GamePaths = {}

GamePaths.classes = generated.classes
GamePaths.functions = generated.functions
GamePaths.objects = generated.objects

--- Map names as the world reports them, not asset paths.
GamePaths.maps = generated.maps

--- Blueprint assets the game loads on demand and their functions, by full path.
GamePaths.assets = generated.assets

--- Item kind to the family in its gameplay tag, such as seed to "Seed" in Item.Seed.KillHeal.
---@type table<string, string>
GamePaths.item_families = generated.item_families

local names
local function name_index()
    names = names or require("sgmod.game.generated.names")
    return names
end

local function function_listed(functions, function_name)
    for _, listed in ipairs(functions or {}) do
        if listed == function_name then
            return true
        end
    end
    return false
end

--- The full path of one of the game's classes, from a short name such as "NG_PlayerState".
--- A path that starts with / is returned as it is.
---@param name SG.ClassName|string
---@return string? path
---@return string? err
function GamePaths.class_path(name)
    if name:sub(1, 1) == "/" then
        return name
    end
    local path = name_index().classes[name]
    if not path then
        return nil, string.format("%q is not one of the game's classes; pass its full path", name)
    end
    return path
end

--- The full path of one of the game's functions, from a short name such as "NG_PlayerState:EquipItem".
--- A path that starts with / is returned as it is.
---@param name SG.FunctionName|string
---@return string? path
---@return string? err
function GamePaths.function_path(name)
    if name:sub(1, 1) == "/" then
        return name
    end
    local class_name, function_name = name:match("^([^:]+):(.+)$")
    local class = class_name and name_index().classes[class_name]
    if not class or not function_listed(name_index().functions[class_name], function_name) then
        return nil,
            string.format(
                '%q is not one of the game\'s functions; use "Class:Function", such as "NG_PlayerState:EquipItem", or a full path',
                name
            )
    end
    return class .. ":" .. function_name
end

--- The short name FindAllOf and FindFirstOf take: the part after the last dot.
---@param path string
---@return string
function GamePaths.short_name(path)
    return path:match("%.([^.:]+)$") or path
end

return GamePaths
