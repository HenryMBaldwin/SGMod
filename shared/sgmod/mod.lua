--- Per-mod logger, config and saved state, found from the folder of the mod that calls in.

local log = require("sgmod.log")
local paths = require("sgmod.paths")
local util = require("sgmod.util")

---@class SG.Mod
---@field name string The mod's folder name under Mods.
---@field paths SG.ModPaths
---@field log SG.Logger
---@field config table Defaults merged with the mod's config.lua.
---@field state table Saved with save_state, loaded from state.lua.
local Mod = {}
Mod.__index = Mod

---@class SG.ModOptions
---@field name string? The mod's folder name. Found automatically when omitted.
---@field config table? Default config values; the mod's config.lua overrides them.

local ModModule = {}

local cache = {}

local MOD_SCRIPTS_PATTERN = "/[Mm][Oo][Dd][Ss]/([^/]+)/[Ss][Cc][Rr][Ii][Pp][Tt][Ss]/"

local function mod_name_in_path(path)
    local name = path:gsub("\\", "/"):match(MOD_SCRIPTS_PATTERN)
    if name == nil or name:lower() == "shared" then
        return nil
    end
    return name
end

-- UE4SS gives each mod its own Lua state and appends that mod's scripts folder to package.path.
local function name_from_package_path()
    for entry in package.path:gmatch("[^;]+") do
        local name = mod_name_in_path(entry)
        if name then
            return name
        end
    end
    return nil
end

local function name_from_stack()
    local level = 3
    while true do
        local info = debug.getinfo(level, "S")
        if not info then
            return nil
        end
        if type(info.source) == "string" and info.source:sub(1, 1) == "@" then
            local name = mod_name_in_path(info.source:sub(2))
            if name then
                return name
            end
        end
        level = level + 1
    end
end

--- The calling mod's folder name, from UE4SS's package.path or, failing that, the call stack.
---@return string?
function ModModule.find_name()
    return name_from_package_path() or name_from_stack()
end

local function apply_log_level(mod)
    local level = mod.config.log_level
    if level ~= nil and not mod.log:set_level(level) then
        mod.log:warn("config log_level %q is not one of debug, info, warn, error", tostring(level))
    end
end

local function load_config(mod, defaults)
    local user_config, err = util.load_table(mod.paths.config)
    if err then
        mod.log:error("config.lua ignored: %s", err)
    end
    mod.user_config = user_config or {}
    mod.config = util.merge(defaults, mod.user_config)
    apply_log_level(mod)
end

local function create(name)
    local mod_paths = paths.for_mod(name)
    local mod = setmetatable({ name = name, paths = mod_paths }, Mod)
    mod.log = log.new(name, mod_paths.log)
    log.use_as_core(mod.log)
    local state, err = util.load_table(mod_paths.state)
    if err then
        mod.log:error("state.lua ignored: %s", err)
    end
    mod.state = state or {}
    return mod
end

--- Returns the calling mod's SG.Mod, creating it on first use.
--- Later calls return the same object; passing config defaults again re-merges them.
---@param options (SG.ModOptions|string)? A table of options, or the mod's folder name.
---@return SG.Mod
function ModModule.get(options)
    if type(options) == "string" then
        options = { name = options }
    end
    options = options or {}
    local name = options.name or ModModule.find_name()
    if not name then
        error('sg.mod: could not find the mod\'s folder; pass its name, sg.mod("MyMod")', 3)
    end
    local mod = cache[name]
    if not mod then
        mod = create(name)
        cache[name] = mod
        load_config(mod, options.config)
    elseif options.config then
        load_config(mod, options.config)
    end
    return mod
end

--- Writes mod.state to state.lua.
---@return boolean ok
function Mod:save_state()
    local ok, err = util.save_table(self.paths.state, self.state)
    if not ok then
        self.log:error("could not save state: %s", err)
    end
    return ok
end

--- Logs the reason and uninstalls this mod: UE4SS destroys its Lua state, hooks and key binds.
---@param reason string
function Mod:disable(reason)
    self.log:warn("disabling: %s", reason)
    UninstallCurrentMod()
end

return ModModule
