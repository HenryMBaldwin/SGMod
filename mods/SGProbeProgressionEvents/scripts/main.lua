-- Checks which NG_PlayerState progression functions fire when a player gains an unlock, silently and with a toast.
-- Needs Progression.Mod.SGProbeProgressionEvents.Silent and .Toast in a tag file.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 180
local FUNCTIONS = {
    "ServerAddProgressionTag",
    "ServerAddProgressionTags",
    "InternalServerAddProgressionTags",
    "InternalClientAddProgressionTags",
    "ServerGiveReward",
}
local report = { steps = {}, status = "partial", calls = {} }
local phase = "start"

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = tostring(value) }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or result) or ("error: " .. tostring(result)))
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

-- The tag names in the first parameter, whichever form the function takes.
local function tags_in(param)
    local value = param:get()
    local direct = util.safe(function()
        return value.TagName:ToString()
    end)
    if direct then
        return direct
    end
    local names = {}
    for _, entry in ipairs(util.list(value)) do
        local unwrapped = util.unwrap(entry)
        names[#names + 1] = util.safe(function()
            return unwrapped.TagName:ToString()
        end) or util.safe(function()
            return unwrapped.Tag.TagName:ToString()
        end) or util.safe(function()
            return unwrapped.Tags.GameplayTags[1].TagName:ToString()
        end) or "?"
    end
    return table.concat(names, "+")
end

local function hook_all()
    for _, name in ipairs(FUNCTIONS) do
        sg.hooks.native("NG_PlayerState:" .. name, {
            before = function(_, first)
                local calls = report.calls
                if #calls < 60 then
                    calls[#calls + 1] = phase
                        .. ": "
                        .. name
                        .. "("
                        .. (util.safe(function()
                            return tags_in(first)
                        end) or "?")
                        .. ")"
                end
            end,
        })
    end
end

sg.events.on("progression_tag_added", function(event)
    local calls = report.calls
    calls[#calls + 1] = string.format(
        "%s: event progression_tag_added(%s, count %s, local %s)",
        phase,
        event.tag,
        tostring(event.count),
        tostring(event.is_local)
    )
end)

local silent = sg.register.unlock("Silent")
local toast = sg.register.unlock("Toast")

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        attempt("hook", hook_all)
        phase = "silent grant"
        attempt("grant silently", function()
            return sg.unlocks.grant(silent)
        end)
        sg.timer.after(2000, function()
            phase = "grant with a message"
            attempt("grant with a message", function()
                return sg.unlocks.grant(toast, nil, { message = "A probe toast" })
            end)
            sg.timer.after(3000, function()
                phase = "end"
                step("held", tostring(sg.unlocks.has(silent)) .. " " .. tostring(sg.unlocks.has(toast)))
                finish()
            end)
        end)
    end)
end)
