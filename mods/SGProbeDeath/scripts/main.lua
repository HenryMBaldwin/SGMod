-- Drives the player into a run, kills the enemies and then the player, and records which death callbacks fire.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        quit_when_complete = true,
        -- false opens both chests without making any seed unable to drop, as a control.
    },
})

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 180
local WAIT_FRAMES = 90
local HOLD_FRAMES = 10
-- Longer than the start portal's 1 s interaction.
local LONG_HOLD_MS = 2500
local CONFIRM_TRIES = 6
local STAND_OFF_CM = 120
local ACTIONS = {
    interact = "/Game/Input/Actions/IA_Interact.IA_Interact",
    confirm = "/Game/Input/Actions/UI/IA_UI_Confirm.IA_UI_Confirm",
    select = "/Game/Input/Actions/UI/IA_UI_Select.IA_UI_Select",
}
local START_PORTAL = "/Game/Blueprints/Portal/BP_Portal_StartGame.BP_Portal_StartGame_C"
local report = { steps = {}, status = "partial", rolls = {} }
local loads = 0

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

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function finish()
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

local portal_calls = {}
local interaction_component

local function hook_portal()
    for _, name in ipairs({ "GetInteractionInfo", "IsAvailableForInteraction", "PostInteract" }) do
        sg.hooks.blueprint("BP_Portal_StartGame_C:" .. name, {
            after = function(_, ...)
                local entry = portal_calls[name] or { count = 0 }
                portal_calls[name] = entry
                entry.count = entry.count + 1
                local first_param = ...
                if name == "GetInteractionInfo" and not interaction_component then
                    interaction_component = util.safe(function()
                        return first_param:get()
                    end)
                end
                if entry.count == 1 then
                    local values = {}
                    for index, param in ipairs({ ... }) do
                        local value = util.safe(function()
                            return param:get()
                        end)
                        values[index] = util.safe(function()
                            return value:ToString()
                        end) or tostring(value)
                    end
                    entry.first = table.concat(values, " | ")
                end
            end,
        })
    end
end

local function report_portal()
    for name, entry in pairs(portal_calls) do
        step("portal " .. name, entry.count .. " calls, first: " .. tostring(entry.first))
    end
end

-- Injects the action every frame, for HOLD_FRAMES frames or, with hold_ms, until that time has passed.
local function press(action_name, done, hold_ms)
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
    local action = sg.assets.load(ACTIONS[action_name])
    local held, timed_out = 0, false
    if hold_ms then
        sg.timer.after(hold_ms, function()
            timed_out = true
        end)
    end
    local function hold()
        held = held + 1
        ---@diagnostic disable-next-line: undefined-field
        input:InjectInputVectorForAction(action, { X = 1, Y = 0, Z = 0 }, {}, {})
        local more = hold_ms and not timed_out or (not hold_ms and held < HOLD_FRAMES)
        if more then
            sg.timer.after_frames(1, hold)
        elseif done then
            sg.timer.after_frames(1, done)
        end
    end
    hold()
end

