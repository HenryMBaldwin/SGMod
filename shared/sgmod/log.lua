--- Named loggers that write each line to the UE4SS console and, when given a file, to that file.

local util = require("sgmod.core.util")

---@alias SG.LogLevel "debug"|"info"|"warn"|"error"

---@class SG.Logger
---@field name string
---@field file string? Console only when nil.
---@field level SG.LogLevel? Overrides the default level when set.
local Logger = {}
Logger.__index = Logger

local Log = {}

--- Severity order used for filtering.
Log.LEVELS = { debug = 1, info = 2, warn = 3, error = 4 }

--- Level used by loggers that have not set their own. Lines below it are dropped.
---@type SG.LogLevel
Log.default_level = "info"

--- Sets the level used by loggers that have not set their own.
---@param level SG.LogLevel
---@return boolean ok False if the level name is unknown.
function Log.set_default_level(level)
    if not Log.LEVELS[level] then
        return false
    end
    Log.default_level = level
    return true
end

--- Creates a logger. A given file is truncated.
---@param name string Shown in each line.
---@param file string? Path of the log file. Nil logs to the console only.
---@return SG.Logger
function Log.new(name, file)
    local logger = setmetatable({ name = name, file = file }, Logger)
    if file then
        util.write_file(file, "")
    end
    return logger
end

--- Makes logger the SDK's own logger, so SDK messages land in the mod's log.
---@param logger SG.Logger
function Log.use_as_core(logger)
    Log.core = logger
end

--- Sets this logger's level. Pass nil to follow the default level again.
---@param level SG.LogLevel?
---@return boolean ok False if the level name is unknown.
function Logger:set_level(level)
    if level ~= nil and not Log.LEVELS[level] then
        return false
    end
    self.level = level
    return true
end

--- Formats and writes one line. Prefer the level methods below.
---@param level SG.LogLevel
---@param format string A string.format pattern.
---@param ... any
function Logger:write(level, format, ...)
    local threshold = Log.LEVELS[self.level or Log.default_level]
    if Log.LEVELS[level] < threshold then
        return
    end
    local ok, message = pcall(string.format, format, ...)
    if not ok then
        message = tostring(format)
    end
    local prefix = level == "info" and "" or (level:upper() .. ": ")
    local line = string.format("[%s] %s%s", self.name, prefix, message)
    pcall(print, line .. "\n")
    -- print() is unreliable inside native hook callbacks, so the file is the record.
    if self.file then
        pcall(util.append_file, self.file, os.date("%H:%M:%S ") .. line .. "\n")
    end
end

--- Writes a debug line. Hidden at the default level.
---@param format string
---@param ... any
function Logger:debug(format, ...)
    self:write("debug", format, ...)
end

--- Writes an info line.
---@param format string
---@param ... any
function Logger:info(format, ...)
    self:write("info", format, ...)
end

--- Writes a warning line.
---@param format string
---@param ... any
function Logger:warn(format, ...)
    self:write("warn", format, ...)
end

--- Writes an error line.
---@param format string
---@param ... any
function Logger:error(format, ...)
    self:write("error", format, ...)
end

--- The SDK's own logger. Console only until a mod calls use_as_core.
Log.core = Log.new("sgmod")

return Log
