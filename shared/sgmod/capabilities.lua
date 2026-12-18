--- Which engine features this install supports, detected from UE4SS's globals and files.

local paths = require("sgmod.paths")
local util = require("sgmod.util")

local Capabilities = {}

local SIGNATURE_FILE = "/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
local SETTINGS_FILE = "/UE4SS-settings.ini"

local blueprint_result

local function detect_blueprint_hooks()
    local settings = util.read_file(paths.ue4ss_directory .. SETTINGS_FILE)
    if not settings then
        return false, "could not read UE4SS-settings.ini"
    end
    local setting = settings:match("\nHookProcessLocalScriptFunction%s*=%s*(%d+)")
        or settings:match("^HookProcessLocalScriptFunction%s*=%s*(%d+)")
    if setting ~= "1" then
        return false, "HookProcessLocalScriptFunction is not enabled in UE4SS-settings.ini"
    end
    if not util.read_file(paths.ue4ss_directory .. SIGNATURE_FILE) then
        return false, "the Serpent's Gaze ProcessLocalScriptFunction signature is not installed"
    end
    return true, nil
end

--- Whether hooks on /Game/ Blueprint functions can work, and if not, why.
--- Detected once from the settings file and the signature file; UE4SS exposes no runtime flag.
---@return boolean available
---@return string? reason Why Blueprint hooks are unavailable.
function Capabilities.blueprint_hooks()
    if blueprint_result == nil then
        local available, reason = detect_blueprint_hooks()
        blueprint_result = { available = available, reason = reason }
    end
    return blueprint_result.available, blueprint_result.reason
end

--- Whether frame-based timers can run.
---@return boolean
function Capabilities.engine_tick()
    return rawget(_G, "EngineTickAvailable") == true
end

return Capabilities
