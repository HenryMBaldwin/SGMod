-- Spawns an enemy in the hub, kills it, and checks that sg.register.drop gives an unlock and drops an item.
-- Before running it, put this line in NinjaGarden/Config/Tags/SGMod_SGProbeDrops.ini, after the
-- [/Script/GameplayTags.GameplayTagsList] header: GameplayTagList=(Tag="Progression.Mod.SGProbeDrops.TestCrown")

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local ENEMY_CLASS = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local SPAWN_DISTANCE_CM = 400
local SETTLE_FRAMES = 60
local report = { steps = {}, status = "partial" }

local function step(name, value)
    if type(value) ~= "boolean" and type(value) ~= "number" and type(value) ~= "string" then
        value = tostring(value)
    end
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    if ok then
        step(name, result == nil and "done" or result)
        return result
    end
    step(name, "error: " .. tostring(result))
end

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function finish()
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete then
        sg.timer.after_frames(30, function()
            local controller = sg.player.controller()
            pcall(function()
                system_library():QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

local function loot_item_class_name()
    local manager_class = sg.assets.find("/Script/NinjaGarden.Default__NG_LootManager")
    ---@diagnostic disable-next-line: undefined-field
    local manager = manager_class:GetLootManager(sg.player.controller())
    return util.name(manager.LootItemClass)
end

local function count(class_name)
    return #(FindAllOf(class_name) or {})
end

local function spawn_enemy(pawn)
    local class = sg.assets.load(ENEMY_CLASS)
    local location = pawn:K2_GetActorLocation()
    local forward = pawn:GetActorForwardVector()
    local spawn_at = {
        X = location.X + forward.X * SPAWN_DISTANCE_CM,
        Y = location.Y + forward.Y * SPAWN_DISTANCE_CM,
        Z = location.Z,
    }
    ---@diagnostic disable-next-line: undefined-field
    return pawn:GetWorld():SpawnActor(class, spawn_at, { Pitch = 0, Yaw = 0, Roll = 0 })
end

local function kill(enemy)
    local controller = sg.player.controller()
    local cheats = controller.CheatManager
    step("cheat manager", util.valid(cheats) and util.name(cheats:GetClass()) or "none")
    if not util.valid(cheats) then
        local class = sg.assets.find("/Script/NinjaGarden.NG_CheatManager")
        cheats = StaticConstructObject(class, controller, FName("SGProbeCheats"))
        step("constructed cheat manager", util.valid(cheats))
    end
    if util.valid(cheats) then
        attempt("KillAllEnemies", function()
            cheats:KillAllEnemies()
        end)
    end
    sg.timer.after_frames(SETTLE_FRAMES, function()
        if util.valid(enemy) and not report.loot_called then
            attempt("TrySpawnLoot called directly", function()
                enemy:TrySpawnLoot()
            end)
        end
    end)
end

local function check_results(state, tag, pickups_before)
    attempt("has unlock", function()
        return sg.unlocks.has(tag, state)
    end)
    attempt("pickups added", function()
        return count(report.loot_class or "NG_LootItem") - pickups_before
    end)
    attempt("grant again", function()
        local granted, reason = sg.unlocks.grant(tag, state)
        return tostring(granted) .. " " .. tostring(reason)
    end)
    local controller = sg.player.controller()
    system_library():ExecuteConsoleCommand(controller, "HighResShot 1280x720", controller)
    sg.timer.after_frames(60, finish)
end

local tag = sg.unlocks.declare("TestCrown")
step("unlock tag", tag)
sg.hooks.blueprint("BP_Enemy_Character_Base_C:TrySpawnLoot", {
    after = function()
        report.loot_called = (report.loot_called or 0) + 1
        step("TrySpawnLoot ran", report.loot_called)
    end,
})

sg.events.on("map_loaded", function(event)
    if event.map ~= sg.game.paths.maps.hub then
        return
    end
    sg.events.on("catalog_ready", function()
        local state = sg.player.state()
        step("registered", require("sgmod.core.tags").registered(tag, tag))
        step("has unlock before", sg.unlocks.has(tag, state))
        local relic = sg.content.items.of_kind("relic")[1]
        step("relic", relic and relic.id)
        sg.register.drop({ enemy = "BP_Commoner", chance = 1, unlock = "TestCrown" })
        if relic then
            sg.register.drop({ enemy_tag = "Character.Type.Default", chance = 1, item = "relic:" .. relic.id })
        end
        local pickups_before = 0
        local enemy = attempt("spawn enemy", function()
            return spawn_enemy(sg.player.controller().Pawn)
        end)
        step("enemy valid", util.valid(enemy))
        report.loot_class = attempt("loot item class", loot_item_class_name)
        sg.timer.after_frames(SETTLE_FRAMES, function()
            kill(enemy)
            sg.timer.after_frames(SETTLE_FRAMES * 3, function()
                check_results(state, tag, pickups_before)
            end)
        end)
    end)
end)
