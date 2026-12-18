--- Checks that classes and functions a mod depends on exist in this game build.

local arguments = require("sgmod.core.arguments")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Selfcheck = {}

--- Logs a warning for each path that is not in memory and returns the missing ones.
--- Only meaningful for /Script/ paths and assets known to be loaded: unloaded Blueprints are reported missing.
---@param object_paths string[] Full object paths, such as "/Script/NinjaGarden.NG_PlayerController".
---@return string[] missing
function Selfcheck.require(object_paths)
    arguments.check("sg.selfcheck.require", "object_paths", object_paths, "table")
    local missing = {}
    for _, path in ipairs(object_paths) do
        if not util.valid(StaticFindObject(path)) then
            missing[#missing + 1] = path
            log.core:warn("selfcheck: %s not found; this game version may have changed it", path)
        end
    end
    return missing
end

return Selfcheck
