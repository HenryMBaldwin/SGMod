--- The line the game's unlock screen shows under a mod unlock's card, kept in SGMod's string table.

local assets = require("sgmod.assets")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Captions = {}

-- SGMod's edited copy of the unlock screen reads this table by the unlock's tag.
local TABLE = "/Game/Mods/SGMod/UnlockCaptions.UnlockCaptions"
local ESCAPES = { ["\\"] = "\\\\", ['"'] = '\\"', ["\n"] = "\\n", ["\r"] = "\\r", ["\t"] = "\\t" }

-- captions[tag] is the text this Lua state declared.
local captions = {}
local hook

-- UE4SS hands an engine string back as a Lua string or as a wrapper.
local function plain(value)
    return type(value) == "string" and value or value:ToString()
end

local function cell(text)
    return '"' .. text:gsub('[\\"\n\r\t]', ESCAPES):gsub('"', '""') .. '"'
end

--- The table's rows as the CSV text the engine imports.
---@param rows table<string, string>
---@return string
function Captions.csv(rows)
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

--- Writes this Lua state's captions into the table, keeping other rows. False when the table is not loaded.
---@return boolean written
function Captions.write()
    local asset = assets.find(TABLE)
    ---@type any
    local library = assets.find(game_paths.objects.string_table_library)
    if not asset or not library then
        return false
    end
    local id = library:GetTableId(asset)
    local rows = {}
    for _, key in ipairs(util.list(library:GetKeysFromStringTable(id))) do
        key = plain(key)
        rows[key] = plain(library:GetTableEntrySourceString(id, key))
    end
    local changed = false
    for tag, text in pairs(captions) do
        changed = changed or rows[tag] ~= text
        rows[tag] = text
    end
    -- The import replaces every row, so it carries the rows other Lua states wrote.
    if changed and not library:ImportTableFromCSVString(id, Captions.csv(rows)) then
        log.core:warn("could not write the unlock screen's captions")
    end
    return true
end

--- Sets the caption for an unlock's tag. The table is filled each time the unlock screen opens.
---@param tag string
---@param text string
function Captions.set(tag, text)
    captions[tag] = text
    if not hook then
        hook = require("sgmod.hooks").blueprint(game_paths.assets.unlock_view_init, {
            after = function()
                Captions.write()
            end,
        })
    end
end

return Captions
