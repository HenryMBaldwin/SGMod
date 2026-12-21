-- Rolls and equips the seeds of the installed SGFusedRoot and SGNewSeed examples and records the player's stats.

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

local EXAMPLES = { "SGFusedRoot_FusedRoot", "SGNewSeed_Quickening" }
local ROLLS = 2000

-- How many of ROLLS draws of the seed chest's roll gave the item.
local function rolls_of(item)
    local library = sg.assets.find("/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary") --[[@as any]]
    local require_tags = { GameplayTags = { require("sgmod.core.tags").struct("Item.Seed") }, ParentTags = {} }
    local count = 0
    for _ = 1, ROLLS do
        local rolled = library:GetRandomItem(sg.player.controller(), require_tags, {}, true, true)
        if util.valid(rolled) and util.address(rolled) == util.address(item.object) then
            count = count + 1
        end
    end
    return count
end

local function check(index)
    local id = EXAMPLES[index]
    if not id then
        return finish()
    end
    local item = sg.content.items.get("seed", id) --[[@as any]]
    if not item then
        step(id, "not in the catalog")
        return check(index + 1)
    end
    step(id, string.format("%s, %s, price %s, tag %s", item.name, item.description, item.price, item.tag))
    step(
        id .. " deity and icon",
        string.format(
            "%s, %s",
            tostring(item.deity),
            tostring(util.safe(function()
                return sg.assets
                    .find("/Script/Engine.Default__KismetSystemLibrary")
                    :Conv_SoftObjectReferenceToString(item.object.SoftItemIcon)
                    :ToString()
            end))
        )
    )
    step(id .. " rolls", string.format("%d of %d", rolls_of(item), ROLLS))
    step(id .. " stats before", stats())
    ---@type any
    local state = sg.player.state()
    state:EquipItem(item.object, 1, false)
    sg.timer.after_frames(EQUIP_FRAMES, function()
        step(id .. " stats with the seed", stats())
        state:UnEquipItem(item.object, 1)
        sg.timer.after_frames(EQUIP_FRAMES, function()
            step(id .. " stats after", stats())
            check(index + 1)
        end)
    end)
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        check(1)
    end)
end)
