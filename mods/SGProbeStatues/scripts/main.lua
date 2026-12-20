-- Limits prayer statues to two deities with an offer rule and records the statues of two event rooms. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
end

local function kismet()
    ---@type any
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        kismet():QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

local LEVEL_SETTLE_MS = 15000
local LEVELS_TO_VISIT = 4

local function tag_names(tags_array)
    local names = {}
    for _, tag in ipairs(util.list(tags_array)) do
        names[#names + 1] = (tag.TagName:ToString():gsub("^Gameplay%.Prayer%.", ""))
    end
    return #names .. " [" .. table.concat(names, ",") .. "]"
end

local function describe_group(group)
    return string.format(
        "available %s, prayers %s, overrides %s/%s, second disabled %s",
        tag_names(group.AvailableTags),
        tag_names(group.PrayerTags),
        group.OverrideTag_Statue1.TagName:ToString(),
        group.OverrideTag_Statue2.TagName:ToString(),
        tostring(group.DisableSecondStatue)
    )
end

local KEPT = { tree = true, heretic = true }

-- Keeps two deities in every set's pool.
sg.offers.rule("prayer_statues", function(offer)
    for index = #offer.items, 1, -1 do
        if not KEPT[offer.items[index].id] then
            table.remove(offer.items, index)
        end
    end
    offer.count = 2
end)

local groups_seen = 0
sg.events.on("statue_group_constructed", function(event)
    groups_seen = groups_seen + 1
    ---@type any
    local group = event.group
    attempt("group " .. groups_seen .. " at creation", function()
        return describe_group(group)
    end)
end)

sg.events.on("statue_setup", function(event)
    ---@type any
    local group = event.group
    attempt("statue set up", function()
        return string.format("deity %s; group: %s", tostring(event.deity_tag), describe_group(group))
    end)
end)

local function statues()
    local lines = {}
    for _, statue in ipairs(FindAllOf("BP_Prayer_Statue_C") or {}) do
        ---@type any
        local each = statue
        lines[#lines + 1] = string.format(
            "%s hidden %s",
            tostring(util.safe(function()
                return each.PrayerTag.TagName:ToString()
            end)),
            tostring(util.safe(function()
                return each:IsHidden()
            end))
        )
    end
    return #lines .. ": " .. table.concat(lines, "; ")
end

local function visit(remaining)
    attempt("level", function()
        ---@type any
        local game_state = sg.find.first("BP_Run_GameState_C")
        return game_state.CurrentLevelStruct.LevelName:ToString()
    end)
    attempt("statues", statues)
    if remaining == 0 then
        return finish()
    end
    attempt("complete the level", function()
        ---@type any
        local game_mode = FindFirstOf("NG_Run_GameMode")
        game_mode:LevelCompleted()
    end)
    sg.timer.after(LEVEL_SETTLE_MS, function()
        visit(remaining - 1)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 2 then
        sg.timer.after(ROOM_READY_MS, function()
            visit(LEVELS_TO_VISIT)
        end)
    end
end)
