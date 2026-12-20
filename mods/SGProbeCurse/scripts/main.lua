-- Checks that a curse added from content.json becomes a run's active curse. Run with SGTestRoom, whose pak holds it.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
-- Frames after the hub loads by which SGMod's loader has applied content.json; SGTestRoom starts the run at 180.
local CONTENT_APPLIED_FRAMES = 120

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

local CURSE = "/Game/Mods/SGTestRoom/CA_TestCurse.CA_TestCurse"

local function asset_manager()
    ---@type any
    return sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
end

-- Reports the curse and whether SGMod listed it, then leaves it as the game's only curse so the run must roll it.
local function check_listed_curse()
    ---@type any
    local curse = attempt("load the curse", function()
        return sg.assets.load(CURSE)
    end)
    attempt("curse asset", function()
        return string.format(
            "%s, name %s, weight %s, card %s",
            curse:GetClass():GetFullName(),
            curse.Name:ToString(),
            tostring(curse.Weight),
            kismet():Conv_SoftClassReferenceToString(curse.Class):ToString()
        )
    end)
    attempt("the curse from content.json is in the game's list", function()
        local manager = asset_manager()
        local found = false
        for _, listed in ipairs(util.list(manager.Curses)) do
            found = found or util.address(listed) == util.address(curse)
        end
        return string.format("%d curses, ours among them: %s", #manager.Curses, tostring(found))
    end)
    attempt("make it the only curse", function()
        asset_manager().Curses = { curse }
        return #asset_manager().Curses
    end)
end

local function check_active_curse()
    attempt("in the test room", in_test_room)
    attempt("active curses", function()
        ---@type any
        local manager = FindFirstOf("NG_CurseManager")
        local names = {}
        for _, curse in ipairs(util.list(manager:GetActiveCurses())) do
            names[#names + 1] = util.name(curse)
        end
        return #names .. ": " .. table.concat(names, ", ")
    end)
    finish()
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 1 then
        sg.timer.after_frames(CONTENT_APPLIED_FRAMES, check_listed_curse)
    elseif loads == 2 then
        sg.timer.after(ROOM_READY_MS, check_active_curse)
    end
end)
