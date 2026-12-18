-- SGProbeEquip: equips a runtime clone of a seed in the hub and compares its attribute changes with the real seed's.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"

-- Seeds tried until one changes an attribute when equipped.
local MAX_SEEDS = 12

---@type table<string, any>
local report = { seeds = {} }
local finished = false

local function save()
    util.save_table(report_path, report)
end

local function finish(status)
    report.status = status
    save()
    util.write_file(complete_path, status .. "\n")
    sg.timer.after_frames(1, function()
        local controller = sg.player.controller()
        pcall(function()
            StaticFindObject("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
        end)
    end)
end

local ATTRIBUTE_SETS = {
    PlayerAttributeSet = {
        "PrimaryAttackComboOffset",
        "SecondaryExtraCharges",
        "UtilityExtraCharges",
        "SpecialExtraCharges",
        "MovementExtraCharges",
        "HealingExtraCharges",
        "UtilityBaseLevel",
        "BloodReceivedScalar",
        "ProcChanceMultiplier",
        "Strength",
        "Faith",
        "Intelligence",
        "Resilience",
        "Stamina",
        "Swiftness",
        "Finesse",
        "Luck",
    },
    SharedAttributeSet = {
        "MaxHealth",
        "HealthRecoup",
        "CritChance",
        "CritMultiplier",
        "DamageOverTimeMultiplier",
        "AttackSpeedMultiplier",
        "MovementSpeedBase",
        "MovementSpeed",
        "MaxFatigue",
        "FatigueRegen",
        "AttackFatigueArmor",
        "FatigueArmor",
        "MaxEnergy",
        "EnergyRegen",
        "EnergyCostMultiplier",
        "CooldownRate",
        "FlatDamageMitigation",
        "SizeScale",
        "SummonLifetimeMultiplier",
        "SummonDamage",
        "DamageResistance",
        "BlockDamageScaling",
        "BasePhysicalDamage",
        "BaseBlightDamage",
        "BaseSoulDamage",
        "BaseSanguineDamage",
        "BaseFireDamage",
        "BaseLightningDamage",
        "BaseFatigueDamage",
    },
}

local function attributes(state)
    local values = {}
    for set_name, names in pairs(ATTRIBUTE_SETS) do
        local set = util.safe(function()
            return state[set_name]
        end)
        for _, name in ipairs(names) do
            values[set_name .. "." .. name] = util.safe(function()
                return set[name].CurrentValue
            end)
        end
    end
    return values
end

local function difference(before, after)
    local changed = {}
    for key, value in pairs(after) do
        if value ~= nil and before[key] ~= nil and math.abs(value - before[key]) > 1e-4 then
            changed[key] = { before[key], value }
        end
    end
    return changed
end

local function equipped_levels(state, item)
    local address = util.address(item)
    local entries = util.safe(function()
        return util.list(state.FastArray_EquippedItems.Items)
    end) or {}
    local count, level = 0, nil
    for _, entry in ipairs(entries) do
        local asset = util.safe(function()
            return entry.ItemAsset
        end)
        if asset and util.address(asset) == address then
            count = count + 1
            level = util.safe(function()
                return entry.Level
            end)
        end
    end
    return { entries = #entries, matches = count, level = level }
end

local function clone_of(source, index)
    local ok, made = pcall(function()
        return StaticConstructObject(
            source:GetClass(),
            StaticFindObject("/Engine/Transient"),
            FName("SGModProbeEquip" .. index),
            0,
            0,
            false,
            false,
            source
        )
    end)
    return ok and util.valid(made) and made or nil, not ok and tostring(made) or nil
end

-- Equips and unequips one item, one step per frame, then calls done with the measurements.
local function measure(state, item, done)
    local result = {}
    local before = attributes(state)
    result.equip_error = select(
        2,
        pcall(function()
            state:EquipItem(item, 1, false)
        end)
    )
    sg.timer.after_frames(2, function()
        local equipped = attributes(state)
        result.equipped = equipped_levels(state, item)
        result.changed = difference(before, equipped)
        result.unequip_error = select(
            2,
            pcall(function()
                state:UnEquipItem(item, 1)
            end)
        )
        sg.timer.after_frames(2, function()
            result.after_unequip = equipped_levels(state, item)
            result.restored = next(difference(before, attributes(state))) == nil
            done(result)
        end)
    end)
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local state = sg.player.state()
    report.equipped_before = util.safe(function()
        return #util.list(state.FastArray_EquippedItems.Items)
    end)
    save()

    local seeds = sg.content.items.of_kind("seed")
    local index = 0
    local function next_seed()
        index = index + 1
        local entry = seeds[index]
        if not entry or index > MAX_SEEDS then
            finish("complete")
            return
        end
        local seed_report = { name = entry.name, id = entry.id }
        report.seeds[#report.seeds + 1] = seed_report
        local clone, clone_error = clone_of(entry.object, index)
        if not clone then
            seed_report.clone_error = clone_error
            save()
            next_seed()
            return
        end
        measure(state, clone, function(clone_result)
            seed_report.clone = clone_result
            save()
            measure(state, entry.object, function(real_result)
                seed_report.real = real_result
                save()
                if next(real_result.changed) ~= nil then
                    finish("complete")
                else
                    next_seed()
                end
            end)
        end)
    end
    next_seed()
end

sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
