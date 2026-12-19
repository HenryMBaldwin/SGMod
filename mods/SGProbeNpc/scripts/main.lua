-- Spawns the game's base interactable in the hub with the Blacksmith's mesh and checks the game offers to interact with it.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 120
local PROMPT_FRAMES = 90
local SPAWN_DISTANCE_CM = 150
local PROMPT_TEXT = "Change cosmetics"
local INTERACTABLE_CLASS = "/Game/Blueprints/Chests/BP_Interactable_Base.BP_Interactable_Base_C"
local INTERACT_ACTION = "/Game/Input/Actions/IA_Interact.IA_Interact"
local INTERACT_HOLD_FRAMES = 10
local report = { steps = {}, status = "partial" }
local npc
local info_calls, interact_calls = 0, 0
local other_calls = {}

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    if ok then
        step(name, result == nil and "done" or tostring(result))
        return result
    end
    step(name, "error: " .. tostring(result))
end

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function finish()
    step("GetInteractionInfo calls on the NPC", info_calls)
    step("PostInteract calls on the NPC", interact_calls)
    for name, count in pairs(other_calls) do
        step(name .. " calls on the NPC", count)
    end
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete then
        sg.timer.after_frames(30, function()
            local controller = sg.player.controller()
            pcall(function()
                system_library():QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

local function is_npc(self)
    return npc ~= nil
        and util.safe(function()
                return util.unwrap(self):GetFullName() == npc:GetFullName()
            end)
            == true
end

local function hook_interaction()
    sg.hooks.blueprint("BP_Interactable_Base_C:GetInteractionInfo", {
        mutates = true,
        after = function(self, ...)
            if not is_npc(self) then
                return
            end
            info_calls = info_calls + 1
            local first_text
            for index, param in ipairs({ ... }) do
                local value = util.safe(function()
                    return param:get()
                end)
                local as_text = util.safe(function()
                    return value:ToString()
                end)
                if as_text and not first_text then
                    first_text = param
                end
                if info_calls == 1 then
                    step("param " .. index, as_text and ("text: " .. as_text) or tostring(value))
                end
            end
            if first_text then
                first_text:set(FText(PROMPT_TEXT))
                if info_calls == 1 then
                    attempt("prompt text after set", function()
                        return first_text:get():ToString()
                    end)
                end
            end
        end,
    })
    for _, name in ipairs({ "PreInteract", "RegisterInteracter", "GetPreInteractSyncType" }) do
        sg.hooks.blueprint("BP_Interactable_Base_C:" .. name, {
            after = function(self)
                if is_npc(self) then
                    other_calls[name] = (other_calls[name] or 0) + 1
                    mod.log:info("%s on the NPC", name)
                end
            end,
        })
    end
    sg.hooks.blueprint("BP_Interactable_Base_C:PostInteract", {
        after = function(self)
            if is_npc(self) then
                interact_calls = interact_calls + 1
                mod.log:info("PostInteract on the NPC")
            end
        end,
    })
end

local function spawn_npc()
    ---@type any
    local pawn = sg.player.controller().Pawn
    ---@type any
    local blacksmith = FindFirstOf("BP_Blacksmith_Hub_C")
    step("blacksmith", util.valid(blacksmith) and blacksmith:GetFullName() or "none")
    ---@type any
    local source_mesh = blacksmith.SkeletalMesh
    local mesh_asset = source_mesh:GetSkeletalMeshAsset()
    local anim_class = util.safe(function()
        return source_mesh:GetAnimInstance():GetClass()
    end)
    step("blacksmith mesh", mesh_asset:GetFullName())
    step("blacksmith anim", anim_class and anim_class:GetFullName() or "none")

    local location = pawn:K2_GetActorLocation()
    local forward = pawn:GetActorForwardVector()
    local at = {
        X = location.X + forward.X * SPAWN_DISTANCE_CM,
        Y = location.Y + forward.Y * SPAWN_DISTANCE_CM,
        Z = location.Z,
    }
    local yaw = pawn:K2_GetActorRotation().Yaw + 180
    ---@type any
    local spawned = pawn:GetWorld()
        :SpawnActor(sg.assets.load(INTERACTABLE_CLASS), at, { Pitch = 0, Yaw = yaw, Roll = 0 })
    npc = spawned
    step("spawned", util.valid(spawned) and spawned:GetFullName() or "nothing")

    local feet = source_mesh:GetRelativeTransform()
    local component =
        spawned:AddComponentByClass(sg.assets.find("/Script/Engine.SkeletalMeshComponent"), false, feet, false)
    component:SetSkeletalMeshAsset(mesh_asset)
    local animation = util.safe(function()
        return source_mesh:GetAnimInstance():GetAnimationAsset()
    end) or util.safe(function()
        return source_mesh.AnimationData.AnimToPlay
    end)
    step("blacksmith animation", animation and animation:GetFullName() or "none")
    if animation then
        component:PlayAnimation(animation, true)
    end
    step("mesh on npc", util.name(component:GetSkeletalMeshAsset()))
    attempt("IsAvailableForInteraction", function()
        return spawned:IsAvailableForInteraction(nil, pawn)
    end)
end

sg.events.on("map_loaded", function()
    sg.timer.after_frames(SETTLE_FRAMES, function()
        attempt("hook interaction", hook_interaction)
        attempt("spawn npc", spawn_npc)
        sg.timer.after_frames(PROMPT_FRAMES, function()
            attempt("popup", function()
                local found = {}
                for _, popup in ipairs(FindAllOf("W_InteractPopup_C") or {}) do
                    ---@type any
                    local widget = popup
                    local text = util.safe(function()
                        return widget.CommonInteractionText:GetText():ToString()
                    end)
                    if text then
                        found[#found + 1] = string.format("visible %s, text %q", tostring(widget:IsVisible()), text)
                    end
                end
                return #found > 0 and table.concat(found, "; ") or "none live"
            end)
            local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
            local interact = sg.assets.load(INTERACT_ACTION)
            step("input subsystem", util.valid(input) and input:GetFullName() or "none")
            local held = 0
            local function press()
                held = held + 1
                local ok, err = pcall(function()
                    ---@diagnostic disable-next-line: undefined-field
                    input:InjectInputVectorForAction(interact, { X = 1, Y = 0, Z = 0 }, {}, {})
                end)
                if held == 1 then
                    step("inject interact", ok and "done" or ("error: " .. tostring(err)))
                end
                if ok and held < INTERACT_HOLD_FRAMES then
                    sg.timer.after_frames(1, press)
                end
            end
            press()
            sg.timer.after_frames(PROMPT_FRAMES, finish)
        end)
    end)
end)
