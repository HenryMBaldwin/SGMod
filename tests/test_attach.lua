---@diagnostic disable: need-check-nil, param-type-mismatch
-- Tests for sg.player.attach.

local paths = require("sgmod.game.paths")

-- Transforms as data, so placement can be checked by structure.
local function math_library(stub)
    return stub.object("Default__KismetMathLibrary", "KismetMathLibrary", {
        MakeTransform = function(_, location, rotation, scale)
            return { Translation = location, Rotator = rotation, Scale3D = scale }
        end,
        ComposeTransforms = function(_, first, second)
            return { compose = { first, second } }
        end,
        InvertTransform = function(_, transform)
            return { invert = transform }
        end,
    })
end

-- A character mesh with bones root > pelvis > head.
local function character_mesh(stub)
    local bones = { root = 0, pelvis = 1, head = 2 }
    local parents = { head = "pelvis", pelvis = "root", root = "None" }
    return stub.object("CharacterMesh0", "SkeletalMeshComponent", {
        GetBoneIndex = function(_, name)
            return bones[name:ToString()] or -1
        end,
        GetParentBone = function(_, name)
            return FName(parents[name:ToString()])
        end,
        GetRefPoseTransform = function(_, index)
            return { bone = index, Translation = { X = 0, Y = 0, Z = index * 10 } }
        end,
    })
end

local function class_name(class)
    return class:GetFName():ToString()
end

