-- Declares the test room as an encounter in content.json, completes stages and records what the game loads. Run with SGTestRoom.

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

local function in_test_room()
    for _, actor in ipairs(FindAllOf("StaticMeshActor") or {}) do
        if actor:GetFullName():find("L_SGTestRoom", 1, true) then
            return true
        end
    end
    return false
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

local EVENT_ROW = "SGProbeEventRoom_Room"

local function data_table(name)
    ---@type any
    return sg.assets.load(string.format("/Game/Data/%s.%s", name, name))
end

-- Gives every event but this mod's no weight.
local function force_encounter()
    local events = data_table("EventData")
    attempt("silence the game's events", function()
        local silenced = 0
        for name in pairs(events:GetRowMap()) do
            if not name:find("^SGProbeEventRoom_") then
                events:FindRow(name).Weight = 0.0
                silenced = silenced + 1
            end
        end
        return silenced
    end)
end

local function describe_level()
    ---@type any
    local game_state = sg.find.first("BP_Run_GameState_C")
    local level = game_state.CurrentLevelStruct
    return string.format(
        "name %s, index %s, type %s",
        level.LevelName:ToString(),
        tostring(level.LevelIndex),
        tostring(level.LevelData.Type)
    )
end

local function event_actors()
    local names = {}
    for _, actor in ipairs(FindAllOf("Actor") or {}) do
        local name = util.name(actor:GetClass()) or ""
        if name:find("EventShrine", 1, true) or name:find("Blacksmith", 1, true) or name:find("TestAltar", 1, true) then
            names[name] = (names[name] or 0) + 1
        end
    end
    local parts = {}
    for name, count in pairs(names) do
        parts[#parts + 1] = name .. " x" .. count
    end
    table.sort(parts)
    return #parts > 0 and table.concat(parts, ", ") or "none"
end

local LEVELS_TO_VISIT = 4
local LEVEL_SETTLE_MS = 15000

-- Records the level the run is in and what the game put there, then completes it, for a few levels in a row.
local function visit(remaining)
    attempt("level", describe_level)
    attempt("in the test room", in_test_room)
    attempt("event actors", event_actors)
    attempt("event manager", function()
        ---@type any
        local manager = FindFirstOf("NG_EventManager")
        local cached = manager.CachedEventData
        local previous = {}
        for _, name in ipairs(util.list(manager.PreviouslySpawnedEvents)) do
            previous[#previous + 1] = name:ToString()
        end
        local ours = cached:FindRow(EVENT_ROW)
        return string.format(
            "table %s, same as the asset %s, Nemesis weight %s, our row %s, spawned before: %s",
            cached:GetFullName(),
            tostring(util.address(cached) == util.address(data_table("EventData"))),
            tostring(cached:FindRow("Nemesis").Weight),
            ours and ("weight " .. tostring(ours.Weight)) or "missing",
            table.concat(previous, ", ")
        )
    end)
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
        force_encounter()
        sg.timer.after(ROOM_READY_MS, function()
            visit(LEVELS_TO_VISIT)
        end)
    end
end)
