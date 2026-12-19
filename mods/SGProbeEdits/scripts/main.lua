-- Edits one of the game's items, reads the fields back, removes the edit and checks the originals return.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local report = { steps = {}, status = "partial" }

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function fields(object)
    return string.format(
        "name %q, description %q, rarity %s, price %s, can drop %s, effect %s",
        object.ItemName:ToString(),
        object.ItemDescription:ToString(),
        tostring(object.ItemRarity),
        tostring(object.Price),
        tostring(object.bCanDrop),
        util.name(object.GameplayEffect)
    )
end

local function finish()
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete then
        sg.timer.after_frames(30, function()
            local controller = sg.player.controller()
            pcall(function()
                ---@diagnostic disable-next-line: undefined-field
                sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

sg.events.on("catalog_ready", function()
    local ok, err = pcall(function()
        local item = sg.content.items.of_kind("seed")[1]
        local donor = sg.content.items.of_kind("attribute")[1]
        step("item", item.kind .. ":" .. item.id)
        local before = fields(item.object)
        step("before", before)
        local handle = sg.register.edit(item, {
            name = "Edited Name",
            description = "Edited description.",
            rarity = "legendary",
            price = 7,
            can_drop = false,
            effect_from = donor,
        })
        step("edited", fields(item.object))
        handle:remove()
        local after = fields(item.object)
        step("after remove", after)
        step("restored", after == before)
    end)
    if not ok then
        step("error", tostring(err))
    end
    sg.timer.after_frames(60, finish)
end)
