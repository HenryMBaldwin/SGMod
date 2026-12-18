-- SGCheckRegistrationItem: registers the test seed SGCheckRegistration looks for from its own Lua state.
-- Also holds a claim on GetRandomItem, so the check can test claims across mods.

local sg = require("sgmod")

local mod = sg.mod()

sg.hooks.native(sg.game.paths.functions.get_random_item, { after = function() end, mutates = true })

sg.events.on("catalog_ready", function()
    local source = sg.content.items.get("seed", "HealStatBuff")
    if not source then
        mod.log:error("the HealStatBuff seed is missing from this game version")
        return
    end
    local seed, err = sg.register.clone(source, {
        id = "TestSeed",
        name = "SGMod Test Seed",
        rarity = "rare",
        effect_from = sg.content.items.get("weed", "Swiftness"),
    })
    if not seed then
        mod.log:error("%s", err)
        return
    end
    local ok, register_error = sg.register.item(seed)
    if not ok then
        mod.log:error("%s", register_error)
    end
end)
