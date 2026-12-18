--- Entry point for SG mods: require("sgmod") resolves here through UE4SS's shared/?/?.lua search path.

local Sgmod = {}

--- SDK version. A mod that needs newer features can check it.
Sgmod.VERSION = 1

Sgmod.log = require("sgmod.log")
Sgmod.timer = require("sgmod.timer")

--- Returns the calling mod's logger, config and saved state, creating them on first use.
---@param options (SG.ModOptions|string)? A table of options, or the mod's folder name.
---@return SG.Mod
function Sgmod.mod(options)
    return require("sgmod.mod").get(options)
end

return Sgmod
