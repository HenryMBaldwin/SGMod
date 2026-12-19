-- SGProbePak: shows a mesh from a mod pak on the player with sg.player.attach, measures its physics, then quits.

---@diagnostic disable: undefined-global, need-check-nil

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        quit_when_complete = true,
        interactive = false,
        mesh_path = "/Game/Mods/SGValiHatPhysics/SK_Vali_Hat.SK_Vali_Hat",
        bone = "head",
        physics = true,
        -- "local" uses sg.player.attach, "player" passes the local PlayerState, "actor" uses sg.attach.
        attach_mode = "local",
        -- Passed to sg.player.attach as options.offset when set.
        offset = nil,
    },
})

local capture_directory = mod.paths.root .. "/capture"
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

local function report_physics(component)
    for _, bone in ipairs({ TRACKED_BONE, HAT_ROOT }) do
        step(
            bone .. " simulating",
            util.safe(function()
                return component:IsSimulatingPhysics(FName(bone))
            end)
        )
    end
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

local attach_options = { bone = mod.config.bone, physics = mod.config.physics, offset = mod.config.offset }
local hat
if mod.config.attach_mode == "local" then
    hat = sg.player.attach(mod.config.mesh_path, attach_options)
end

local function attach_after_load(pawn)
    if mod.config.attach_mode == "player" then
        attach_options.player = sg.player.state()
        hat = sg.player.attach(mod.config.mesh_path, attach_options)
    elseif mod.config.attach_mode == "actor" then
        hat = sg.attach(pawn, mod.config.mesh_path, attach_options)
    end
    step("attach mode", mod.config.attach_mode)
end

local function measure(pawn)
    attach_after_load(pawn)
    local component = hat.component
    step("attached", component ~= nil)
    if not component then
        step("reason", hat.reason)
        return finish()
    end
    step("component", util.class_name(component))
    step("material", util.safe(function()
        return component:GetMaterial(0):GetFullName()
    end) or "none")
    step("placement", util.safe(function()
        local at = component:K2_GetComponentLocation()
        local head = pawn.Mesh:GetSocketLocation(FName(mod.config.bone))
        local scale = component:K2_GetComponentScale()
        return string.format(
            "%.0f %.0f %.0f cm from the %s bone, scale %.2f, visible %s",
            at.X - head.X,
            at.Y - head.Y,
            at.Z - head.Z,
            mod.config.bone,
            scale.X,
            tostring(component:IsVisible())
        )
    end) or "unknown")
    if not mod.config.physics then
        screenshot()
        return sg.timer.after_frames(SCREENSHOT_WAIT_FRAMES, finish)
    end
    report_physics(component)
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

if not mod.config.interactive then
    sg.events.on("map_loaded", function(event)
        if event.map == "L_Hub" and not started then
            started = true
            sg.timer.after_frames(30, function()
                measure(event.pawn)
            end)
        end
    end)
end
