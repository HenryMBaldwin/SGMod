-- Reads the stats of a Commoner spawned in the test room after content.json changed them. Run with SGTestRoom.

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

local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local SPAWN_OFFSET_CM = 1500
local SPAWN_SETTLE_MS = 3000

local function check_spawned_commoner()
    attempt("in the test room", in_test_room)
    ---@type any
    local enemy = attempt("spawn a commoner", function()
        ---@type any
        local pawn = sg.player.controller().Pawn
        local location = pawn:K2_GetActorLocation()
        return pawn:GetWorld():SpawnActor(sg.assets.load(COMMONER), {
            X = location.X + SPAWN_OFFSET_CM,
            Y = location.Y + SPAWN_OFFSET_CM,
            Z = location.Z + 50,
        }, { Pitch = 0, Yaw = 0, Roll = 0 })
    end)
    sg.timer.after(SPAWN_SETTLE_MS, function()
        attempt("commoner health", function()
            local component =
                enemy:GetComponentByClass(sg.assets.find("/Script/NinjaGarden.NG_SharedAttributeComponent"))
            return string.format("max %s, now %s", tostring(component:GetMaxHealth()), tostring(component:GetHealth()))
        end)
        finish()
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 1 then
        sg.timer.after_frames(CONTENT_APPLIED_FRAMES, function()
            attempt("commoner stats from content.json", function()
                local stats = assert(sg.enemies.stats("BP_Commoner", { "MaxHealth", "MovementSpeed" }))
                return string.format("max health %s, movement speed %s", stats.MaxHealth, stats.MovementSpeed)
            end)
        end)
    elseif loads == 2 then
        sg.timer.after(ROOM_READY_MS, check_spawned_commoner)
    end
end)
