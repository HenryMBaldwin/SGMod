-- Gives an unlock declared with kind "seed" and records what the game's pending unlocks and unlock screen hold for it.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 300
local WAIT_FRAMES = 90
local UNLOCK_VIEW = "/Game/UI/Unlocks/W_UnlockView.W_UnlockView_C"
local report = { steps = {}, status = "partial", cards = {} }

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

local function pending()
    ---@type any
    local state = sg.player.state()
    local names = {}
    for _, tag in ipairs(util.list(state:GetPendingUnlocks())) do
        names[#names + 1] = util.unwrap(tag).TagName:ToString()
    end
    return names
end

local function item_for(tag)
    ---@diagnostic disable-next-line: undefined-field
    local item = sg.assets.find(sg.game.paths.objects.item_library):GetItemAssetFromProgressionTag(tags.struct(tag), {})
    return util.valid(item) and (util.name(item) .. " / " .. item.ItemName:ToString()) or "none"
end

local function open_views()
    return #(FindAllOf("W_UnlockView_C") or {})
end

local function open_unlock_view(unlocks)
    ---@type any
    local controller = sg.player.controller()
    local container = {}
    for index, name in ipairs(unlocks) do
        container[index] = tags.struct(name)
    end
    ---@diagnostic disable-next-line: undefined-field
    local view = sg.assets.find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"):PushContentToLayer_ForPlayer(
        controller.Player,
        tags.struct("UI.Layer.GameMenu"),
        sg.assets.load(UNLOCK_VIEW)
    )
    view:OnNativeInitWithTags({ GameplayTags = container })
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        local unlock = sg.unlocks.tag("SGProbeUnlockCard", "Thorn")
        step("unlock tag", unlock)
        attempt("item for the tag", function()
            return item_for(unlock)
        end)
        sg.hooks.blueprint("/Game/UI/Unlocks/W_UnlockItem.W_UnlockItem_C:Init", {
            after = function(_, _, tag)
                report.cards[#report.cards + 1] = util.safe(function()
                    return tag:get().TagName:ToString()
                end) or "?"
            end,
        })
        step("held at start", sg.unlocks.has("Thorn"))
        step("pending at start", table.concat(pending(), ", "))
        step("unlock views open at start", open_views())
        attempt("grant", function()
            local granted, reason = sg.unlocks.grant("Thorn", nil, { message = "Thorn Seed" })
            return tostring(granted) .. " " .. tostring(reason)
        end)
        sg.timer.after_frames(WAIT_FRAMES, function()
            step("held after grant", sg.unlocks.has("Thorn"))
            local waiting = pending()
            step("pending after grant", table.concat(waiting, ", "))
            step("unlock views open after grant", open_views())
            step("cards made by the game", table.concat(report.cards, ", "))
            if open_views() == 0 and #waiting > 0 then
                attempt("open the unlock screen with the pending unlocks", function()
                    open_unlock_view(waiting)
                end)
            end
            sg.timer.after(2500, function()
                step("cards", table.concat(report.cards, ", "))
                finish()
            end)
        end)
    end)
end)
