-- Equips the seed from the installed SGFusedRoot example and records the player's stats before and after.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

local SETTLE_FRAMES = 120
local EQUIP_FRAMES = 60

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        ---@diagnostic disable-next-line: undefined-field
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

local function stats()
    ---@type any
    local state = sg.player.state()
    local set = state.PlayerAttributeSet
    return string.format("Dexterity %s, Strength %s", set.Swiftness.CurrentValue, set.Strength.CurrentValue)
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        local item = sg.content.items.get("seed", "SGFusedRoot_FusedRoot")
        if not item then
            step("item", "the example's seed is not in the catalog")
            return finish()
        end
        step("item", string.format("%s, %s, price %s, tag %s", item.name, item.description, item.price, item.tag))
        step("stats before", stats())
        ---@type any
        local state = sg.player.state()
        state:EquipItem(item.object, 1, false)
        sg.timer.after_frames(EQUIP_FRAMES, function()
            step("stats with the seed", stats())
            state:UnEquipItem(item.object, 1)
            sg.timer.after_frames(EQUIP_FRAMES, function()
                step("stats after", stats())
                finish()
            end)
        end)
    end)
end)
