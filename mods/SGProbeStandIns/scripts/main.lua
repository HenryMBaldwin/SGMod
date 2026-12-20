-- Loads an item and effect built against stand-ins of the game's classes, equips the item and records what changes.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

local ITEM = "/Game/Mods/SGProbeStandIns/Item_ProbeFused.Item_ProbeFused"
local SETTLE_FRAMES = 60

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or result) or ("error: " .. tostring(result)))
    return ok and result or nil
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

local function attributes()
    ---@type any
    local state = sg.player.state()
    local set = state.PlayerAttributeSet
    return string.format("Swiftness %s, Strength %s", set.Swiftness.CurrentValue, set.Strength.CurrentValue)
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        ---@type any
        local item = attempt("load item", function()
            return sg.assets.load(ITEM)
        end)
        if not util.valid(item) then
            return finish()
        end
        attempt("item class", function()
            return item:GetClass():GetFullName()
        end)
        attempt("item tag", function()
            return item.ItemTag.TagName:ToString()
        end)
        attempt("item name", function()
            return item.ItemName:ToString()
        end)
        attempt("price", function()
            return item.Price
        end)
        attempt("prayer tag", function()
            return item.PrayerTag.TagName:ToString()
        end)
        attempt("can drop", function()
            return item.bCanDrop
        end)
        attempt("effect class", function()
            return item.GameplayEffect:GetFullName()
        end)
        attempt("effect parent", function()
            return item.GameplayEffect:GetSuperStruct():GetFullName()
        end)
        attempt("effect modifiers", function()
            local defaults = item.GameplayEffect:GetCDO()
            local parts = {}
            for _, modifier in ipairs(util.list(defaults.Modifiers)) do
                parts[#parts + 1] = string.format(
                    "%s op %s by %s",
                    tostring(modifier.Attribute.AttributeName:ToString()),
                    tostring(modifier.ModifierOp),
                    tostring(modifier.ModifierMagnitude.ScalableFloatMagnitude.Value)
                )
            end
            return #parts
                .. ": "
                .. table.concat(parts, "; ")
                .. "; duration policy "
                .. tostring(defaults.DurationPolicy)
        end)
        attempt("attributes before", attributes)
        attempt("equip", function()
            ---@type any
            local state = sg.player.state()
            state:EquipItem(item, 1, false)
        end)
        sg.timer.after_frames(SETTLE_FRAMES, function()
            attempt("attributes with the item", attributes)
            attempt("unequip", function()
                ---@type any
                local state = sg.player.state()
                state:UnEquipItem(item, 1)
            end)
            sg.timer.after_frames(SETTLE_FRAMES, function()
                attempt("attributes after", attributes)
                finish()
            end)
        end)
    end)
end)
