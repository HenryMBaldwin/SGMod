-- SGProbePak: loads a hat from a mod pak, attaches it to the player's head, reports each step, then quits.

---@diagnostic disable: undefined-global, need-check-nil

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        quit_when_complete = true,
        interactive = false,
        mesh_path = "/Game/Mods/SGValiHatPhysics/SK_Vali_Hat.SK_Vali_Hat",
    },
})

local capture_directory = mod.paths.root .. "/capture"
local STATIC_MESH_COMPONENT = "/Script/Engine.StaticMeshComponent"
local SKELETAL_MESH_COMPONENT = "/Script/Engine.SkeletalMeshComponent"
local BONE = "head"
local HAT_ROOT = "hat_root"
local TRACKED_BONE = "veil_12_3"
local SCREENSHOT_WAIT_FRAMES = 90
local TRACK_FRAMES = 120
local TURN_DEGREES = 90
-- Where TRACKED_BONE sits in the hat's own space at rest, in cm.
local TRACKED_REST = { X = -0.41, Y = 12.86, Z = 6.66 }
local FORWARD_CM = 100
local FORWARD_FRAMES = 15
local TURN_FRAMES = 20
-- Swing below this counts as settled, in cm.
local SETTLED_CM = 0.3
-- Engine enum values: EAttachmentRule::SnapToTarget, ECollisionEnabled::PhysicsOnly, ECollisionChannel::ECC_PhysicsBody,
-- ECollisionResponse::ECR_Ignore and ECR_Block.
local SNAP_TO_TARGET = 2
local PHYSICS_ONLY = 2
local PHYSICS_BODY = 5
local IGNORE = 0
local BLOCK = 2

local report = { steps = {}, status = "partial" }
local started = false

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    if not ok then
        step(name, "error: " .. tostring(result))
        return nil
    end
    return result
end

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function screenshot()
    local controller = sg.player.controller()
    attempt("screenshot", function()
        system_library():ExecuteConsoleCommand(controller, "HighResShot 1", controller)
    end)
end

