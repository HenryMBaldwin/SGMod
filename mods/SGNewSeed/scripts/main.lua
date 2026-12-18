-- SGNewSeed: adds the Quickening seed, which raises Dexterity, to the seeds the game offers.

local sg = require("sgmod")

local mod = sg.mod()

sg.events.on("catalog_ready", function()
    local source = sg.content.items.get("seed", "HealStatBuff")
    if not source then
        mod.log:error("the HealStatBuff seed is missing from this game version")
        return
    end
    local seed, err = sg.register.clone(source, {
        id = "Quickening",
        name = "Quickening",
        description = "Gain 1 Dexterity.",
        rarity = "rare",
        price = 275,
        effect_from = sg.content.items.get("weed", "Swiftness"),
    })
    if not seed then
        mod.log:error("%s", err)
        return
    end
    local ok, register_error = sg.register.item(seed)
    if not ok then
        mod.log:error("%s", register_error)
        return
    end
    mod.log:info("added %s as %s", seed.name, seed.tag)
end)
