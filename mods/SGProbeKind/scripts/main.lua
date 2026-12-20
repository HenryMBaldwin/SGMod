-- Adds an item of a kind the mod declares and records how the game's item registry, queries and equipping treat it.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 300
local KIND = "SGProbeKind.hat"
local FAMILY = "Item.Mod.SGProbeKind.hat"
local report = { steps = {}, status = "partial" }

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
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

local function library()
    return sg.assets.find(sg.game.paths.objects.item_library)
end

-- How many items the game returns for a tag family, and whether item is among them.
local function game_query(family, item)
    ---@diagnostic disable-next-line: undefined-field
    local found =
        util.list(library():GetItems(sg.player.state(), { GameplayTags = { tags.struct(family) } }, {}, false, true))
    local holds = false
    for _, object in ipairs(found) do
        holds = holds or util.address(util.unwrap(object)) == util.address(item.object)
    end
    return #found .. (holds and ", with the item" or ", without the item")
end

local function strength()
    ---@type any
    local state = sg.player.state()
    return state.PlayerAttributeSet.Strength.CurrentValue
end

local function equipped(item)
    for _, object in ipairs(sg.player.equipped_objects()) do
        if util.address(util.unwrap(object)) == util.address(item.object) then
            return true
        end
    end
    return false
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        local item = sg.content.items.get(KIND, "SGProbeKind_Crown")
        step("item", item and (item.tag .. " kind " .. item.kind .. " name " .. tostring(item.name)) or "none")
        if not item then
            return finish()
        end
        step("items of the kind", #sg.content.items.of_kind(KIND))
        attempt("the game's items under the kind's family", function()
            return game_query(FAMILY, item)
        end)
        attempt("the game's items under Item.Weed", function()
            return game_query("Item.Weed", item)
        end)
        attempt("the game's item for the unlock", function()
            local unlock = sg.unlocks.tag("SGProbeKind", "Crown")
            ---@diagnostic disable-next-line: undefined-field
            local found = library():GetItemAssetFromProgressionTag(tags.struct(unlock), {})
            return unlock .. " gives " .. tostring(util.valid(found) and util.name(found) or "none")
        end)
        step("Strength before", strength())
        attempt("equip", function()
            ---@type any
            local state = sg.player.state()
            state:EquipItem(item.object, 1, false)
        end)
        sg.timer.after_frames(60, function()
            step("Strength with the item", strength())
            attempt("equipped", function()
                return equipped(item)
            end)
            attempt("unequip", function()
                ---@type any
                local state = sg.player.state()
                state:UnEquipItem(item.object, 1)
            end)
            sg.timer.after_frames(60, function()
                step("Strength after unequipping", strength())
                local plain = sg.content.items.get(KIND, "SGProbeKind_Plain")
                step("plain item", plain and (plain.tag .. " name " .. tostring(plain.name)) or "none")
                if not plain then
                    return finish()
                end
                attempt("equip the plain item", function()
                    ---@type any
                    local state = sg.player.state()
                    state:EquipItem(plain.object, 1, false)
                end)
                sg.timer.after_frames(60, function()
                    attempt("plain item equipped", function()
                        return equipped(plain)
                    end)
                    step("Strength with the plain item", strength())
                    attempt("unequip the plain item", function()
                        ---@type any
                        local state = sg.player.state()
                        state:UnEquipItem(plain.object, 1)
                    end)
                    sg.timer.after_frames(60, finish)
                end)
            end)
        end)
    end)
end)
