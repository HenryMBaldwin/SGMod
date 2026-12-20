--- Which engine features this install supports, detected from UE4SS's globals and files.

local paths = require("sgmod.core.paths")
local util = require("sgmod.core.util")

local Capabilities = {}

local SIGNATURE_FILE = "/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
local SETTINGS_FILE = "/UE4SS-settings.ini"

local blueprint_result

-- The value of key in the [Hooks] section of an INI file's text, or nil.
local function hooks_setting(settings, key)
    local in_hooks = false
    for line in (settings .. "\n"):gmatch("([^\r\n]*)\r?\n") do
        local section = line:match("^%s*%[([^%]]+)%]%s*$")
        if section then
            in_hooks = section == "Hooks"
        elseif in_hooks then
            local name, value = line:match("^%s*([%w_]+)%s*=%s*(%d+)")
            if name == key then
                return value
            end
        end
    end
    return nil
end

local function detect_blueprint_hooks()
    local settings = util.read_file(paths.ue4ss_directory .. SETTINGS_FILE)
    if not settings then
        return false, "could not read UE4SS-settings.ini"
    end
    local setting = hooks_setting(settings, "HookProcessLocalScriptFunction")
    if setting ~= "1" then
        return false, "HookProcessLocalScriptFunction is not enabled in the [Hooks] section of UE4SS-settings.ini"
    end
    if not util.read_file(paths.ue4ss_directory .. SIGNATURE_FILE) then
        return false, "the Serpent's Gaze ProcessLocalScriptFunction signature is not installed"
    end
    return true, nil
end

--- Whether hooks on /Game/ Blueprint functions can work, and if not, why.
--- Detected once from UE4SS-settings.ini and the signature file.
---@return boolean available
---@return string? reason Why Blueprint hooks are unavailable.
function Capabilities.blueprint_hooks()
    if blueprint_result == nil then
        local available, reason = detect_blueprint_hooks()
        blueprint_result = { available = available, reason = reason }
    end
    return blueprint_result.available, blueprint_result.reason
end

--- Whether one of SGMod's edited copies of a game Blueprint is installed. The tool leaves a copy out when the game's
--- files have changed since it was made.
---@param pak string The copy's pak name, such as "SGModPrayerStatue_P".
---@return boolean
function Capabilities.edited_copy(pak)
    local file = io.open(paths.library_paks_directory .. "/" .. pak .. ".utoc", "rb")
    if file then
        file:close()
    end
    return file ~= nil
end

--- Whether frame-based timers can run.
---@return boolean
function Capabilities.engine_tick()
    return rawget(_G, "EngineTickAvailable") == true
end

return Capabilities
