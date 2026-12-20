--- Entry point for SG mods: require("sgmod").

local Sgmod = {}

--- SGMod version, pre-1.0 semver: a minor version may change the API.
Sgmod.VERSION = "0.1.1"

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
Sgmod.events = require("sgmod.events")
Sgmod.ui = require("sgmod.ui")
Sgmod.interactable = require("sgmod.interactable")
Sgmod.content = {
    items = require("sgmod.content.items"),
    deities = require("sgmod.content.deities"),
    section = require("sgmod.content.sections").read,
}
Sgmod.register = {
    clone = require("sgmod.register.clone").item,
    asset = require("sgmod.register.asset").item,
    item = require("sgmod.register.items").item,
    unlock = require("sgmod.unlocks").declare,
    drop = require("sgmod.register.drops").drop,
    edit = require("sgmod.register.edits").edit,
}
Sgmod.unlocks = {
    tag = require("sgmod.unlocks").tag,
    has = require("sgmod.unlocks").has,
    grant = require("sgmod.unlocks").grant,
    recorded = require("sgmod.unlocks").recorded,
    players = require("sgmod.unlocks").players,
}

--- Returns the calling mod's logger, config and saved state, creating them on first use.
---@param options (SG.ModOptions|string)? A table of options, or the mod's folder name.
---@return SG.ModContext
function Sgmod.mod(options)
    return require("sgmod.mod").get(options)
end

Sgmod.on_construct = require("sgmod.construct").on_construct
Sgmod.on_unload = require("sgmod.unload").add
Sgmod.attach = require("sgmod.attach").actor

return Sgmod
