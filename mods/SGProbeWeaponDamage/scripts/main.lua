-- Hits a Commoner with the Warhammer, whose effect content.json gives four times the damage, and records the health lost. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local REACH_CM = 180
local SPAWN_SETTLE_MS = 1500
local SWING_MS = 2500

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

---@return any
local function find(path)
    return sg.assets.find(path)
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

---@return any
local function pawn()
    return sg.player.controller().Pawn
end

local function equipped_weapon()
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == "weapon" then
            return item
        end
    end
    error("the player has no weapon")
end

local function health(enemy)
    return enemy:GetComponentByClass(find("/Script/NinjaGarden.NG_SharedAttributeComponent")):GetHealth()
end

-- Spawns a Commoner in reach, swings the weapon's primary attack once and records the health the Commoner lost.
local function swing(name, weapon, done)
    ---@type any
    local controller = sg.player.controller()
    local facing = { Pitch = 0, Yaw = 0, Roll = 0 }
    ---@type any
    local enemy = attempt("spawn a commoner", function()
        local at = pawn():K2_GetActorLocation()
        pawn():K2_SetActorRotation(facing, true)
        controller:SetControlRotation(facing)
        return pawn()
            :GetWorld()
            :SpawnActor(sg.assets.load(COMMONER), { X = at.X + REACH_CM, Y = at.Y, Z = at.Z }, facing)
    end)
    if not util.valid(enemy) then
        return done()
    end
    sg.timer.after(SPAWN_SETTLE_MS, function()
        local before = attempt("health before", function()
            return health(enemy)
        end)
        attempt("swing", function()
            local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
            ---@type any
            local object = weapon.object
            return library:GetAbilitySystemComponent(pawn()):TryActivateAbilityByClass(object.PrimaryAbility, true)
        end)
        sg.timer.after(SWING_MS, function()
            attempt(name, function()
                local lost = before - health(enemy)
                local distance = enemy:GetDistanceTo(pawn())
                return string.format("%.1f health lost, the Commoner %.0f cm away", lost, distance)
            end)
            attempt("remove the commoner", function()
                enemy:K2_DestroyActor()
            end)
            sg.timer.after(500, done)
        end)
    end)
end

-- The effect's modifiers as "<attribute> <op> <value>".
local function modifiers(effect)
    local lines = {}
    for index, modifier in ipairs(util.list(effect.Modifiers)) do
        local magnitude = modifier.ModifierMagnitude.ScalableFloatMagnitude
        lines[index] = string.format(
            "%s op %s value %s",
            tostring(modifier.Attribute.AttributeName:ToString()),
            tostring(modifier.ModifierOp),
            tostring(magnitude.Value)
        )
    end
    return table.concat(lines, "; ")
end

local function reequip(object)
    ---@type any
    local state = sg.player.state()
    state:UnEquipItem(object, 1)
    state:EquipItem(object, 1, false)
end

local function probe()
    local weapon = equipped_weapon()
    ---@type any
    local object = weapon.object
    step(
        "weapon",
        string.format("%s, physical damage on its card %s", weapon.id, tostring(object.PhysicalDamage.BaseValue))
    )
    ---@type any
    local effect = object.GameplayEffect:GetCDO()
    attempt("the weapon's effect", function()
        return util.name(effect) .. ": " .. modifiers(effect)
    end)
    local function twice(name, done)
        swing(name, weapon, function()
            swing(name, weapon, done)
        end)
    end
    twice("as the run started", function()
        attempt("take the weapon off and equip it", function()
            reequip(object)
        end)
        sg.timer.after(1500, function()
            twice("equipped again", finish)
        end)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 2 then
        sg.timer.after(ROOM_READY_MS, function()
            local ok, err = pcall(probe)
            if not ok then
                step("probe", "error: " .. tostring(err))
                finish()
            end
        end)
    end
end)
