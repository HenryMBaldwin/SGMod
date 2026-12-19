-- Places an NPC in the hub with sg.interactable.spawn, presses interact at it with injected input and checks on_interact runs.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 120
local PROMPT_FRAMES = 90
local SPAWN_DISTANCE_CM = 150
local PROMPT_TEXT = "Change cosmetics"
local INTERACT_ACTION = "/Game/Input/Actions/IA_Interact.IA_Interact"
local INTERACT_HOLD_FRAMES = 10
local report = { steps = {}, status = "partial", interactions = 0 }
local placed = false

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
end

local function finish()
    step("interactions", report.interactions)
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete then
        sg.timer.after_frames(30, function()
            local controller = sg.player.controller()
            pcall(function()
                ---@diagnostic disable-next-line: undefined-field
                sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

local function popup_text()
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
end

local function press_interact(done)
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
    local interact = sg.assets.load(INTERACT_ACTION)
    local held = 0
    local function hold()
        held = held + 1
        ---@diagnostic disable-next-line: undefined-field
        input:InjectInputVectorForAction(interact, { X = 1, Y = 0, Z = 0 }, {}, {})
        if held < INTERACT_HOLD_FRAMES then
            sg.timer.after_frames(1, hold)
        else
            sg.timer.after_frames(PROMPT_FRAMES, done)
        end
    end
    hold()
end

local function place(pawn)
    local location = pawn:K2_GetActorLocation()
    local forward = pawn:GetActorForwardVector()
    local npc = sg.interactable.spawn({
        map = sg.player.map() or "L_Hub",
        location = {
            X = location.X + forward.X * SPAWN_DISTANCE_CM,
            Y = location.Y + forward.Y * SPAWN_DISTANCE_CM,
            Z = location.Z - 90,
        },
        yaw = pawn:K2_GetActorRotation().Yaw + 180,
        mesh = "/Game/Characters/NPC/Blacksmith/NPC_Blacksmith.NPC_Blacksmith",
        animation = "/Game/Characters/NPC/Blacksmith/Animation/NPC_Blacksmith_Smithing_Hub.NPC_Blacksmith_Smithing_Hub",
        text = PROMPT_TEXT,
        description = "SGProbeNpc",
        on_interact = function(interacting_pawn)
            report.interactions = report.interactions + 1
            mod.log:info("on_interact with %s", tostring(util.name(interacting_pawn)))
        end,
    })
    return npc.actor and util.name(npc.actor) or "nothing spawned"
end

sg.events.on("map_loaded", function(event)
    if placed then
        return
    end
    placed = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        attempt("place npc", function()
            return place(event.pawn)
        end)
        sg.timer.after_frames(PROMPT_FRAMES, function()
            attempt("popup", popup_text)
            press_interact(function()
                attempt("screenshot", function()
                    local controller = sg.player.controller()
                    ---@diagnostic disable-next-line: undefined-field
                    sg.assets
                        .find("/Script/Engine.Default__KismetSystemLibrary")
                        :ExecuteConsoleCommand(controller, "HighResShot 1280x720", controller)
                end)
                sg.timer.after(3000, finish)
            end)
        end)
    end)
end)
