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
Sgmod.game = { paths = require("sgmod.game.paths") }
Sgmod.player = require("sgmod.player")
Sgmod.events = require("sgmod.events")
Sgmod.ui = require("sgmod.ui")
Sgmod.interactable = require("sgmod.interactable")
Sgmod.offers = { rule = require("sgmod.offers").rule }
Sgmod.enemies = {
    stats = require("sgmod.enemies").stats,
    edit = require("sgmod.enemies").edit,
}
Sgmod.content = {
    items = require("sgmod.content.items"),
    deities = require("sgmod.content.deities"),
    section = require("sgmod.content.sections").read,
}
Sgmod.register = {
    item = require("sgmod.register.items").item,
    kind = require("sgmod.register.kinds").declare,
    curse = require("sgmod.register.curses").curse,
    deity = require("sgmod.register.deities").deity,
    encounter = require("sgmod.register.encounters").encounter,
    drop = require("sgmod.register.drops").drop,
    edit = require("sgmod.register.edits").edit,
}
Sgmod.unlocks = {
    declare = require("sgmod.unlocks").declare,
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
