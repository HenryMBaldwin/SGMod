local paths = require("sgmod.paths")
local util = require("sgmod.util")

local M = {}
M.LEVELS = { debug = 1, info = 2, warn = 3, error = 4 }
M.level = M.LEVELS.info

local Logger = {}
Logger.__index = Logger

-- Truncates logs/<name>.log; every line goes to the console and the file.
function M.new(name)
    local self = setmetatable({ name = name, file = paths.logs .. "/" .. name .. ".log" }, Logger)
    util.write_file(self.file, "")
    return self
end

function Logger:write(level, fmt, ...)
    if M.LEVELS[level] < M.level then return end
    local ok, msg = pcall(string.format, fmt, ...)
    if not ok then msg = tostring(fmt) end
    local tag = level == "info" and "" or (level:upper() .. ": ")
    local line = string.format("[%s] %s%s", self.name, tag, msg)
    pcall(print, line .. "\n")
    pcall(util.append_file, self.file, os.date("%H:%M:%S ") .. line .. "\n")
end

function Logger:debug(...) self:write("debug", ...) end
function Logger:info(...) self:write("info", ...) end
function Logger:warn(...) self:write("warn", ...) end
function Logger:error(...) self:write("error", ...) end

M.core = M.new("SGCore")

return M
