local paths = require("sgmod.paths")
local util = require("sgmod.util")

local Log = {}
Log.LEVELS = { debug = 1, info = 2, warn = 3, error = 4 }
Log.level = Log.LEVELS.info

local Logger = {}
Logger.__index = Logger

-- Truncates logs/<name>.log; every line goes to the console and the file.
function Log.new(name)
    local logger = setmetatable({ name = name, file = paths.logs .. "/" .. name .. ".log" }, Logger)
    util.write_file(logger.file, "")
    return logger
end

function Logger:write(level, format, ...)
    if Log.LEVELS[level] < Log.level then
        return
    end
    local ok, message = pcall(string.format, format, ...)
    if not ok then
        message = tostring(format)
    end
    local prefix = level == "info" and "" or (level:upper() .. ": ")
    local line = string.format("[%s] %s%s", self.name, prefix, message)
    pcall(print, line .. "\n")
    pcall(util.append_file, self.file, os.date("%H:%M:%S ") .. line .. "\n")
end

function Logger:debug(...)
    self:write("debug", ...)
end
function Logger:info(...)
    self:write("info", ...)
end
function Logger:warn(...)
    self:write("warn", ...)
end
function Logger:error(...)
    self:write("error", ...)
end

Log.core = Log.new("SGCore")

return Log
