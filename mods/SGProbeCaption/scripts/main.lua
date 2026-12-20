-- Records the caption the game's unlock screen shows for unlocks declared with one, in content.json and in Lua.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 300
local WAIT_FRAMES = 90
local UNLOCK_VIEW = "/Game/UI/Unlocks/W_UnlockView.W_UnlockView_C"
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

local function game_unlock(kind)
    for _, entry in ipairs(sg.content.items.of_kind(kind)) do
        local name = util.safe(function()
            return entry.object.UnlockedTag.TagName:ToString()
        end)
        if name and name:find("^Progression%.") and not name:find("%.Mod%.") then
            return name
        end
    end
end

-- This Lua state adds a caption to an unlock from content.json, whose captions the loader's state holds.
sg.unlocks.declare("Bloom", { card = "seed", caption = "Declared in Lua" })

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        local names = {}
        for _, id in ipairs({ "Thorn", "Root", "Plain", "Bloom" }) do
            names[#names + 1] = sg.unlocks.tag("SGProbeCaption", id)
        end
        step("unlock tags", table.concat(names, ", "))
        local calling = game_unlock("calling")
        local seed = game_unlock("seed")
        step("game unlocks", tostring(calling) .. ", " .. tostring(seed))
        attempt("open the unlock screen", function()
            names[#names + 1] = calling
            names[#names + 1] = seed
            open_unlock_view(names)
        end)
        sg.timer.after(2500, function()
            ---@type any
            local view = FindFirstOf("W_UnlockView_C")
            step("view", util.valid(view) and view:GetFullName() or "none")
            local children = util.list(view.ScrollBox:GetAllChildren())
            step("children", #children)
            for index, child in ipairs(children) do
                local card = util.unwrap(child)
                local name = util.safe(function()
                    return card.ProgressionTag.TagName:ToString()
                end)
                step("child " .. index, tostring(name))
                if name then
                    step("note before", view.UnlockNote:GetText():ToString())
                    view:ScrollItemIntoView(card)
                    step("scrolled to", name)
                    step("caption of " .. name, view.UnlockNote:GetText():ToString())
                end
            end
            sg.timer.after_frames(WAIT_FRAMES, finish)
        end)
    end)
end)
