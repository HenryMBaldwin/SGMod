---@diagnostic disable: need-check-nil, param-type-mismatch

local paths = require("sgmod.game.paths")
local LIBRARY = paths.objects.item_library

local function enable_blueprint_hooks(stub)
    local util = require("sgmod.core.util")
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

local function tag(name)
    return { TagName = FName(name) }
end

local function seed(stub)
    local object = stub.object("Seed_KillHeal", "NG_ItemAsset", { ItemTag = tag("Item.Seed.KillHeal") })
    function object:GetFullName()
        return "NG_ItemAsset /Game/Seeds/Seed_KillHeal.Seed_KillHeal"
    end
    return object
end

local function add_player_and_catalog(stub, objects)
    local library = stub.object("Default__NG_ItemBlueprintFunctionLibrary", "NG_ItemBlueprintFunctionLibrary")
    function library:GetItems()
        local wrapped = {}
        for i, object in ipairs(objects) do
            wrapped[i] = stub.param(object)
        end
        return wrapped
    end
    stub.objects[LIBRARY] = library
    local state = stub.object("BP_PlayerState_C_0", "BP_PlayerState_C")
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    stub.instances.PlayerController = { controller }
    return state
end

local function recorder()
    local calls = {}
    return calls, function(fields)
        calls[#calls + 1] = fields
    end
end

return {
    {
        "names lists every event and unknown names are an error at the call",
        function()
            local events = require("sgmod").events
            local names = table.concat(events.names(), ",")
            assert(
                names
                    == "catalog_ready,enemy_died,hud_ready,item_equipped,level_shown,loot_list_generated,map_loaded,progression_tag_added,statue_group_constructed,statue_setup"
            )
            local ok, err = pcall(events.on, "statue_spawned", function() end)
            assert(not ok and tostring(err):match('unknown event "statue_spawned"; known events: catalog_ready'), err)
            ok, err = pcall(events.on, "hud_ready", nil)
            assert(not ok and tostring(err):match("fn must be a function"), err)
        end,
    },

    {
        "statue_group_constructed fires with each new statue group",
        function(stub)
            local events = require("sgmod").events
            local calls, handler = recorder()
            events.on("statue_group_constructed", handler)
            local group = stub.object("BP_Prayer_Statue_Group_C_0", "BP_Prayer_Statue_Group_C")
            stub.construct(paths.classes.statue_group, group)
            assert(#calls == 1 and calls[1].group == group)
        end,
    },

    {
        "statue_setup passes the statue actor and its deity",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local calls, handler = recorder()
            assert(events.on("statue_setup", handler).active)
            local statue = stub.object("BP_Prayer_Statue_C_0", "BP_Prayer_Statue_C", {
                PrayerTag = tag("Gameplay.Prayer.Tree"),
            })
            local component = stub.object("Statue1", "ChildActorComponent", { ChildActor = statue })
            local group = stub.object("BP_Prayer_Statue_Group_C_0", "BP_Prayer_Statue_Group_C")
            stub.call_hook(paths.functions.setup_statue, nil, stub.param(group), stub.param(component))
            assert(#calls == 1 and calls[1].group == group and calls[1].statue == statue)
            assert(calls[1].deity_tag == "Gameplay.Prayer.Tree" and calls[1].deity.name == "Magnolia")
        end,
    },

    {
        "Blueprint events are refused with a reason when Blueprint hooks are unavailable",
        function()
            local events = require("sgmod").events
            local handle = events.on("loot_list_generated", function() end)
            assert(not handle.active and type(handle.reason) == "string", tostring(handle.reason))
            local again = events.on("loot_list_generated", function() end)
            assert(not again.active and again.reason == handle.reason)
        end,
    },

    {
        "loot_list_generated passes the offer as objects and catalog entries",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local item = seed(stub)
            local stranger = stub.object("Seed_Unknown", "NG_ItemAsset")
            add_player_and_catalog(stub, { item })
            local calls, handler = recorder()
            events.on("loot_list_generated", handler)
            local chest = stub.object("BP_SeedChoice_C_0", "BP_SeedChoice_C", { LootList = { item, stranger } })
            stub.call_hook(paths.functions.generate_loot_list, nil, stub.param(chest))
            assert(#calls == 1 and calls[1].chest == chest and #calls[1].objects == 2)
            assert(#calls[1].items == 1 and calls[1].items[1].id == "KillHeal")
        end,
    },

    {
        "item_equipped passes the item, level and whether it was the local player",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local item = seed(stub)
            local local_state = add_player_and_catalog(stub, { item })
            local other_state = stub.object("BP_PlayerState_C_1", "BP_PlayerState_C")
            local calls, handler = recorder()
            events.on("item_equipped", handler)
            stub.call_hook(paths.functions.equip_item, nil, stub.param(local_state), stub.param(item), stub.param(2))
            stub.call_hook(paths.functions.equip_item, nil, stub.param(other_state), stub.param(item), stub.param(1))
            assert(#calls == 2 and calls[1].object == item and calls[1].item.id == "KillHeal")
            assert(calls[1].level == 2 and calls[1].is_local == true and calls[2].is_local == false)
        end,
    },

    {
        "item_equipped fires for a calling taken on the hub's callings screen, and not when one is put down",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local item = seed(stub)
            local local_state = add_player_and_catalog(stub, { item })
            local calls, handler = recorder()
            events.on("item_equipped", handler)
            local equip = paths.functions.equip_default_calling
            stub.call_hook(equip, nil, stub.param(local_state), stub.param(item), stub.param(1))
            stub.call_hook(equip, nil, stub.param(local_state), stub.param(nil), stub.param(1))
            assert(#calls == 1 and calls[1].object == item and calls[1].is_local == true)
        end,
    },

    {
        "enemy_died fires once when an enemy starts to die, and not for a player",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local function character(name, player_controlled)
                local actor = stub.object(name, "BP_Commoner_C")
                function actor:IsPlayerControlled()
                    return player_controlled
                end
                local component = stub.object(name .. "_Attributes", "NG_SharedAttributeComponent")
                function component:GetOwner()
                    return actor
                end
                return actor, component
            end
            local enemy, enemy_component = character("Commoner", false)
            local _, player_component = character("Player", true)
            local calls, handler = recorder()
            events.on("enemy_died", handler)
            local function change(component, old, new)
                stub.call_hook(
                    paths.functions.handle_death,
                    nil,
                    stub.param(component),
                    stub.param({ DeathState = old }),
                    stub.param({ DeathState = new })
                )
            end
            change(enemy_component, 0, 2)
            change(enemy_component, 2, 3)
            change(player_component, 0, 2)
            assert(#calls == 1 and calls[1].enemy == enemy and calls[1].is_boss == false)
            assert(#calls[1].players == 0)
            local killer = stub.object("BP_PlayerState_C_3", "BP_PlayerState_C")
            local credited, credited_component = character("Elite", false)
            credited.TotalDamageContribution = {
                ForEach = function(_, visit)
                    visit(stub.param(killer), stub.param(12))
                end,
            }
            change(credited_component, 0, 2)
            assert(#calls == 2 and calls[2].players[1] == killer)
        end,
    },

    {
        "progression_tag_added fires once per tag the game adds, saying whether it went to the local player",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local local_state = add_player_and_catalog(stub, {})
            local other_state = stub.object("BP_PlayerState_C_1", "BP_PlayerState_C")
            local calls, handler = recorder()
            events.on("progression_tag_added", handler)
            local function info(name, count)
                return { Tag = { TagName = FName(name) }, Count = count, Limit = 0, WriteSave = true }
            end
            stub.call_hook(
                paths.functions.add_progression_tags,
                nil,
                stub.param(local_state),
                stub.param({ info("Progression.Mod.Hats.Vali", 1), info("Progression.Item.Wildfire", 2) })
            )
            stub.call_hook(
                paths.functions.add_progression_tags,
                nil,
                stub.param(other_state),
                stub.param({ info("None", 1), info("Progression.Item.Taunt", 1) })
            )
            assert(#calls == 3, #calls)
            assert(calls[1].tag == "Progression.Mod.Hats.Vali" and calls[1].count == 1 and calls[1].is_local)
            assert(calls[2].tag == "Progression.Item.Wildfire" and calls[2].count == 2)
            assert(calls[3].tag == "Progression.Item.Taunt" and calls[3].is_local == false)
            assert(calls[3].player_state == other_state)
        end,
    },

    {
        "level_shown fires with the run game state each time a room is shown",
        function(stub)
            enable_blueprint_hooks(stub)
            local events = require("sgmod").events
            local calls, handler = recorder()
            events.on("level_shown", handler)
            local game_state = stub.object("BP_Run_GameState_C_0", "BP_Run_GameState_C")
            stub.call_hook(paths.functions.level_shown, nil, stub.param(game_state))
            stub.call_hook(paths.functions.level_shown, nil, stub.param(game_state))
            assert(#calls == 2 and calls[1].game_state == game_state)
        end,
    },

    {
        "hud_ready fires when a new HUD reaches the viewport and hands the current one to late subscribers",
        function(stub)
            local events = require("sgmod").events
            local early, early_handler = recorder()
            events.on("hud_ready", early_handler)
            assert(#early == 0)

            local root = stub.hud()
            function root:IsInViewport()
                return self.shown == true
            end
            stub.construct(paths.classes.hud_root, root)
            stub.advance_frames(3)
            assert(#early == 0)
            root.shown = true
            stub.advance_frames(1)
            assert(#early == 1 and early[1].root == root)
            assert(stub.active_actions() == 0)

            local late, late_handler = recorder()
            events.on("hud_ready", late_handler)
            assert(#late == 1 and late[1].root == root)

            root:Destroy()
            local after_loss, after_loss_handler = recorder()
            events.on("hud_ready", after_loss_handler)
            assert(#after_loss == 0)

            local new_root = stub.show_hud()
            assert(#early == 2 and early[2].root == new_root and #after_loss == 1)
        end,
    },

    {
        "hud_ready fires at once for a HUD that existed before the first subscription",
        function(stub)
            local root = stub.hud()
            stub.instances.W_PrimaryUILayout_C = { root }
            local calls, handler = recorder()
            require("sgmod").events.on("hud_ready", handler)
            assert(#calls == 1 and calls[1].root == root)
        end,
    },

    {
        "hud_ready gives up on a widget that never reaches the viewport",
        function(stub)
            local events = require("sgmod").events
            local calls, handler = recorder()
            events.on("hud_ready", handler)
            local root = stub.hud()
            function root:IsInViewport()
                return false
            end
            stub.construct(paths.classes.hud_root, root)
            stub.advance_frames(events.HUD_WAIT_FRAMES)
            assert(#calls == 0 and stub.active_actions() == 0)
        end,
    },

    {
        "catalog_ready fires the frame after the player state is constructed",
        function(stub)
            local events = require("sgmod").events
            local calls, handler = recorder()
            events.on("catalog_ready", handler)
            assert(#calls == 0)
            local state = add_player_and_catalog(stub, { seed(stub) })
            stub.construct(paths.classes.player_state, state)
            assert(#calls == 0)
            stub.advance_frames(1)
            assert(#calls == 1 and #calls[1].items == 1)
            stub.construct(paths.classes.player_state, state)
            stub.advance_frames(1)
            assert(#calls == 1 and not stub.construct_listeners[1].active)
            local late, late_handler = recorder()
            events.on("catalog_ready", late_handler)
            assert(#late == 1)
        end,
    },

    {
        "catalog_ready fires at once when the player already exists",
        function(stub)
            add_player_and_catalog(stub, { seed(stub) })
            local calls, handler = recorder()
            require("sgmod").events.on("catalog_ready", handler)
            assert(#calls == 1 and #stub.construct_listeners == 0)
        end,
    },

    {
        "map_loaded fires once the local pawn is in the new game state's world",
        function(stub)
            local function world_object(stub_, name)
                local world = stub_.object(name, "World")
                local function in_world(object)
                    function object:GetWorld()
                        return world
                    end
                    return object
                end
                return in_world
            end
            local in_hub = world_object(stub, "L_Hub")
            local hub_pawn = in_hub(stub.object("BP_Player_C_0", "BP_Player_C"))
            local controller =
                in_hub(stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { Pawn = hub_pawn }))
            function controller:IsLocalPlayerController()
                return true
            end
            stub.instances.PlayerController = { controller }

            local events = require("sgmod").events
            local calls, handler = recorder()
            events.on("map_loaded", handler)
            assert(#calls == 1 and calls[1].map == "L_Hub" and calls[1].pawn == hub_pawn)

            local in_run = world_object(stub, "L_Run_01")
            stub.construct(paths.classes.game_state, in_run(stub.object("BP_GameState_C_0", "BP_GameState_C")))
            stub.advance_frames(3)
            assert(#calls == 1)
            local run_pawn = in_run(stub.object("BP_Player_C_1", "BP_Player_C"))
            controller.Pawn = run_pawn
            stub.advance_frames(1)
            assert(#calls == 2 and calls[2].map == "L_Run_01" and calls[2].pawn == run_pawn)
            stub.advance_frames(5)
            assert(#calls == 2)

            stub.construct(paths.classes.game_state, stub.object("Default__BP_GameState_C", "BP_GameState_C"))
            stub.advance_frames(events.MAP_WAIT_FRAMES + 1)
            assert(#calls == 2 and stub.active_actions() == 0)

            local late, late_handler = recorder()
            events.on("map_loaded", late_handler)
            assert(#late == 1 and late[1].map == "L_Run_01")
        end,
    },

    {
        "a failing handler is reported, other handlers still run, and removed handlers stop",
        function(stub)
            local events = require("sgmod").events
            local calls, handler = recorder()
            events.on("statue_group_constructed", function()
                error("handler broke")
            end)
            local removed = events.on("statue_group_constructed", function()
                error("removed handler ran")
            end)
            removed:remove()
            removed:remove()
            events.on("statue_group_constructed", handler)
            stub.construct(paths.classes.statue_group, stub.object("Group", "BP_Prayer_Statue_Group_C"))
            assert(#calls == 1)
            local reported, ran_removed = false, false
            for _, line in ipairs(stub.printed) do
                reported = reported or line:match("handler broke") ~= nil
                ran_removed = ran_removed or line:match("removed handler ran") ~= nil
            end
            assert(reported and not ran_removed)
        end,
    },
}
