--- Per-mod logger, config and saved state, found from the folder of the mod that calls in.

local arguments = require("sgmod.core.arguments")
local log = require("sgmod.log")
local paths = require("sgmod.core.paths")
local util = require("sgmod.core.util")

---@class SG.ModContext
---@field name string The mod's folder name under Mods.
---@field paths SG.ModPaths
---@field log SG.Logger
---@field config table Defaults merged with the mod's config.lua.
---@field state table Saved with save_state, loaded from state.lua, or from Steam Cloud with cloud_state.
---@field cloud_state boolean True when state is kept in the game's Steam Cloud saves.
---@field config_defaults table? The defaults passed to the first sg.mod() call.
local ModContext = {}
ModContext.__index = ModContext

---@class SG.ModOptions
---@field name string? The mod's folder name. Found automatically when omitted.
---@field config table? Default config values; the mod's config.lua overrides them. Used on the first call only.
---@field cloud_state boolean? Keep state with the game's saves, which Steam Cloud syncs. Used on the first call only.

local Mod = {}

local cache = {}

local MOD_SCRIPTS_PATTERN = "/[Mm][Oo][Dd][Ss]/([^/]+)/[Ss][Cc][Rr][Ii][Pp][Tt][Ss]/"

local function mod_name_in_path(path)
    local name = path:gsub("\\", "/"):match(MOD_SCRIPTS_PATTERN)
    if name == nil or name:lower() == "shared" then
        return nil
    end
    return name
end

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
function Mod.find_name()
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
    mod.config = util.merge(defaults, user_config or {})
    apply_log_level(mod)
end

local function create(name, cloud_state)
    local mod_paths = paths.for_mod(name)
    local mod = setmetatable({ name = name, paths = mod_paths, cloud_state = false }, ModContext)
    mod.log = log.new(name, mod_paths.log)
    log.use_as_core(mod.log)
    local load_from = mod_paths.state
    if cloud_state then
        local directory = paths.cloud_saves_directory()
        if directory then
            local cloud_path = directory .. "/sgmod_" .. name .. ".sav"
            -- Until the first cloud save, state comes from state.lua.
            if util.read_file(cloud_path) or util.read_file(cloud_path .. ".tmp") then
                load_from = cloud_path
            end
            mod_paths.state = cloud_path
            mod.cloud_state = true
        else
            mod.log:warn("cloud_state: the game's Steam Cloud save folder was not found, so state stays in state.lua")
        end
    end
    local state, err = util.load_table(load_from)
    if err then
        mod.log:error("%s ignored: %s", load_from, err)
    end
    mod.state = state or {}
    return mod
end

--- Returns the calling mod's context, creating it on first use.
--- Later calls return the same object; config defaults passed to them are ignored with a warning.
---@param options (SG.ModOptions|string)? A table of options, or the mod's folder name.
---@return SG.ModContext
function Mod.get(options)
    if type(options) == "string" then
        options = { name = options }
    end
    arguments.check("sg.mod", "options", options, "table", true)
    options = options or {}
    arguments.check("sg.mod", "options.cloud_state", options.cloud_state, "boolean", true)
    local name = options.name or Mod.find_name()
    if not name then
        error('sg.mod: could not find the mod\'s folder; pass its name, sg.mod("MyMod")', 3)
    end
    local mod = cache[name]
    if not mod then
        mod = create(name, options.cloud_state)
        cache[name] = mod
        mod.config_defaults = options.config
        load_config(mod, options.config)
    elseif options.config and options.config ~= mod.config_defaults then
        mod.log:warn("sg.mod: config defaults are applied on the first sg.mod() call only; these were ignored")
    end
    return mod
end

--- Writes mod.state to state.lua, or to the game's Steam Cloud saves with cloud_state.
---@return boolean ok
function ModContext:save_state()
    local ok, err = util.save_table(self.paths.state, self.state)
    if not ok then
        self.log:error("could not save state: %s", err)
    end
    return ok
end

--- Logs the reason and uninstalls this mod: UE4SS destroys its Lua state, hooks and key binds.
---@param reason string
function ModContext:disable(reason)
    self.log:warn("disabling: %s", reason)
    UninstallCurrentMod()
end

return Mod
