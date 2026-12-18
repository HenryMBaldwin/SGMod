-- SGProbeClone: changes a seed clone's effect, name, rarity and price and checks it behaves as changed.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"

local SOURCE_ID = "TemporaryHeals"

---@type table<string, any>
local report = { donors = {} }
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
            FName("SGModProbeClone" .. index),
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

local function read_fields(item)
    return {
        name = util.safe(function()
            return item.ItemName:ToString()
        end),
        rarity = util.safe(function()
            return item.ItemRarity
        end),
        price = util.safe(function()
            return item.Price
        end),
        effect = util.safe(function()
            return item.GameplayEffect:GetFullName()
        end),
        curve = util.safe(function()
            return item.ScalingCurveTable:GetFullName()
        end),
    }
end

-- Runs each step with a callback to continue, in order.
local function sequence(steps, done)
    local index = 0
    local function step()
        index = index + 1
        if steps[index] then
            steps[index](step)
        else
            done()
        end
    end
    step()
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local state = sg.player.state()
    local source = sg.content.items.get("seed", SOURCE_ID)
    if not source then
        finish("no source seed")
        return
    end
    report.source_before = read_fields(source.object)
    save()

    local donor
    local weeds = sg.content.items.of_kind("weed")
    local weed_index = 0
    local function find_donor(found)
        weed_index = weed_index + 1
        local entry = weeds[weed_index]
        if not entry then
            found()
            return
        end
        measure(state, entry.object, function(result)
            report.donors[#report.donors + 1] = { id = entry.id, changed = result.changed, restored = result.restored }
            save()
            if next(result.changed) ~= nil then
                donor = entry
                found()
            else
                find_donor(found)
            end
        end)
    end

    local effect_only, with_curve
    sequence({
        find_donor,
        function(continue)
            if not donor then
                finish("no donor changed an attribute")
                return
            end
            report.donor = donor.id
            report.donor_fields = read_fields(donor.object)
            local cloned, clone_error = sg.register.clone(source, {
                id = "ProbeSwiftRelief",
                name = "SGMod Test Seed",
                rarity = "legendary",
                price = 999,
                effect_from = donor,
            })
            report.effect_only_error = clone_error
            if not cloned then
                finish("clone failed")
                return
            end
            local clone = cloned.object
            effect_only = clone
            report.library_entry = {
                id = cloned.id,
                kind = cloned.kind,
                name = cloned.name,
                rarity = cloned.rarity,
                price = cloned.price,
                rooted = util.safe(function()
                    return clone:HasAnyInternalFlags(0x40000000)
                end),
            }
            report.effect_only_fields = read_fields(clone)
            measure(state, clone, function(result)
                report.effect_only = result
                save()
                continue()
            end)
        end,
        function(continue)
            local clone, clone_error = clone_of(source.object, 2)
            report.with_curve_error = clone_error
            if not clone then
                continue()
                return
            end
            with_curve = clone
            report.with_curve_set = select(
                2,
                pcall(function()
                    clone.GameplayEffect = donor.object.GameplayEffect
                    clone.ScalingCurveTable = donor.object.ScalingCurveTable
                end)
            ) or true
            report.with_curve_fields = read_fields(clone)
            measure(state, clone, function(result)
                report.with_curve = result
                save()
                continue()
            end)
        end,
        function(continue)
            report.text_set = select(
                2,
                pcall(function()
                    effect_only.ItemName = FText("SGMod Test Seed")
                    effect_only.ItemRarity = 2
                    effect_only.Price = 999
                end)
            ) or true
            report.edited_fields = read_fields(effect_only)
            continue()
        end,
        function(continue)
            report.source_after = read_fields(source.object)
            report.donor_after = read_fields(donor.object)
            measure(state, source.object, function(result)
                report.source_equip_after = result
                save()
                continue()
            end)
        end,
    }, function()
        report.with_curve_valid = with_curve ~= nil and util.valid(with_curve)
        finish("complete")
    end)
end

sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