local function actors_of(class_path)
    local found = {}
    ---@diagnostic disable-next-line: undefined-field
    sg.assets
        .find("/Script/Engine.Default__GameplayStatics")
        :GetAllActorsOfClass(sg.player.controller().Pawn, sg.assets.load(class_path), found)
    local actors = {}
    for _, actor in ipairs(found) do
        actors[#actors + 1] = util.unwrap(actor)
    end
    return actors
end

local function hook_rolls()
    sg.hooks.native("NG_ItemBlueprintFunctionLibrary:GetRandomItem", {
        after = function(_, ...)
            local values = {}
            for index, param in ipairs({ ... }) do
                local value = util.safe(function()
                    return param:get()
                end)
                values[index] = util.safe(function()
                    return value:GetFName():ToString()
                end) or tostring(value)
            end
            if #report.rolls < 40 then
                report.rolls[#report.rolls + 1] = table.concat(values, " | ")
            end
        end,
    })
end

local function confirm_until_map_changes(tries)
    if loads > 1 then
        return
    end
    if tries > CONFIRM_TRIES then
        report_portal()
        return finish()
    end
    step("confirm", tries)
    press("confirm", function()
        sg.timer.after_frames(WAIT_FRAMES, function()
            confirm_until_map_changes(tries + 1)
        end)
    end)
end

-- Moves the player STAND_OFF_CM in front of target, facing it.
local function stand_at(target)
    ---@type any
    local controller = sg.player.controller()
    local pawn = controller.Pawn
    local at = target:K2_GetActorLocation()
    local from = pawn:K2_GetActorLocation()
    local dx, dy = at.X - from.X, at.Y - from.Y
    local length = math.max(math.sqrt(dx * dx + dy * dy), 1)
    local spot = { X = at.X - dx / length * STAND_OFF_CM, Y = at.Y - dy / length * STAND_OFF_CM, Z = from.Z }
    local facing = { Pitch = 0, Yaw = math.deg(math.atan(dy, dx)), Roll = 0 }
    pawn:K2_SetActorLocation(spot, false, {}, true)
    pawn:K2_SetActorRotation(facing, true)
    controller:SetControlRotation(facing)
    return string.format("%.0f cm from %s", length, util.name(target:GetClass()))
end

local function start_run()
    local portals = actors_of(START_PORTAL)
    step("start portals", #portals)
    if #portals == 0 then
        return finish()
    end
    attempt("stand at portal", function()
        return stand_at(portals[1])
    end)
    sg.timer.after_frames(10, function()
        press("interact", function()
            report_portal()
            if not portal_calls.PostInteract then
                attempt("call PostInteract", function()
                    local pawn = sg.player.controller().Pawn
                    ---@diagnostic disable-next-line: undefined-field
                    portals[1]:PostInteract(pawn, interaction_component)
                    return util.name(interaction_component and interaction_component:GetClass())
                end)
            end
            sg.timer.after_frames(WAIT_FRAMES, function()
                confirm_until_map_changes(1)
            end)
        end, LONG_HOLD_MS)
    end)
end

local function cheats()
    ---@type any
    local controller = sg.player.controller()
    local manager = controller.CheatManager
    if not util.valid(manager) then
        manager = StaticConstructObject(
            sg.assets.find("/Script/NinjaGarden.NG_CheatManager"),
            controller,
            FName("SGProbeCheats")
        )
    end
    return manager
end

local ENEMY_CLASS = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local DEATH_STATES = { [0] = "Alive", "Death_Downed", "Death_Dying", "Death_Dead" }

local function state_name(param)
    return util.safe(function()
        local value = param:get()
        return DEATH_STATES[value.DeathState] or tostring(value.DeathState)
    end) or "?"
end

local function hook_deaths()
    report.deaths = {}
    local counts = {}
    local function record(text)
        counts[text] = (counts[text] or 0) + 1
        if counts[text] <= 3 then
            local lines = report.deaths
            lines[#lines + 1] = text
            mod.log:info("%s", text)
        end
    end
    for _, name in ipairs({ "NG_Character:OnDeathStateChanged", "NG_PlayerState:OnDeathStateChanged" }) do
        sg.hooks.native(name, {
            before = function(context, old_state, new_state)
                local class = util.safe(function()
                    return util.name(context:get():GetClass())
                end) or "?"
                record(string.format("%s on %s: %s -> %s", name, class, state_name(old_state), state_name(new_state)))
            end,
        })
    end
    sg.hooks.blueprint("BP_Player_Character_C:OnDeathStateChanged", {
        after = function(_, old_state, new_state)
            record(
                string.format(
                    "BP_Player_Character_C:OnDeathStateChanged: %s -> %s",
                    state_name(old_state),
                    state_name(new_state)
                )
            )
        end,
    })
    sg.hooks.blueprint("BP_Enemy_Character_Base_C:K2_OnDeathStarted", {
        after = function(context, _, death_state)
            record(string.format("BP_Enemy_Character_Base_C:K2_OnDeathStarted on %s: %s", util.safe(function()
                return util.name(context:get():GetClass())
            end) or "?", state_name(death_state)))
        end,
    })
    for _, name in ipairs({ "NG_NonPlayable_Character:K2_OnDeathStarted", "NG_AbilityActor:K2_OnDeathStarted" }) do
        sg.hooks.native(name, {
            before = function(context)
                record(name .. " on " .. (util.safe(function()
                    return util.name(context:get():GetClass())
                end) or "?"))
            end,
        })
    end
end

local deaths_started = false
local function kill_everyone()
    deaths_started = true
    attempt("hook deaths", hook_deaths)
    attempt("spawn an enemy", function()
        ---@type any
        local pawn = sg.player.controller().Pawn
        local location = pawn:K2_GetActorLocation()
        local forward = pawn:GetActorForwardVector()
        local enemy = pawn:GetWorld():SpawnActor(sg.assets.load(ENEMY_CLASS), {
            X = location.X + forward.X * 400,
            Y = location.Y + forward.Y * 400,
            Z = location.Z,
        }, { Pitch = 0, Yaw = 0, Roll = 0 })
        return util.valid(enemy)
    end)
    sg.timer.after(2000, function()
        attempt("kill all enemies", function()
            cheats():KillAllEnemies()
        end)
        sg.timer.after(4000, function()
            step("deaths after killing enemies", #report.deaths)
            local function kill_player(times)
                attempt("kill the player", function()
                    ---@type any
                    local controller = sg.player.controller()
                    controller:ServerKillCharacter()
                end)
                sg.timer.after(8000, function()
                    if times > 1 then
                        return kill_player(times - 1)
                    end
                    step("deaths after killing the player", #report.deaths)
                    step("map now", sg.player.map())
                    sg.timer.after(15000, function()
                        step("map at the end", sg.player.map())
                        finish()
                    end)
                end)
            end
            kill_player(2)
        end)
    end)
end

sg.events.on("map_loaded", function()
    loads = loads + 1
    local map = sg.player.map()
    step("map " .. loads, map)
    sg.timer.after_frames(SETTLE_FRAMES, function()
        if loads == 1 then
            attempt("hook rolls", hook_rolls)
            attempt("hook portal", hook_portal)
            start_run()
        elseif not deaths_started then
            kill_everyone()
        end
    end)
end)
