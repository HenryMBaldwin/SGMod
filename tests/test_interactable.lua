---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for sg.interactable.spawn.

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

-- A world named map whose spawned actors record their components and whether they were destroyed.
local function world(stub, map)
    local spawned = {}
    local object = stub.object(map, "World")
    function object:SpawnActor(class, location, rotation)
        local actor = stub.object("Interactable_" .. #spawned, "BP_Interactable_Base_C", {
            class = class,
            location = location,
            rotation = rotation,
            components = {},
        })
        function actor:AddComponentByClass(component_class)
            local component = stub.object("Component", component_class:GetFName():ToString(), { calls = {} })
            for _, method in ipairs({ "SetStaticMesh", "SetSkeletalMeshAsset", "PlayAnimation" }) do
                component[method] = function(_, ...)
                    component.calls[method] = { ... }
                end
            end
            actor.components[#actor.components + 1] = component
            return component
        end
        function actor:K2_DestroyActor()
            actor.destroyed = true
        end
        spawned[#spawned + 1] = actor
        return actor
    end
    return object, spawned
end

-- Puts the local player in a new world, as a map load does.
local function load_map(stub, map)
    local level, spawned = world(stub, map)
    local pawn = stub.object("BP_Player_C_" .. map, "BP_Player_C")
    function pawn:GetWorld()
        return level
    end
    local controller = stub.instances.PlayerController and stub.instances.PlayerController[1]
    if not controller then
        controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C")
        function controller:IsLocalPlayerController()
            return true
        end
        stub.instances.PlayerController = { controller }
    end
    controller.Pawn = pawn
    function controller:GetWorld()
        return level
    end
    local game_state = stub.object("BP_GameState_C_" .. map, "BP_GameState_C")
    function game_state:GetWorld()
        return level
    end
    stub.construct(paths.classes.game_state, game_state)
    stub.advance_frames(2)
    return spawned, pawn
end

local function setup(stub)
    enable_blueprint_hooks(stub)
    stub.objects[paths.classes.interactable] = stub.object("BP_Interactable_Base_C", "BlueprintGeneratedClass")
    stub.objects["/Script/Engine.StaticMeshComponent"] = stub.object("StaticMeshComponent", "Class")
    stub.objects["/Script/Engine.SkeletalMeshComponent"] = stub.object("SkeletalMeshComponent", "Class")
    stub.objects["/Game/Mods/Npc/SK_Npc.SK_Npc"] = stub.object("SK_Npc", "SkeletalMesh")
    stub.objects["/Game/Mods/Npc/A_Idle.A_Idle"] = stub.object("A_Idle", "AnimSequence")
end

local function options(on_interact)
    return {
        map = "L_Hub",
        location = { X = 100, Y = 200, Z = 0 },
        yaw = 90,
        mesh = "/Game/Mods/Npc/SK_Npc.SK_Npc",
        animation = "/Game/Mods/Npc/A_Idle.A_Idle",
        text = "Change cosmetics",
        description = "Hats and more",
        on_interact = on_interact,
    }
end

-- Calls GetInteractionInfo on actor as the game does, returning the prompt and description it ends with.
local function interaction_info(stub, actor)
    local prompt, description = stub.param(FText("Interact")), stub.param(FText(""))
    stub.call_hook(
        paths.functions.interaction_info,
        nil,
        stub.param(actor),
        stub.param({}),
        stub.param({}),
        stub.param(1.0),
        prompt,
        description
    )
    return prompt:get():ToString(), description:get():ToString()
end

return {
    {
        "an interactable is placed on its map with its mesh, shows its prompt and calls on_interact",
        function(stub)
            setup(stub)
            local interacted = {}
            local sg = require("sgmod")
            local interactable = sg.interactable.spawn(options(function(pawn)
                interacted[#interacted + 1] = pawn
            end))
            local spawned, pawn = load_map(stub, "L_Hub")
            local actor = spawned[1]
            assert(#spawned == 1 and interactable.actor == actor)
            assert(actor.location.X == 100 and actor.rotation.Yaw == 90)
            local component = actor.components[1]
            assert(component:GetClass():GetFName():ToString() == "SkeletalMeshComponent")
            assert(component.calls.SetSkeletalMeshAsset[1]:GetFName():ToString() == "SK_Npc")
            assert(component.calls.PlayAnimation[2] == true)

            local prompt, description = interaction_info(stub, actor)
            assert(prompt == "Change cosmetics" and description == "Hats and more")
            local chest = stub.object("BP_SeedChoice_C_0", "BP_SeedChoice_C")
            assert(interaction_info(stub, chest) == "Interact")

            stub.call_hook(paths.functions.post_interact, nil, stub.param(chest), stub.param(pawn))
            stub.call_hook(paths.functions.post_interact, nil, stub.param(actor), stub.param(pawn))
            assert(#interacted == 1 and interacted[1] == pawn)
        end,
    },

    {
        "an interactable stays off other maps, comes back on its own, and removing it destroys it",
        function(stub)
            setup(stub)
            local sg = require("sgmod")
            local interactable = sg.interactable.spawn(options(function() end))
            assert(#load_map(stub, "L_MasterLevel") == 0 and interactable.actor == nil)
            local spawned = load_map(stub, "L_Hub")
            assert(#spawned == 1)
            interactable:remove()
            interactable:remove()
            assert(spawned[1].destroyed and not interactable.active)
            assert(#load_map(stub, "L_Hub") == 0)
        end,
    },

    {
        "an interactable with a class spawns the mod's Blueprint and leaves its prompt alone",
        function(stub)
            setup(stub)
            local base = stub.objects[paths.classes.interactable]
            local class_path = "/Game/Mods/Npc/BP_Npc.BP_Npc_C"
            local npc_class = stub.object("BP_Npc_C", "BlueprintGeneratedClass")
            function npc_class:IsChildOf(other)
                return other == base
            end
            stub.loadable[class_path] = npc_class
            local interacted = 0
            local sg = require("sgmod")
            local interactable = sg.interactable.spawn({
                map = "L_Hub",
                location = { X = 1, Y = 2, Z = 3 },
                class = class_path,
                on_interact = function()
                    interacted = interacted + 1
                end,
            })
            local spawned, pawn = load_map(stub, "L_Hub")
            local actor = spawned[1]
            assert(#spawned == 1 and actor.class == npc_class and #actor.components == 0)
            assert(stub.active_hooks(paths.functions.interaction_info) == 0)
            stub.call_hook(paths.functions.post_interact, nil, stub.param(actor), stub.param(pawn))
            assert(interacted == 1)

            sg.interactable.spawn(options(function() end))
            assert(interaction_info(stub, actor) == "Interact")
            interactable:remove()

            local stranger = "/Game/Mods/Npc/BP_Prop.BP_Prop_C"
            local prop_class = stub.object("BP_Prop_C", "BlueprintGeneratedClass")
            function prop_class:IsChildOf()
                return false
            end
            stub.loadable[stranger] = prop_class
            local misplaced =
                sg.interactable.spawn({ map = "L_Hub", location = { X = 1, Y = 2, Z = 3 }, class = stranger })
            sg.interactable.spawn({
                map = "L_Hub",
                location = { X = 1, Y = 2, Z = 3 },
                class = "/Game/Mods/Npc/BP_Gone.BP_Gone_C",
            })
            load_map(stub, "L_Hub")
            assert(misplaced.actor == nil)
            local log = table.concat(stub.printed, "\n")
            assert(log:find("BP_Prop.BP_Prop_C does not derive from the game's interactable", 1, true), log)
            assert(log:find("class not found: /Game/Mods/Npc/BP_Gone.BP_Gone_C", 1, true), log)
        end,
    },

    {
        "sg.interactable.spawn checks its options",
        function(stub)
            setup(stub)
            local sg = require("sgmod")
            local bad = options(function() end)
            bad.location = { X = 1, Y = 2 }
            local ok, err = pcall(sg.interactable.spawn, bad)
            assert(not ok and err:find("X, Y and Z", 1, true), err)
            bad = options(nil)
            ok, err = pcall(sg.interactable.spawn, bad)
            assert(not ok and err:find("on_interact", 1, true), err)
            bad = options(function() end)
            bad.class = "/Game/Mods/Npc/BP_Npc.BP_Npc_C"
            ok, err = pcall(sg.interactable.spawn, bad)
            assert(not ok and err:find("options.mesh belongs in the Blueprint when class is given", 1, true), err)
        end,
    },
}
