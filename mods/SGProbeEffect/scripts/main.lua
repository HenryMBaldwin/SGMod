-- Equips each item in content.json, whose effects sgmod generated from their modifiers, and records what changes on the player. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local GAME_EFFECT = "/Game/GameplayAbilitySystem/Seeds/BasicCrit/GE_Seed_BasicCrit.GE_Seed_BasicCrit_C"
local SETTLE_MS = 1500
local ROLLS = 2000
local GRANTED_ABILITIES = { "GA_Seed_ProcSummon_C", "NG_GameplayAbility_Jump" }
local GRANTED_TAG = "SGProbeEffect.Marked"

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

local SHARED = {
    "CritChance",
    "MaxHealth",
    "CritMultiplier",
    "MovementSpeed",
    "MaxEnergy",
    "MaxFatigue",
    "BasePhysicalDamage",
}
local PLAYER = { "Strength", "Luck", "Faith", "Intelligence", "Stamina" }
-- Each item to equip, as its kind, its id in content.json and the level to equip it at.
local CASES = {
    { "seed", "Gale", 1 },
    { "seed", "Stack", 1 },
    { "seed", "Levels", 1 },
    { "seed", "Levels", 2 },
    { "seed", "Levels", 3 },
    { "seed", "Levels", 5 },
    { "blessing", "Boon", 1 },
    { "calling", "Path", 1 },
    { "relic", "Charm", 1 },
    { "seed", "Summoner", 1 },
    { "seed", "Ghost", 1 },
    { "seed", "Native", 1 },
    { "weapon", "Maul", 1 },
}

---@return table<string, number>
local function attributes()
    local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
    local abilities = library:GetAbilitySystemComponent(pawn())
    local values = {}
    for class, names in pairs({ NG_SharedAttributeSet = SHARED, NG_PlayerAttributeSet = PLAYER }) do
        local set = abilities:GetAttributeSet(find("/Script/NinjaGarden." .. class))
        for _, name in ipairs(names) do
            values[name] = set[name].CurrentValue
        end
    end
    for _, class in ipairs(GRANTED_ABILITIES) do
        values["abilities of " .. class] = util.safe(function()
            local count = 0
            for _, spec in ipairs(util.list(abilities.ActivatableAbilities.Items)) do
                if util.valid(spec.Ability) and util.name(spec.Ability:GetClass()) == class then
                    count = count + 1
                end
            end
            return count
        end) or -1
    end
    values["count of the tag " .. GRANTED_TAG] = util.safe(function()
        return abilities:GetGameplayTagCount(require("sgmod.core.tags").struct(GRANTED_TAG))
    end) or -1
    return values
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

-- The attributes that differ between two snapshots, as "<name> <before> to <after>".
local function changes(before, after)
    local parts = {}
    for name, value in pairs(after) do
        if math.abs(value - before[name]) > 0.001 then
            parts[#parts + 1] = string.format("%s %.2f to %.2f", name, before[name], value)
        end
    end
    table.sort(parts)
    return #parts > 0 and table.concat(parts, ", ") or "nothing"
end

local function run_case(index)
    local case = CASES[index]
    if not case then
        attempt("the game's own effects", function()
            local warhammer = sg.content.items.get("weapon", "Warhammer") --[[@as any]]
            return modifiers(sg.assets.load(GAME_EFFECT):GetCDO())
                .. " | Warhammer: "
                .. modifiers(warhammer.object.GameplayEffect:GetCDO())
        end)
        return finish()
    end
    local kind, id, level = case[1], case[2], case[3]
    local label = string.format("%s at level %d", id, level)
    local item = sg.content.items.get(kind, mod.name .. "_" .. id)
    if not item then
        step(label, "not in the catalog")
        return run_case(index + 1)
    end
    ---@type any
    local object = item.object
    ---@type any
    local state = sg.player.state()
    local before = attributes()
    attempt(label .. ": equip", function()
        state:EquipItem(object, level, false)
    end)
    sg.timer.after(SETTLE_MS, function()
        local with = attributes()
        step(label .. ": equipped", changes(before, with))
        attempt(label .. ": take off", function()
            state:UnEquipItem(object, level)
        end)
        sg.timer.after(SETTLE_MS, function()
            step(label .. ": taken off", changes(before, attributes()))
            run_case(index + 1)
        end)
    end)
end

-- Rolls the seed chest's draw ROLLS times and counts what comes back.
local function roll_seeds()
    local library = find("/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary")
    local require_tags = { GameplayTags = { require("sgmod.core.tags").struct("Item.Seed") }, ParentTags = {} }
    local counts, distinct, empty = {}, 0, 0
    for _ = 1, ROLLS do
        local item = library:GetRandomItem(sg.player.controller(), require_tags, {}, true, true)
        if util.valid(item) then
            local name = util.name(item) or "unnamed"
            if not counts[name] then
                counts[name] = 0
                distinct = distinct + 1
            end
            counts[name] = counts[name] + 1
        else
            empty = empty + 1
        end
    end
    local ours = {}
    for name, count in pairs(counts) do
        if name:find(mod.name, 1, true) then
            ours[#ours + 1] = name .. " " .. count
        end
    end
    table.sort(ours)
    return string.format("%d rolls, %d distinct, %d empty, ours: %s", ROLLS, distinct, empty, table.concat(ours, ", "))
end

local function probe()
    attempt("seed rolls", roll_seeds)
    for _, id in ipairs({ "Gale", "Petal" }) do
        attempt(id .. "'s deity", function()
            local item = sg.content.items.get("seed", mod.name .. "_" .. id) --[[@as any]]
            return tostring(item.deity) .. " / " .. tostring(item.deity_tag)
        end)
    end
    for _, case in ipairs(CASES) do
        local item = sg.content.items.get(case[1], mod.name .. "_" .. case[2]) --[[@as any]]
        if item and case[3] == 1 then
            attempt(case[2] .. "'s effect", function()
                return item.object.GameplayEffect:GetFullName()
                    .. ": "
                    .. modifiers(item.object.GameplayEffect:GetCDO())
            end)
        end
    end
    run_case(1)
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
