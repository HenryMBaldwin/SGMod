-- Rolls seed chests with rules tied to blessings the player holds, alone and with the game's By Ancient Decree. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_NewSeed.BP_SeedChoice_NewSeed_C"
local ALLOWED = { "dream", "heretic", "tree" }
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

local seen_player = "no rule ran"

sg.offers.rule("seed_chest", function(offer)
    seen_player = util.valid(offer.player) and "the chest's player" or "no player"
end)

sg.offers.rule("seed_chest", function(offer)
    offer.count = offer.count + 2
end, { has = "blessing:" .. mod.name .. "_Indecisive" })

sg.offers.rule("seed_chest", function(offer)
    offer.count = offer.count - 1
    offer.deities = {}
    for index, id in ipairs(ALLOWED) do
        offer.deities[index] = sg.content.deities.by_id(id)
    end
end, { has = "blessing:" .. mod.name .. "_Restriction" })

sg.offers.rule("prayer_statues", function(offer)
    offer.count = 1
    offer.items = {}
    for index, id in ipairs(ALLOWED) do
        offer.items[index] = sg.content.deities.by_id(id)
    end
end, { has = "calling:" .. mod.name .. "_Trinitarian" })

local statue_deities = {}
sg.events.on("statue_setup", function(event)
    statue_deities[#statue_deities + 1] = tostring(event.deity and event.deity.id or event.deity_tag)
end)

-- Spawns a set of prayer statues `rounds` times and records the deities each set shows.
local function statues(name, rounds, done)
    if rounds == 0 then
        return done()
    end
    ---@type any
    local pawn = sg.player.controller().Pawn
    local at = pawn:K2_GetActorLocation()
    statue_deities = {}
    ---@type any
    local group = pawn:GetWorld():SpawnActor(sg.assets.load(STATUES), { X = at.X - 600, Y = at.Y, Z = at.Z }, {})
    sg.timer.after(SETTLE_MS, function()
        step(name, string.format("%d statues: %s", #statue_deities, table.concat(statue_deities, ", ")))
        group:K2_DestroyActor()
        sg.timer.after(500, function()
            statues(name, rounds - 1, done)
        end)
    end)
end

local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"

local function abilities()
    local library = sg.assets.find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary") --[[@as any]]
    return library:GetAbilitySystemComponent(sg.player.controller().Pawn)
end

-- Tries the player's relic with and without a blessing that holds the relic cooldown tag, and adds level ups.
local function primordial(done)
    ---@type any
    local state = sg.player.state()
    local relic
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == "relic" then
            relic = item
        end
    end
    step("relic held", relic and relic.id or "none")
    local ability
    for _, spec in ipairs(util.list(abilities().ActivatableAbilities.Items)) do
        local name = util.valid(spec.Ability) and util.name(spec.Ability:GetClass()) or ""
        if name:find("^GA_Utility_") then
            ability = spec.Ability:GetClass()
        end
    end
    step("relic ability", tostring(ability and util.name(ability)))
    local blessing = sg.content.items.get("blessing", mod.name .. "_Primordial") --[[@as any]]
    local function try(name, after)
        local ok, result = pcall(function()
            return abilities():TryActivateAbilityByClass(ability, true)
        end)
        step(name, ok and tostring(result) or ("error: " .. tostring(result)))
        sg.timer.after(SETTLE_MS, after)
    end
    state:EquipItem(blessing.object, 1, false)
    sg.timer.after(SETTLE_MS, function()
        try("relic used while holding Primordial Form", function()
            state:UnEquipItem(blessing.object, 1)
            sg.timer.after(SETTLE_MS, function()
                try("relic used after giving it up", function()
                    local before = state.LevelUps
                    state:AddLevelUps(10)
                    sg.timer.after(500, function()
                        step("level ups", string.format("%s to %s", tostring(before), tostring(state.LevelUps)))
                        done()
                    end)
                end)
            end)
        end)
    end)
end

local died = {}
sg.events.on("enemy_died", function(event)
    died[#died + 1] = event
end)

-- Kills a Commoner with the player's weapon, then spawns one on the player's team where it died.
local function mutiny(done)
    ---@type any
    local pawn = sg.player.controller().Pawn
    local at = pawn:K2_GetActorLocation()
    local facing = { Pitch = 0, Yaw = 0, Roll = 0 }
    pawn:K2_SetActorRotation(facing, true)
    sg.player.controller():SetControlRotation(facing)
    local class = sg.assets.load(COMMONER)
    ---@type any
    local enemy = pawn:GetWorld():SpawnActor(class, { X = at.X + 130, Y = at.Y, Z = at.Z }, facing)
    local weapon
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == "weapon" then
            weapon = item --[[@as any]]
        end
    end
    died = {}
    local function swing(tries)
        if #died > 0 or tries > 5 then
            local event = died[1]
            step(
                "kill",
                event
                        and string.format(
                            "after %d swings, credited to %d players, local player among them: %s",
                            tries - 1,
                            #event.players,
                            tostring(
                                event.players[1] ~= nil
                                    and util.address(event.players[1]) == util.address(sg.player.state())
                            )
                        )
                    or "the Commoner did not die"
            )
            if not event then
                return done()
            end
            local where = event.enemy:K2_GetActorLocation()
            local ok, result = pcall(function()
                local kismet = sg.assets.find("/Script/Engine.Default__KismetSystemLibrary") --[[@as any]]
                local manager = FindFirstOf("NG_EnemyManager") --[[@as any]]
                return manager:SpawnEnemyUnSafe({
                    Class = kismet:Conv_ClassToSoftClassReference(event.enemy:GetClass()),
                    SpawnTransform = {
                        Translation = { X = where.X, Y = where.Y + 200, Z = where.Z },
                        Rotation = { X = 0, Y = 0, Z = 0, W = 1 },
                        Scale3D = { X = 1, Y = 1, Z = 1 },
                    },
                    bAutoInit = true,
                    bStartInCombat = true,
                    Lifetime = 20,
                    TeamID = pawn:GetTeamId(),
                    Owner = pawn,
                    Instigator = pawn,
                })
            end)
            step(
                "spawn on the player's team",
                ok and tostring(util.valid(result) and util.name(result:GetClass())) or ("error: " .. tostring(result))
            )
            sg.timer.after(SETTLE_MS * 2, function()
                if ok and util.valid(result) then
                    step(
                        "the spawned Commoner",
                        string.format(
                            "is a summon: %s, alive: %s",
                            tostring(result:IsSummon()),
                            tostring(not result:IsDeadOrDying())
                        )
                    )
                end
                done()
            end)
            return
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

local function statue_cases()
    ---@type any
    local state = sg.player.state()
    local calling = sg.content.items.get("calling", mod.name .. "_Trinitarian") --[[@as any]]
    statues("statues without the calling", 1, function()
        state:EquipItem(calling.object, 1, false)
        sg.timer.after(SETTLE_MS, function()
            statues("statues with Trinitarian", 2, function()
                primordial(function()
                    mutiny(finish)
                end)
            end)
        end)
    end)
end

-- Each case: its name, whether the chest has the game's By Ancient Decree, and the probe's blessings held.
local CASES = {
    { "nothing", false, {} },
    { "Indecisive", false, { "Indecisive" } },
    { "By Ancient Decree", true, {} },
    { "By Ancient Decree and Indecisive", true, { "Indecisive" } },
    { "Earthly Restriction", false, { "Restriction" } },
    { "all three", true, { "Restriction", "Indecisive" } },
}

local function run_case(index)
    local case = CASES[index]
    if not case then
        return statue_cases()
    end
    ---@type any
    local state = sg.player.state()
    ---@type any
    local pawn = sg.player.controller().Pawn
    local held = {}
    for _, id in ipairs(case[3]) do
        local item = sg.content.items.get("blessing", mod.name .. "_" .. id) --[[@as any]]
        state:EquipItem(item.object, 1, false)
        held[#held + 1] = item
    end
    sg.timer.after(SETTLE_MS, function()
        local at = pawn:K2_GetActorLocation()
        ---@type any
        local chest = pawn:GetWorld():SpawnActor(sg.assets.load(CHEST), { X = at.X + 300, Y = at.Y, Z = at.Z }, {})
        sg.timer.after(SETTLE_MS, function()
            seen_player = "no rule ran"
            local ok, err = pcall(function()
                -- The game sets the chest's player when one opens it.
                chest.PlayerStateRef = state
                chest.FathersFavor = case[2]
                chest:GenerateLootList()
            end)
            sg.timer.after(500, function()
                local seeds = {}
                for position, object in ipairs(util.list(chest.LootList)) do
                    local item = sg.content.items.from_object(object)
                    seeds[position] = item and (item.id .. " (" .. tostring(item.deity) .. ")") or "unknown"
                end
                step(
                    case[1],
                    ok
                            and string.format(
                                "%d shown of %d rolled, rule saw %s: %s",
                                chest.NumberOfItems,
                                #seeds,
                                seen_player,
                                table.concat(seeds, ", ")
                            )
                        or ("error: " .. tostring(err))
                )
                chest:K2_DestroyActor()
                for _, item in ipairs(held) do
                    state:UnEquipItem(item.object, 1)
                end
                sg.timer.after(500, function()
                    run_case(index + 1)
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
            local ok, err = pcall(run_case, 1)
            if not ok then
                step("probe", "error: " .. tostring(err))
                finish()
            end
        end)
    end
end)
