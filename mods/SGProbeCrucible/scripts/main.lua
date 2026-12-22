-- Checks the installed SGCrucible mod: its chest and statue rules, Primordial Form and Mutiny. Run with SGTestRoom and --keep SGCrucible.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_NewSeed.BP_SeedChoice_NewSeed_C"
local CRUCIBLE = "SGCrucible"
local UPGRADE_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_UpgradeSeed.BP_SeedChoice_UpgradeSeed_C"
local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local SETTLE_MS = 1500
local STATUES = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        ---@diagnostic disable-next-line: undefined-field
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

---@return any
local function crucible(kind, id)
    return sg.content.items.get(kind, CRUCIBLE .. "_" .. id)
end

---@return any
local function pawn()
    return sg.player.controller().Pawn
end

---@return any
local function state()
    return sg.player.state()
end

local function hold(items, fn)
    for _, item in ipairs(items) do
        state():EquipItem(item.object, 1, false)
    end
    sg.timer.after(SETTLE_MS, function()
        fn(function(done)
            for _, item in ipairs(items) do
                state():UnEquipItem(item.object, 1)
            end
            sg.timer.after(500, done)
        end)
    end)
end

-- Spawns a chest for the local player, rolls it and gives the seeds it holds and the picks it allows.
local function roll(class, decree, done)
    local at = pawn():K2_GetActorLocation()
    ---@type any
    local chest = pawn():GetWorld():SpawnActor(sg.assets.load(class), { X = at.X + 300, Y = at.Y, Z = at.Z }, {})
    sg.timer.after(SETTLE_MS, function()
        local ok, err = pcall(function()
            -- The game sets the chest's player when one opens it.
            chest.PlayerStateRef = state()
            chest.FathersFavor = decree
            chest:GenerateLootList()
        end)
        sg.timer.after(500, function()
            local seeds, picks = {}, 1
            for position, object in ipairs(util.list(chest.LootList)) do
                local item = sg.content.items.from_object(object)
                seeds[position] = item and (item.id .. " (" .. tostring(item.deity) .. ")") or "unknown"
            end
            for _, name in ipairs(util.list(chest.Tags)) do
                if name:ToString() == "SGMod.PickAgain" then
                    picks = picks + 1
                end
            end
            chest:K2_DestroyActor()
            done(
                ok and string.format("%d seeds, %d picks: %s", #seeds, picks, table.concat(seeds, ", "))
                    or ("error: " .. tostring(err))
            )
        end)
    end)
end

-- Each case: its name, the chest's class, whether it has the game's By Ancient Decree, the blessings held, and
-- whether the player also holds two seeds.
local CHESTS = {
    { "chest: nothing", CHEST, false, {} },
    { "chest: Indecisive", CHEST, false, { "Indecisive" } },
    { "chest: By Ancient Decree and Indecisive", CHEST, true, { "Indecisive" } },
    { "chest: Earthly Restriction", CHEST, false, { "EarthlyRestriction" } },
    { "chest: Earthly Restriction and Indecisive", CHEST, false, { "EarthlyRestriction", "Indecisive" } },
    { "chest: Fertilizer on a plain chest", CHEST, false, { "Fertilizer" } },
    { "upgrade chest: nothing", UPGRADE_CHEST, false, {}, true },
    { "upgrade chest: Fertilizer", UPGRADE_CHEST, false, { "Fertilizer" }, true },
}

local function chests(index, done)
    local case = CHESTS[index]
    if not case then
        return done()
    end
    local held = {}
    for position, id in ipairs(case[4]) do
        held[position] = crucible("blessing", id)
    end
    -- An upgrade chest offers upgrades only to a player who has seeds.
    if case[5] then
        held[#held + 1] = sg.content.items.get("seed", "Wildfire")
        held[#held + 1] = sg.content.items.get("seed", "HealStatBuff")
    end
    hold(held, function(release)
        roll(case[2], case[3], function(result)
            step(case[1], result)
            release(function()
                chests(index + 1, done)
            end)
        end)
    end)
end

local statue_deities = {}
sg.events.on("statue_setup", function(event)
    statue_deities[#statue_deities + 1] = tostring(event.deity and event.deity.id or event.deity_tag)
end)

local function statues(name, rounds, done)
    if rounds == 0 then
        return done()
    end
    local at = pawn():K2_GetActorLocation()
    statue_deities = {}
    ---@type any
    local group = pawn():GetWorld():SpawnActor(sg.assets.load(STATUES), { X = at.X - 600, Y = at.Y, Z = at.Z }, {})
    sg.timer.after(SETTLE_MS, function()
        step(name, string.format("%d statues: %s", #statue_deities, table.concat(statue_deities, ", ")))
        group:K2_DestroyActor()
        sg.timer.after(500, function()
            statues(name, rounds - 1, done)
        end)
    end)
end

local function abilities()
    local library = sg.assets.find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary") --[[@as any]]
    return library:GetAbilitySystemComponent(pawn())
end

local function relic_works()
    local ability
    for _, spec in ipairs(util.list(abilities().ActivatableAbilities.Items)) do
        local name = util.valid(spec.Ability) and util.name(spec.Ability:GetClass()) or ""
        if name:find("^GA_Utility_") then
            ability = spec.Ability:GetClass()
        end
    end
    return tostring(abilities():TryActivateAbilityByClass(ability, true))
end

local function primordial(done)
    local blessing = crucible("blessing", "PrimordialForm")
    local before = state().LevelUps
    state():EquipItem(blessing.object, 1, false)
    sg.timer.after(SETTLE_MS, function()
        step("Primordial Form: relic works", relic_works())
        step("Primordial Form: level ups", string.format("%s to %s", tostring(before), tostring(state().LevelUps)))
        state():EquipItem(blessing.object, 1, false)
        sg.timer.after(SETTLE_MS, function()
            step("Primordial Form: level ups after it is equipped again", tostring(state().LevelUps))
            state():UnEquipItem(blessing.object, 1)
            sg.timer.after(SETTLE_MS * 4, function()
                step("taken off once after two equips: relic works", relic_works())
                state():UnEquipItem(blessing.object, 1)
                sg.timer.after(SETTLE_MS * 4, function()
                    step("taken off twice: relic works", relic_works())
                    done()
                end)
            end)
        end)
    end)
end

local function summons()
    local count = 0
    for _, enemy in ipairs(FindAllOf("BP_Commoner_C") or {}) do
        ---@cast enemy any
        if enemy:IsValid() and enemy:IsSummon() and not enemy:IsDeadOrDying() then
            count = count + 1
        end
    end
    return count
end

-- Kills a Commoner with the player's weapon and records how many summons there are afterwards.
local function kill(name, done)
    local at = pawn():K2_GetActorLocation()
    local facing = { Pitch = 0, Yaw = 0, Roll = 0 }
    pawn():K2_SetActorRotation(facing, true)
    sg.player.controller():SetControlRotation(facing)
    ---@type any
    local enemy = pawn():GetWorld():SpawnActor(sg.assets.load(COMMONER), { X = at.X + 130, Y = at.Y, Z = at.Z }, facing)
    local weapon
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == "weapon" then
            weapon = item --[[@as any]]
        end
    end
    local before = summons()
    local function swing(tries)
        if not util.valid(enemy) or enemy:IsDeadOrDying() or tries > 6 then
            return sg.timer.after(SETTLE_MS * 2, function()
                step(name, string.format("killed after %d swings, summons %d to %d", tries - 1, before, summons()))
                done()
            end)
        end
        abilities():TryActivateAbilityByClass(weapon.object.PrimaryAbility, true)
        sg.timer.after(2500, function()
            swing(tries + 1)
        end)
    end
    sg.timer.after(SETTLE_MS, function()
        swing(1)
    end)
end

local function probe()
    step(
        "the mod's items",
        string.format(
            "%s, %s",
            tostring(crucible("blessing", "Mutiny") ~= nil),
            tostring(crucible("calling", "Trinitarian") ~= nil)
        )
    )
    chests(1, function()
        statues("statues: nothing", 1, function()
            hold({ crucible("calling", "Trinitarian") }, function(release)
                statues("statues: Trinitarian", 3, function()
                    release(function()
                        primordial(function()
                            kill("kill without Mutiny", function()
                                hold({ crucible("blessing", "Mutiny") }, function(release_mutiny)
                                    kill("kill with Mutiny", function()
                                        release_mutiny(finish)
                                    end)
                                end)
                            end)
                        end)
                    end)
                end)
            end)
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
