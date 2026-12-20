--- Rows in SGMod's own string tables, which its edited copies of the game's Blueprints read.

local assets = require("sgmod.assets")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local StringTables = {}

local ESCAPES = { ["\\"] = "\\\\", ['"'] = '\\"', ["\n"] = "\\n", ["\r"] = "\\r", ["\t"] = "\\t" }

-- UE4SS hands an engine string back as a Lua string or as a wrapper.
local function plain(value)
    return type(value) == "string" and value or value:ToString()
end

local function cell(text)
    return '"' .. text:gsub('[\\"\n\r\t]', ESCAPES):gsub('"', '""') .. '"'
end

--- Rows as the CSV text the engine imports.
---@param rows table<string, string>
---@return string
function StringTables.csv(rows)
    local keys = {}
    for key in pairs(rows) do
        keys[#keys + 1] = key
    end
    table.sort(keys)
    local lines = { "Key,SourceString" }
    for _, key in ipairs(keys) do
        lines[#lines + 1] = cell(key) .. "," .. cell(rows[key])
    end
    return table.concat(lines, "\n") .. "\n"
end

--- Writes rows into the table at path, keeping its other rows. False when the table is not loaded.
---@param path string The table's full path, such as "/Game/Mods/SGMod/UnlockCaptions.UnlockCaptions".
---@param rows table<string, string>
---@return boolean written
function StringTables.write(path, rows)
    local asset = assets.find(path)
    ---@type any
    local library = assets.find(game_paths.objects.string_table_library)
    if not asset or not library then
        return false
    end
    local id = library:GetTableId(asset)
    local held = {}
    for _, key in ipairs(util.list(library:GetKeysFromStringTable(id))) do
        key = plain(key)
        held[key] = plain(library:GetTableEntrySourceString(id, key))
    end
    local changed = false
    for key, text in pairs(rows) do
        changed = changed or held[key] ~= text
        held[key] = text
    end
    -- The import replaces every row, so it carries the rows other Lua states wrote.
    if changed and not library:ImportTableFromCSVString(id, StringTables.csv(held)) then
        log.core:warn("could not write %s", path)
    end
    return true
end

return StringTables
