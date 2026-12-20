--- The line the game's unlock screen shows under a mod unlock's card, kept in SGMod's string table.

local game_paths = require("sgmod.game.paths")
local string_tables = require("sgmod.string_tables")

local Captions = {}

-- SGMod's edited copy of the unlock screen reads this table by the unlock's tag.
local TABLE = "/Game/Mods/SGMod/UnlockCaptions.UnlockCaptions"

-- captions[tag] is the text this Lua state declared.
local captions = {}
local hook

--- Sets the caption for an unlock's tag. The table is filled each time the unlock screen opens.
---@param tag string
---@param text string
function Captions.set(tag, text)
    captions[tag] = text
    if not hook then
        hook = require("sgmod.hooks").blueprint(game_paths.assets.unlock_view_init, {
            after = function()
                string_tables.write(TABLE, captions)
            end,
        })
    end
end

return Captions
