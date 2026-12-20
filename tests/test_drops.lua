---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field, duplicate-set-field

local paths = require("sgmod.game.paths")
local util = require("sgmod.core.util")

local function enable_blueprint_hooks(stub)
    local core_paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. core_paths.ue4ss_directory .. "/UE4SS_Signatures'")
    util.write_file(
        core_paths.ue4ss_directory .. "/UE4SS-settings.ini",
        "[Hooks]\nHookProcessLocalScriptFunction = 1\n"
    )
    util.write_file(core_paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua", "-- signature")
    for _, path in pairs(paths.functions) do
        stub.loaded_functions[path] = true
    end
end

-- A tag library that knows the given tags, and an enemy's owned tags by name.
local function tag_library(stub, registered)
    local library = stub.object("Default__BlueprintGameplayTagLibrary", "BlueprintGameplayTagLibrary")
    function library:MatchesTag(tag)
        return registered[tag.TagName:ToString()] == true
    end
    function library:GetOwnedGameplayTags(actor)
        local container = { GameplayTags = {}, ParentTags = {} }
        for name in pairs(actor.owned) do
            container.GameplayTags[#container.GameplayTags + 1] = { TagName = FName(name) }
            local parent = name:match("^(.*)%.[^.]+$")
            while parent do
                container.ParentTags[#container.ParentTags + 1] = { TagName = FName(parent) }
                parent = parent:match("^(.*)%.[^.]+$")
            end
        end
        return container
    end
    stub.objects["/Script/GameplayTags.Default__BlueprintGameplayTagLibrary"] = library
end

local function player_state(stub, name, unlocked)
    local state = stub.object(name, "BP_PlayerState_C", { granted = {} })
    function state:HasMatchingProgressionTag(tag, count)
        assert(count == 1)
        return unlocked[tag.TagName:ToString()] == true
    end
    function state:ServerAddProgressionTag(tag, count, limit, write_save)
        assert(count == 1 and limit == 1 and write_save == true)
        self.granted[#self.granted + 1] = tag.TagName:ToString()
        unlocked[tag.TagName:ToString()] = true
    end
    return state
end

-- A host whose session holds the given player states, the first being the local player's.
local function session(stub, states, host)
    for _, previous in ipairs(stub.instances.PlayerController or {}) do
        previous:Destroy()
    end
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = states[1] })
    function controller:IsLocalPlayerController()
        return true
    end
    function controller:HasAuthority()
        return host ~= false
    end
    stub.instances.PlayerController = { controller }
    local wrapped = {}
    for i, state in ipairs(states) do
        wrapped[i] = stub.param(state)
    end
    stub.instances.GameStateBase = { stub.object("GameState_0", "GameStateBase", { PlayerArray = wrapped }) }
end

-- An enemy whose class chain is given most derived first.
local function enemy(stub, chain, owned)
    local object = stub.object(chain[1] .. "_0", chain[1])
    local classes = {}
    for i, name in ipairs(chain) do
        classes[i] = stub.object(name, "BlueprintGeneratedClass")
    end
    for i, class in ipairs(classes) do
        function class:GetSuperStruct()
            return classes[i + 1] or stub.invalid_object()
        end
    end
    function object:GetClass()
        return classes[1]
    end
    object.owned = owned or {}
    return object
end

local function die(stub, killed)
    stub.call_hook(paths.functions.try_spawn_loot, nil, stub.param(killed))
end

local TAG = "Progression.Mod.Hats.ValiCirclet"
local CROWN = "Progression.Mod.Hats.Crown"
local REWARD_CLASS = paths.assets.add_progression_tags_reward

-- Lets the state take the game's progression reward, granting its tag as the game does.
local function accept_rewards(stub, state, unlocked)
    stub.loadable[REWARD_CLASS] = stub.object("R_AddProgressionTags_C", "BlueprintGeneratedClass")
    state.rewards = {}
    function state:ServerGiveReward(rewards, ignore_conditions)
        assert(ignore_conditions == true)
        local definition = rewards[1]
        self.rewards[#self.rewards + 1] = definition
        unlocked[definition.Reward.Tag.TagName:ToString()] = true
    end
end

return {
    {
        "sg.unlocks.declare lists the tag in the mod's tag file and warns once about restarting",
        function(stub)
            tag_library(stub, {})
            local sg = require("sgmod")
            local unlocks = require("sgmod.unlocks")
            assert(unlocks.declare_for("Hats", "ValiCirclet") == TAG)
            assert(sg.unlocks.tag("My Mod", "Crown") == "Progression.Mod.My_Mod.Crown")
            local core_paths = require("sgmod.core.paths")
            local written = util.read_file(core_paths.tags_directory .. "/SGMod_Hats.ini")
            assert(written:find('Tag="' .. TAG .. '"', 1, true), written)
            unlocks.declare_for("Hats", "ValiCirclet")
            assert(unlocks.declare_for("Hats", "Thorn", "seed") == "Progression.Item.Mod.Hats.Thorn")
            assert(sg.unlocks.tag("Hats", "Thorn") == "Progression.Item.Mod.Hats.Thorn")
            assert(unlocks.item_tag("Hats", "Thorn") == "Progression.Item.Mod.Hats.Thorn")
            assert(unlocks.declare_for("Hats", "Blade", "weapon") == "Progression.Weapon.Mod.Hats.Blade")
            written = util.read_file(core_paths.tags_directory .. "/SGMod_Hats.ini")
            assert(written:find('Tag="Progression.Item.Mod.Hats.Thorn"', 1, true), written)
            os.execute("mkdir -p '" .. core_paths.mods_directory .. "/Filed'")
            util.write_file(
                core_paths.mods_directory .. "/Filed/content.json",
                '{ "unlocks": ["Plain", { "id": "Root", "kind": "calling" }] }'
            )
            assert(sg.unlocks.tag("Filed", "Root") == "Progression.Mushroom.Mod.Filed.Root")
            assert(sg.unlocks.tag("Filed", "Plain") == "Progression.Mod.Filed.Plain")
            local ok, err = pcall(sg.unlocks.declare, "Thorn", { kind = "blessing" })
            assert(not ok and tostring(err):find("is not one of calling, class, relic, seed, weapon", 1, true), err)
            local warnings = 0
            for _, line in ipairs(stub.printed) do
                warnings = warnings + (line:find("restart the game once", 1, true) and 1 or 0)
            end
            assert(warnings == 1)
        end,
    },

    {
        "sg.unlocks.grant gives an unlock once, on the host, once its tag is registered",
        function(stub)
            local unlocked = {}
            local state = player_state(stub, "PlayerState_0", unlocked)
            session(stub, { state })
            tag_library(stub, {})
            local unlocks = require("sgmod").unlocks
            local granted, reason = unlocks.grant(TAG)
            assert(not granted and reason:find("not registered yet", 1, true))
            tag_library(stub, { [TAG] = true })
            assert(unlocks.grant(TAG) and unlocks.has(TAG))
            granted, reason = unlocks.grant(TAG)
            assert(not granted and reason == "already unlocked" and #state.granted == 1)
            session(stub, { player_state(stub, "PlayerState_1", {}) }, false)
            granted, reason = unlocks.grant(TAG)
            assert(not granted and reason == "only the host can grant unlocks")
        end,
    },

    {
        "a drop gives each player without the unlock a roll when a matching enemy dies",
        function(stub)
            enable_blueprint_hooks(stub)
            tag_library(stub, { [TAG] = true })
            local has_it = player_state(stub, "PlayerState_0", { [TAG] = true })
            local without = player_state(stub, "PlayerState_1", {})
            session(stub, { has_it, without })
            local sg = require("sgmod")
            sg.register.drop({ enemy = "BP_BerserkerBoss", chance = 1, unlock = TAG })
            die(stub, enemy(stub, { "BP_Commoner_C", "BP_Enemy_Character_Base_C" }))
            assert(#without.granted == 0)
            die(stub, enemy(stub, { "BP_BerserkerBoss_C", "BP_Enemy_Character_Base_C" }))
            assert(#has_it.granted == 0 and without.granted[1] == TAG)
        end,
    },

    {
        "a drop matches subclasses and owned tags, and never rolls at chance 0",
        function(stub)
            enable_blueprint_hooks(stub)
            tag_library(stub, { [TAG] = true })
            local state = player_state(stub, "PlayerState_0", {})
            session(stub, { state })
            local sg = require("sgmod")
            sg.register.drop({ enemy_tag = "Character.Type.Elite", chance = 0, unlock = TAG })
            die(stub, enemy(stub, { "BP_Knight_C" }, { ["Character.Type.Elite"] = true }))
            assert(#state.granted == 0)
            sg.register.drop({
                enemy = "BP_Enemy_Character_Base",
                enemy_tag = "Character.Type.Elite",
                chance = 1,
                unlock = TAG,
            })
            die(stub, enemy(stub, { "BP_Knight_C", "BP_Enemy_Character_Base_C" }, {}))
            assert(#state.granted == 0)
            die(stub, enemy(stub, { "BP_Knight_C", "BP_Enemy_Character_Base_C" }, { ["Character.Type.Elite"] = true }))
            assert(#state.granted == 1)
            sg.register.drop({ enemy_tag = "Character.Type", chance = 1, unlock = "Progression.Mod.Hats.Crown" })
            tag_library(stub, { [TAG] = true, ["Progression.Mod.Hats.Crown"] = true })
            die(stub, enemy(stub, { "BP_Imp_C" }, { ["Character.Type.Default"] = true }))
            assert(state.granted[2] == "Progression.Mod.Hats.Crown")
        end,
    },

    {
        "an item drop spawns the item's pickup through the game's loot manager",
        function(stub)
            enable_blueprint_hooks(stub)
            session(stub, { player_state(stub, "PlayerState_0", {}) })
            local spawned = {}
            local manager = stub.object("NG_LootManager_0", "NG_LootManager")
            function manager:GetLootSpawnTransform(source)
                return { source = source }
            end
            function manager:SpawnLoot(item, transform, level)
                spawned[#spawned + 1] = { item = item, transform = transform, level = level }
            end
            local manager_class = stub.object("Default__NG_LootManager", "NG_LootManager")
            function manager_class:GetLootManager()
                return manager
            end
            stub.objects["/Script/NinjaGarden.Default__NG_LootManager"] = manager_class
            local lantern = { kind = "relic", id = "Lantern", object = stub.object("Utility_Lantern", "NG_ItemAsset") }
            local items = require("sgmod.content.items")
            local get = items.get
            items.get = function(kind, id)
                return kind == "relic" and id == "Lantern" and lantern or nil
            end
            require("sgmod").register.drop({ enemy = "BP_BerserkerBoss", chance = 1, item = "relic:Lantern" })
            local boss = enemy(stub, { "BP_BerserkerBoss_C" })
            die(stub, boss)
            items.get = get
            assert(#spawned == 1 and spawned[1].item == lantern.object)
            assert(spawned[1].transform.source == boss and spawned[1].level == 1)
        end,
    },

    {
        "sg.register.drop checks its options at the caller",
        function()
            local drop = require("sgmod").register.drop
            for options, message in pairs({
                [{ chance = 1, unlock = "A" }] = "pass enemy, enemy_tag or both",
                [{ enemy = "BP_Boss", chance = 2, unlock = "A" }] = "chance must be from 0 to 1",
                [{ enemy = "BP_Boss", chance = 1 }] = "pass item, unlock or both",
                [{ enemy = "BP_Boss", chance = 1, item = "Lantern" }] = 'item must be "<kind>:<id>"',
                [{ enemy = 5, chance = 1, unlock = "A" }] = "options.enemy must be a string",
            }) do
                local ok, err = pcall(function()
                    drop(options)
                end)
                assert(not ok and tostring(err):find("test_drops.lua:%d+: sg.register.drop: "), tostring(err))
                assert(tostring(err):find(message, 1, true), tostring(err))
            end
        end,
    },

    {
        "sg.unlocks.grant with a message grants through the game's reward, which shows its toast",
        function(stub)
            local unlocked = {}
            local state = player_state(stub, "PlayerState_0", unlocked)
            accept_rewards(stub, state, unlocked)
            session(stub, { state })
            tag_library(stub, { [TAG] = true })
            local unlocks = require("sgmod").unlocks
            assert(unlocks.grant(TAG, nil, { message = "Vali's Circlet" }))
            local definition = state.rewards[1]
            assert(#state.granted == 0 and definition.Text:ToString() == "Vali's Circlet")
            assert(definition.Reward.Tag.TagName:ToString() == TAG and definition.Reward.Limit == 1)
            assert(definition.Tags.GameplayTags[1].TagName:ToString() == TAG)
            assert(unlocks.has(TAG))
            ---@diagnostic disable-next-line: assign-type-mismatch
            local ok, err = pcall(unlocks.grant, CROWN, nil, { message = 3 })
            assert(not ok and err:find("options.message", 1, true), err)
        end,
    },

    {
        "the local player's unlocks are recorded, merged with other mods' records and restored when dropped",
        function(stub)
            local unlocked = {}
            local state = player_state(stub, "PlayerState_0", unlocked)
            local other = player_state(stub, "PlayerState_1", {})
            session(stub, { state, other })
            tag_library(stub, { [TAG] = true, [CROWN] = true })
            local unlocks = require("sgmod.unlocks")
            assert(unlocks.grant(TAG) and unlocks.grant(CROWN, other))
            assert(table.concat(unlocks.recorded(), ",") == TAG)
            local ledger = SGMOD_SAVES .. "/sgmod_unlocks.sav"
            local written = util.load_table(ledger)
            written.unlocks["Progression.Mod.Other.Cape"] = true
            util.save_table(ledger, written)
            assert(unlocks.grant(CROWN))
            assert(table.concat(unlocks.recorded(), ",") == CROWN .. "," .. TAG .. ",Progression.Mod.Other.Cape")
            unlocked[TAG], unlocked[CROWN] = nil, nil
            state.granted = {}
            assert(unlocks.restore() == 2)
            assert(table.concat(state.granted, ",") == CROWN .. "," .. TAG)
            assert(unlocks.restore() == 0)
        end,
    },

    {
        "a progression reset of the local player forgets the recorded unlocks",
        function(stub)
            enable_blueprint_hooks(stub)
            local state = player_state(stub, "PlayerState_0", {})
            local other = player_state(stub, "PlayerState_1", {})
            session(stub, { state, other })
            tag_library(stub, { [TAG] = true })
            local unlocks = require("sgmod.unlocks")
            unlocks.keep_ledger()
            assert(unlocks.grant(TAG))
            stub.call_hook(paths.functions.reset_progression, nil, stub.param(other))
            assert(#unlocks.recorded() == 1)
            stub.call_hook(paths.functions.reset_progression, nil, stub.param(state))
            assert(#unlocks.recorded() == 0)
        end,
    },
    {
        "a drop's message goes to the game's reward toast with the unlock",
        function(stub)
            enable_blueprint_hooks(stub)
            tag_library(stub, { [TAG] = true })
            local unlocked = {}
            local state = player_state(stub, "PlayerState_0", unlocked)
            accept_rewards(stub, state, unlocked)
            session(stub, { state })
            local sg = require("sgmod")
            local ok, err = pcall(sg.register.drop, { enemy = "BP_BerserkerBoss", chance = 1, message = "Hat" })
            assert(not ok and err:find("message needs unlock", 1, true), err)
            sg.register.drop({ enemy = "BP_BerserkerBoss", chance = 1, unlock = TAG, message = "Vali's Circlet" })
            die(stub, enemy(stub, { "BP_BerserkerBoss_C", "BP_Enemy_Character_Base_C" }))
            assert(state.rewards[1].Text:ToString() == "Vali's Circlet" and unlocked[TAG])
        end,
    },
}
