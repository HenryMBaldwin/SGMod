--- Every Serpent's Gaze class, function, object and map name the SDK uses, from game/generated/paths.lua.

local generated = require("sgmod.game.generated.paths")

local GamePaths = {}

GamePaths.classes = generated.classes
GamePaths.functions = generated.functions
GamePaths.objects = generated.objects

--- Map names as the world reports them, not asset paths.
GamePaths.maps = generated.maps

--- Item kind to the family in its gameplay tag, such as seed to "Seed" in Item.Seed.KillHeal.
---@type table<string, string>
GamePaths.item_families = generated.item_families

--- The short name FindAllOf and FindFirstOf take: the part after the last dot.
---@param path string
---@return string
function GamePaths.short_name(path)
    return path:match("%.([^.:]+)$") or path
end

return GamePaths
