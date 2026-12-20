-- Spawns the Berserker boss in the hub, runs its loot code, and lists the pickups that drop, to check examples/SGEliteSpoils.
-- Its content.json is a copy of the example's with every chance set to 1.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local BOSS_CLASS = "/Game/Characters/Enemies/Majin/BerserkerBoss/BP_BerserkerBoss.BP_BerserkerBoss_C"
local SPAWN_DISTANCE_CM = 600
local SETTLE_FRAMES = 120
local report = { steps = {}, status = "partial" }

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = tostring(value) }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or result) or ("error: " .. tostring(result)))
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

local function pickups()
    local names = {}
    for _, pickup in ipairs(FindAllOf("BP_LootItem_C") or {}) do
        names[#names + 1] = util.safe(function()
            ---@diagnostic disable-next-line: undefined-field
            return util.name(pickup.ItemAsset) or util.name(pickup)
        end) or "?"
    end
    return #names > 0 and table.concat(names, ", ") or "none"
end

local function spawn_boss()
    ---@type any
    local pawn = sg.player.controller().Pawn
    local location = pawn:K2_GetActorLocation()
    local forward = pawn:GetActorForwardVector()
    return pawn:GetWorld():SpawnActor(sg.assets.load(BOSS_CLASS), {
        X = location.X + forward.X * SPAWN_DISTANCE_CM,
        Y = location.Y + forward.Y * SPAWN_DISTANCE_CM,
        Z = location.Z,
    }, { Pitch = 0, Yaw = 0, Roll = 0 })
end

local function kill_all()
    ---@type any
    local controller = sg.player.controller()
    local cheats = controller.CheatManager
    if not util.valid(cheats) then
        cheats = StaticConstructObject(
            sg.assets.find("/Script/NinjaGarden.NG_CheatManager"),
            controller,
            FName("SGProbeCheats")
        )
    end
    cheats:KillAllEnemies()
end

sg.hooks.blueprint("BP_Enemy_Character_Base_C:TrySpawnLoot", {
    after = function(context)
        step("TrySpawnLoot ran on", util.name(util.unwrap(context):GetClass()))
    end,
})

local started = false
sg.events.on("map_loaded", function(event)
    if started or event.map ~= sg.game.paths.maps.hub then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        step("pickups before", pickups())
        ---@type any
        local boss = attempt("spawn the boss", spawn_boss)
        step("boss valid", util.valid(boss))
        attempt("boss classes", function()
            local names = {}
            ---@type any
            local class = boss:GetClass()
            while util.valid(class) and #names < 12 do
                names[#names + 1] = util.name(class)
                class = class:GetSuperStruct()
            end
            return table.concat(names, " < ")
        end)
        sg.timer.after_frames(SETTLE_FRAMES, function()
            attempt("kill all enemies", kill_all)
            sg.timer.after_frames(SETTLE_FRAMES * 3, function()
                step("pickups after", pickups())
                step("boss still valid", util.valid(boss))
                if util.valid(boss) then
                    attempt("TrySpawnLoot on the boss", function()
                        ---@diagnostic disable-next-line: undefined-field
                        boss:TrySpawnLoot()
                    end)
                end
                sg.timer.after_frames(SETTLE_FRAMES, function()
                    step("pickups at the end", pickups())
                    finish()
                end)
            end)
        end)
    end)
end)
