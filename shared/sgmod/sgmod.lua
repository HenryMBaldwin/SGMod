--- Entry point for SG mods: require("sgmod") resolves here through UE4SS's shared/?/?.lua search path.

local Sgmod = {}

--- SDK version. A mod that needs newer features can check it.
Sgmod.VERSION = 1

Sgmod.log = require("sgmod.log")
Sgmod.timer = require("sgmod.timer")
Sgmod.hooks = require("sgmod.hooks")
Sgmod.input = require("sgmod.input")
Sgmod.find = require("sgmod.find")
Sgmod.assets = require("sgmod.assets")
Sgmod.capabilities = require("sgmod.capabilities")
Sgmod.claims = require("sgmod.claims")
Sgmod.selfcheck = require("sgmod.selfcheck")
Sgmod.game = { paths = require("sgmod.game.paths") }
Sgmod.player = require("sgmod.player")

--- Returns the calling mod's logger, config and saved state, creating them on first use.
---@param options (SG.ModOptions|string)? A table of options, or the mod's folder name.
---@return SG.ModContext
function Sgmod.mod(options)
    return require("sgmod.mod").get(options)
end

Sgmod.on_construct = require("sgmod.construct").on_construct
Sgmod.on_unload = require("sgmod.unload").add

return Sgmod