-- A pawn whose added components record what was done to them.
local function pawn(stub, name)
    local added = {}
    local character = stub.object(name, "BP_Player_C", { Mesh = character_mesh(stub) })
    function character:AddComponentByClass(class)
        local component = stub.object("Component_" .. #added, class_name(class), { calls = {} })
        for _, method in ipairs({
            "SetStaticMesh",
            "SetSkeletalMeshAsset",
            "K2_AttachToComponent",
            "K2_SetRelativeTransform",
            "SetCollisionEnabled",
            "SetCollisionObjectType",
            "SetCollisionResponseToAllChannels",
            "SetCollisionResponseToChannel",
            "SetAllBodiesBelowSimulatePhysics",
        }) do
            component[method] = function(_, ...)
                component.calls[method] = { ... }
            end
        end
        function component:GetBoneName()
            return FName("hat_root")
        end
        function component:K2_DestroyComponent()
            component.destroyed = true
        end
        added[#added + 1] = component
        return component
    end
    return character, added
end

local function in_map(stub, character)
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { Pawn = character })
    function controller:IsLocalPlayerController()
        return true
    end
    stub.instances.PlayerController = { controller }
    return controller
end

local function setup(stub)
    stub.objects["/Script/Engine.Default__KismetMathLibrary"] = math_library(stub)
    stub.objects["/Script/Engine.StaticMeshComponent"] = stub.object("StaticMeshComponent", "Class")
    stub.objects["/Script/Engine.SkeletalMeshComponent"] = stub.object("SkeletalMeshComponent", "Class")
    local static_hat = stub.object("SM_Hat", "StaticMesh")
    local skeletal_hat = stub.object("SK_Hat", "SkeletalMesh")
    stub.objects["/Game/Mods/MyHat/SM_Hat.SM_Hat"] = static_hat
    stub.objects["/Game/Mods/MyHat/SK_Hat.SK_Hat"] = skeletal_hat
    return static_hat, skeletal_hat
end

local function warnings(stub, pattern)
    local count = 0
    for _, line in ipairs(stub.printed) do
        if line:match(pattern) then
            count = count + 1
        end
    end
    return count
end

return {
    {
        "attaches to the bone with the mesh placed as modelled on the reference character",
        function(stub)
            local static_hat = setup(stub)
            local character, added = pawn(stub, "BP_Player_C_0")
            in_map(stub, character)
            local sg = require("sgmod")
            local hat = sg.player.attach("/Game/Mods/MyHat/SM_Hat.SM_Hat", {
                bone = "head",
                offset = { location = { X = 0, Y = 0, Z = 2 } },
            })
            assert(hat.active and hat.reason == nil and hat.component == added[1])
            local calls = added[1].calls
            assert(calls.SetStaticMesh[1] == static_hat)
            assert(calls.K2_AttachToComponent[1] == character.Mesh)
            assert(calls.K2_AttachToComponent[2]:ToString() == "head")

            local relative = calls.K2_SetRelativeTransform[1]
            local offset, placement = relative.compose[1], relative.compose[2]
            assert(offset.Translation.Z == 2)
            local origin, inverse = placement.compose[1], placement.compose[2]
            local pose = inverse.invert
            assert(pose.compose[1].compose[1].bone == 2 and pose.compose[1].compose[2].bone == 1)
            assert(pose.compose[2].bone == 0)
            assert(origin.Translation == pose.Translation)
            assert(calls.SetAllBodiesBelowSimulatePhysics == nil)
        end,
    },

    {
        "attaches again on every new map and stops after remove",
        function(stub)
            setup(stub)
            local hub_pawn, hub_added = pawn(stub, "BP_Player_C_0")
            local controller = in_map(stub, hub_pawn)
            function hub_pawn:GetWorld()
                return stub.object("L_Hub", "World")
            end
            local sg = require("sgmod")
            local hat = sg.player.attach("/Game/Mods/MyHat/SM_Hat.SM_Hat", { bone = "head" })
            assert(hat.component == hub_added[1])

            local run_world = stub.object("L_Run", "World")
            local run_pawn, run_added = pawn(stub, "BP_Player_C_1")
            function run_pawn:GetWorld()
                return run_world
            end
            local game_state = stub.object("BP_GameState_C_0", "BP_GameState_C")
            function game_state:GetWorld()
                return run_world
            end
            controller.Pawn = run_pawn
            stub.construct(paths.classes.game_state, game_state)
            stub.advance_frames(1)
            assert(hat.component == run_added[1] and hub_added[1].destroyed)

            hat:remove()
            assert(not hat.active and hat.component == nil and run_added[1].destroyed)
            hat:remove()
        end,
    },

    {
        "physics simulates every body below the mesh's root bone with physics-only collision",
        function(stub)
            local _, skeletal_hat = setup(stub)
            local character, added = pawn(stub, "BP_Player_C_0")
            in_map(stub, character)
            local hat = require("sgmod").player.attach("/Game/Mods/MyHat/SK_Hat.SK_Hat", {
                bone = "head",
                physics = true,
            })
            local calls = added[1].calls
            assert(hat.reason == nil and calls.SetSkeletalMeshAsset[1] == skeletal_hat)
            assert(calls.SetCollisionEnabled[1] == 2 and calls.SetCollisionObjectType[1] == 5)
            assert(calls.SetCollisionResponseToAllChannels[1] == 0)
            assert(calls.SetCollisionResponseToChannel[1] == 5 and calls.SetCollisionResponseToChannel[2] == 2)
            local simulate = calls.SetAllBodiesBelowSimulatePhysics
            assert(simulate[1]:ToString() == "hat_root" and simulate[2] == true and simulate[3] == false)
        end,
    },

    {
        "a missing mesh, missing bone or physics on a static mesh sets the reason and warns once",
        function(stub)
            setup(stub)
            local character, added = pawn(stub, "BP_Player_C_0")
            in_map(stub, character)
            local attach = require("sgmod").player.attach
            local missing = attach("/Game/Mods/MyHat/Gone.Gone", { bone = "head" })
            assert(missing.active and missing.reason == "mesh not found")
            ---@diagnostic disable-next-line: assign-type-mismatch
            local no_bone = attach("/Game/Mods/MyHat/SM_Hat.SM_Hat", { bone = "tail" })
            assert(no_bone.reason:match("no bone tail"))
            local static_physics = attach("/Game/Mods/MyHat/SM_Hat.SM_Hat", { bone = "head", physics = true })
            assert(static_physics.reason == "physics needs a skeletal mesh")
            assert(#added == 0)
            assert(warnings(stub, "sg.player.attach .*no bone tail") == 1)
        end,
    },

    {
        "waits for the player and removes every attachment on unload",
        function(stub)
            setup(stub)
            local sg = require("sgmod")
            local hat = sg.player.attach("/Game/Mods/MyHat/SM_Hat.SM_Hat", { bone = "head" })
            assert(hat.active and hat.reason == "waiting for the player" and hat.component == nil)
            stub.unload()
            assert(not hat.active)
        end,
    },

    {
        "rejects a mesh that is neither a path nor an object",
        function()
            local ok, err = pcall(require("sgmod").player.attach, 42)
            assert(not ok and tostring(err):match("mesh must be a path or a loaded mesh"))
        end,
    },
}
