-- Checks sg.unlocks.grant's reward toast, that the unlock lasts across restarts, and that SGMod restores it after the game drops it.
-- Run it several times: the phase follows from whether the tag is registered, held and recorded.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 240
local WAIT_FRAMES = 60
local UNLOCK = "Progression.Mod.SGHeadwear.Vali"
local report = { steps = {}, status = "partial", toasts = 0 }

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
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

local function recorded()
    return table.concat(sg.unlocks.recorded(), ", ")
end

-- Makes the game write its save by raising the count of the first tag it holds.
local function rewrite_save()
    ---@type any
    local state = sg.player.state()
    local first, count
    state.ProgressionTagMap:ForEach(function(key, value)
        if not first then
            first, count = key:get().TagName:ToString(), value:get()
        end
    end)
    state:ServerAddProgressionTag(tags.struct(first), 1, count + 1, true)
    return first
end

local function check()
    local registered = tags.registered(UNLOCK, "Progression.Mod")
    local held = registered and sg.unlocks.has(UNLOCK)
    step("registered", registered)
    step("held", held)
    step("recorded", recorded())
    if not registered then
        step("phase", "tag missing; making the game write its save")
        local ok, result = pcall(rewrite_save)
        step("rewrite the save", ok and ("raised " .. tostring(result)) or tostring(result))
        return sg.timer.after_frames(WAIT_FRAMES, finish)
    end
    if held then
        step("phase", "held at start")
        return finish()
    end
    if recorded():find(UNLOCK, 1, true) then
        step("phase", "recorded but not held; the loader should have restored it")
        return finish()
    end
    step("phase", "granting with a message")
    sg.hooks.blueprint("W_RewardList_C:AddReward", {
        after = function()
            report.toasts = report.toasts + 1
        end,
    })
    local granted, reason = sg.unlocks.grant(UNLOCK, nil, { message = "Vali's Circlet" })
    step("grant", granted and "granted" or reason)
    sg.timer.after_frames(WAIT_FRAMES, function()
        step("held after grant", sg.unlocks.has(UNLOCK))
        step("recorded after grant", recorded())
        step("toasts", report.toasts)
        finish()
    end)
end

sg.events.on("map_loaded", function()
    sg.timer.after_frames(SETTLE_FRAMES, check)
end)
