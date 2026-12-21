-- Equips the seed in content.json, whose effect sgmod generated from its modifiers, and records the player's attributes. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local GAME_EFFECT = "/Game/GameplayAbilitySystem/Seeds/BasicCrit/GE_Seed_BasicCrit.GE_Seed_BasicCrit_C"
local SETTLE_MS = 1500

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

local SHARED = { "CritChance", "MaxHealth", "CritMultiplier", "MovementSpeed" }
local PLAYER = { "Strength" }

local function attributes()
    local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
    local abilities = library:GetAbilitySystemComponent(pawn())
    local parts = {}
    for class, names in pairs({ NG_SharedAttributeSet = SHARED, NG_PlayerAttributeSet = PLAYER }) do
        local set = abilities:GetAttributeSet(find("/Script/NinjaGarden." .. class))
        for _, name in ipairs(names) do
            parts[#parts + 1] = string.format("%s %.2f", name, set[name].CurrentValue)
        end
    end
    table.sort(parts)
    return table.concat(parts, ", ")
end

-- The effect's modifiers as "<attribute> op <op> value <value> curve <table>".
local function modifiers(effect)
    local lines = {}
    for index, modifier in ipairs(util.list(effect.Modifiers)) do
        local magnitude = modifier.ModifierMagnitude.ScalableFloatMagnitude
        lines[index] = string.format(
            "%s op %s value %s curve %s",
            tostring(modifier.Attribute.AttributeName:ToString()),
            tostring(modifier.ModifierOp),
            tostring(magnitude.Value),
            util.valid(magnitude.Curve.CurveTable) and util.name(magnitude.Curve.CurveTable) or "none"
        )
    end
    return table.concat(lines, "; ")
end

local function probe()
    local seed = sg.content.items.get("seed", mod.name .. "_Gale")
    if not seed then
        step("the seed", "not in the catalog")
        return finish()
    end
    ---@type any
    local object = seed.object
    attempt("the seed's effect", function()
        return object.GameplayEffect:GetFullName() .. ": " .. modifiers(object.GameplayEffect:GetCDO())
    end)
    step("before", attributes())
    ---@type any
    local state = sg.player.state()
    attempt("equip the seed", function()
        state:EquipItem(object, 1, false)
    end)
    sg.timer.after(SETTLE_MS, function()
        step("with the seed", attributes())
        attempt("take the seed off", function()
            state:UnEquipItem(object, 1)
        end)
        sg.timer.after(SETTLE_MS, function()
            step("without it", attributes())
            attempt("the game's own effect", function()
                return modifiers(sg.assets.load(GAME_EFFECT):GetCDO())
            end)
            finish()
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
