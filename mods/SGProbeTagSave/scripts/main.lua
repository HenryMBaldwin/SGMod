-- Checks what the game does with a mod's unlock in a save while the mod's tags are missing.
-- Grants the unlock when its tag is registered and not held, reports it when held, and when the tag is missing
-- lists the mod tags in the progression map and makes the game write its save.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 120
local UNLOCK = "Progression.Mod.SGHeadwear.Vali"
local report = { steps = {}, status = "partial" }

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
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

local function progression_tags()
    local names, first = {}, nil
    ---@type any
    local state = sg.player.state()
    state.ProgressionTagMap:ForEach(function(key, value)
        local name = key:get().TagName:ToString()
        first = first or { name = name, count = value:get() }
        if name:find("Mod.", 1, true) then
            names[#names + 1] = name .. "=" .. tostring(value:get())
        end
    end)
    return names, first
end

local function check()
    local registered = tags.registered(UNLOCK, "Progression.Mod")
    step("registered", registered)
    attempt("mod tags in the progression map", function()
        local names = progression_tags()
        return #names > 0 and table.concat(names, ", ") or "none"
    end)
    if registered then
        local held = sg.unlocks.has(UNLOCK)
        step("held", held)
        if not held then
            local granted, err = sg.unlocks.grant(UNLOCK)
            step("grant", granted and "granted" or err)
        end
        return
    end
    attempt("rewrite the save", function()
        local _, first = progression_tags()
        if not first then
            return "the progression map is empty"
        end
        ---@type any
        local state = sg.player.state()
        state:ServerAddProgressionTag(tags.struct(first.name), 1, first.count + 1, true)
        return string.format("raised %s from its count %s", first.name, tostring(first.count))
    end)
end

sg.events.on("map_loaded", function()
    sg.timer.after_frames(SETTLE_FRAMES, function()
        attempt("check", check)
        sg.timer.after_frames(60, finish)
    end)
end)