local function finish()
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete and not mod.config.interactive then
        sg.timer.after_frames(1, function()
            local controller = sg.player.controller()
            pcall(function()
                system_library():QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

-- The bone's reference pose in component space, composed from the root down.
local function reference_transform(character_mesh, math_library, bone)
    local chain = {}
    local name = FName(bone)
    while name:ToString() ~= "None" do
        chain[#chain + 1] = character_mesh:GetRefPoseTransform(character_mesh:GetBoneIndex(name))
        name = character_mesh:GetParentBone(name)
    end
    local total = chain[1]
    for index = 2, #chain do
        total = math_library:ComposeTransforms(total, chain[index])
    end
    return total
end

local function load_mesh(path)
    local mesh = sg.assets.load(path)
    step("mesh from pak", util.valid(mesh) and mesh:GetFullName() or "not found")
    return util.valid(mesh) and mesh or nil
end

local function add_hat_component(pawn, mesh)
    local skeletal = mesh:GetClass():GetFName():ToString() == "SkeletalMesh"
    step("mesh kind", skeletal and "skeletal" or "static")
    local identity = {
        Rotation = { X = 0, Y = 0, Z = 0, W = 1 },
        Translation = { X = 0, Y = 0, Z = 0 },
        Scale3D = { X = 1, Y = 1, Z = 1 },
    }
    local class_path = skeletal and SKELETAL_MESH_COMPONENT or STATIC_MESH_COMPONENT
    local component = attempt("add component", function()
        return pawn:AddComponentByClass(sg.assets.load(class_path), true, identity, false)
    end)
    if not util.valid(component) then
        step("component", "missing")
        return nil, skeletal
    end
    attempt("set mesh", function()
        if skeletal then
            component:SetSkeletalMeshAsset(mesh)
        else
            component:SetStaticMesh(mesh)
        end
    end)
    return component, skeletal
end

local function attach_to_head(component, character_mesh)
    local math_library = sg.assets.find("/Script/Engine.Default__KismetMathLibrary")
    local head = reference_transform(character_mesh, math_library, BONE)
    local pivot = math_library:MakeTransform(
        head.Translation,
        { Pitch = 0, Yaw = 0, Roll = 0 },
        { X = 1, Y = 1, Z = 1 }
    )
    local relative = math_library:ComposeTransforms(pivot, math_library:InvertTransform(head))
    step(
        "attached",
        attempt("attach", function()
            return component:K2_AttachToComponent(
                character_mesh,
                FName(BONE),
                SNAP_TO_TARGET,
                SNAP_TO_TARGET,
                SNAP_TO_TARGET,
                false
            )
        end)
    )
    attempt("relative transform", function()
        component:K2_SetRelativeTransform(relative, false, {}, false)
    end)
end

local function start_physics(component)
    attempt("collision", function()
        component:SetCollisionEnabled(PHYSICS_ONLY)
        component:SetCollisionObjectType(PHYSICS_BODY)
        component:SetCollisionResponseToAllChannels(IGNORE)
        component:SetCollisionResponseToChannel(PHYSICS_BODY, BLOCK)
    end)
    attempt("simulate", function()
        component:SetAllBodiesBelowSimulatePhysics(FName(HAT_ROOT), true, false)
    end)
    step(
        "veil simulating",
        util.safe(function()
            return component:IsSimulatingPhysics(FName(TRACKED_BONE))
        end)
    )
    step(
        "root simulating",
        util.safe(function()
            return component:IsSimulatingPhysics(FName(HAT_ROOT))
        end)
    )
end

-- Swing from rest and distance in front of the head of the tracked veil bone, in the hat's space.
local function veil_state(component, math_library)
    return util.safe(function()
        local world = component:GetSocketLocation(FName(TRACKED_BONE))
        local veil = math_library:InverseTransformLocation(component:K2_GetComponentToWorld(), world)
        local dx, dy, dz = veil.X - TRACKED_REST.X, veil.Y - TRACKED_REST.Y, veil.Z - TRACKED_REST.Z
        return { swing = math.sqrt(dx * dx + dy * dy + dz * dz), y = veil.Y }
    end)
end

-- Runs move(frame) for the first move_frames frames, then records the veil every frame until frames have passed.
local function track_veil(component, label, move_frames, move, frames, done)
    local math_library = sg.assets.find("/Script/Engine.Default__KismetMathLibrary")
    local series, high, last_unsettled, nearest_face = {}, 0, 0, math.huge
    local frame = 0
    local function sample()
        frame = frame + 1
        if frame <= move_frames then
            attempt(label .. " move", function()
                move(frame)
            end)
        end
        local state = veil_state(component, math_library)
        if state then
            local distance, y = state.swing, state.y
            high = math.max(high, distance)
            if distance > SETTLED_CM then
                last_unsettled = frame
            end
            nearest_face = math.min(nearest_face, y)
            if frame % 5 == 0 then
                series[#series + 1] = string.format("%.1f", distance)
            end
        end
        if frame < frames then
            sg.timer.after_frames(1, sample)
        else
            step(
                label,
                string.format(
                    "swing up to %.2f cm, last unsettled frame %d of %d, nearest the face y %.2f (rest %.2f); every 5 frames: %s",
                    high,
                    last_unsettled,
                    frames,
                    nearest_face,
                    TRACKED_REST.Y,
                    table.concat(series, " ")
                )
            )
            done()
        end
    end
    sample()
end

local function run(pawn)
    if started and not mod.config.interactive then
        return
    end
    started = true
    local mesh = load_mesh(mod.config.mesh_path)
    if not mesh then
        return finish()
    end
    local character_mesh = pawn.Mesh
    local component, skeletal = add_hat_component(pawn, mesh)
    if not component then
        return finish()
    end
    attach_to_head(component, character_mesh)
    step("material", util.safe(function()
        return component:GetMaterial(0):GetFullName()
    end) or "none")
    if skeletal then
        start_physics(component)
    end
    if mod.config.interactive then
        return
    end
    if not skeletal then
        screenshot()
        return sg.timer.after_frames(SCREENSHOT_WAIT_FRAMES, finish)
    end
    local function no_move() end
    track_veil(component, "idle", 0, no_move, TRACK_FRAMES, function()
        local yaw = pawn:K2_GetActorRotation().Yaw
        local function turn(frame)
            pawn:K2_SetActorRotation({ Pitch = 0, Yaw = yaw + TURN_DEGREES * frame / TURN_FRAMES, Roll = 0 }, false)
        end
        track_veil(component, "turn", TURN_FRAMES, turn, TRACK_FRAMES, function()
            local location = pawn:K2_GetActorLocation()
            local forward = pawn:GetActorForwardVector()
            local function run_forward(frame)
                local distance = FORWARD_CM * frame / FORWARD_FRAMES
                pawn:K2_SetActorLocation({
                    X = location.X + forward.X * distance,
                    Y = location.Y + forward.Y * distance,
                    Z = location.Z,
                }, false, {}, false)
            end
            track_veil(component, "run forward", FORWARD_FRAMES, run_forward, TRACK_FRAMES, function()
                screenshot()
                sg.timer.after_frames(SCREENSHOT_WAIT_FRAMES, finish)
            end)
        end)
    end)
end

sg.events.on("map_loaded", function(event)
    if event.pawn and (mod.config.interactive or event.map == "L_Hub") then
        sg.timer.after_frames(30, function()
            run(event.pawn)
        end)
    end
end)
