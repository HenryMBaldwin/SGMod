-- Starts a run and loads a plain lit room from this mod's pak.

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

local ROOM_MAP = "/Game/Mods/SGTestRoom/L_SGTestRoom.L_SGTestRoom"

local function kismet()
    ---@type any
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function describe_level(level)
    return string.format(
        "name %s, index %s, type %s, options %q, override %q",
        level.LevelName:ToString(),
        tostring(level.LevelIndex),
        tostring(level.LevelData.Type),
        level.OptionsString:ToString(),
        level.LevelNameOverride:ToString()
    )
end

local function room_actors()
    local count, sample = 0, nil
    for _, actor in ipairs(FindAllOf("StaticMeshActor") or {}) do
        local path = actor:GetFullName()
        if path:find("L_SGTestRoom", 1, true) then
            count = count + 1
            sample = sample or path
        end
    end
    return string.format("%d, such as %s", count, tostring(sample))
end

local FIRST_STAGES = { "Majin_Camp", "Attaresh_CityPlaza" }

-- Points the first stage of each domain at the room, so the run the probe starts opens in it.
local function redirect_first_stages()
    ---@type any
    local levels = sg.assets.load("/Game/Data/LevelData.LevelData")
    local soft = kismet():Conv_SoftObjPathToSoftObjRef(kismet():MakeSoftObjectPath(ROOM_MAP))
    for _, name in ipairs(FIRST_STAGES) do
        levels:FindRow(name).LevelSoftRef = soft
    end
    return #FIRST_STAGES
end

local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"

local CURSE = "/Game/Mods/SGTestRoom/CA_TestCurse.CA_TestCurse"

local function active_curses()
    ---@type any
    local manager = FindFirstOf("NG_CurseManager")
    local names = {}
    for _, curse in ipairs(util.list(manager:GetActiveCurses())) do
        names[#names + 1] = util.name(curse)
    end
    return #names .. ": " .. table.concat(names, ", ")
end

-- Adds the pak's curse to the game's curse list and asks the game to apply it.
local function test_curse()
    ---@type any
    local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
    ---@type any
    local curse = attempt("load the curse", function()
        local loaded = sg.assets.load(CURSE)
        return loaded
    end)
    attempt("curse asset", function()
        return string.format(
            "%s, name %s, weight %s, card %s",
            curse:GetClass():GetFullName(),
            curse.Name:ToString(),
            tostring(curse.Weight),
            kismet():Conv_SoftClassReferenceToString(curse.Class):ToString()
        )
    end)
    attempt("the curse from content.json is in the game's list", function()
        local count, found = #manager.Curses, false
        for _, listed in ipairs(util.list(manager.Curses)) do
            found = found or util.address(listed) == util.address(curse)
        end
        return string.format("%d curses, ours among them: %s", count, tostring(found))
    end)
    attempt("make it the only curse", function()
        manager.Curses = { curse }
        return #manager.Curses
    end)
end

local function spawn_commoner(done)
    ---@type any
    local enemy = attempt("spawn a commoner", function()
        ---@type any
        local pawn = sg.player.controller().Pawn
        local location = pawn:K2_GetActorLocation()
        return pawn:GetWorld():SpawnActor(sg.assets.load(COMMONER), {
            X = location.X + 1500,
            Y = location.Y + 1500,
            Z = location.Z + 50,
        }, { Pitch = 0, Yaw = 0, Roll = 0 })
    end)
    sg.timer.after(3000, function()
        attempt("commoner health", function()
            local component =
                enemy:GetComponentByClass(sg.assets.find("/Script/NinjaGarden.NG_SharedAttributeComponent"))
            return string.format("max %s, now %s", tostring(component:GetMaxHealth()), tostring(component:GetHealth()))
        end)
        done()
    end)
end

local room_started = false
local function report_room()
    room_started = true
    ---@type any
    local game_state = sg.find.first("BP_Run_GameState_C")
    sg.timer.after(15000, function()
        attempt("current level", function()
            return describe_level(game_state.CurrentLevelStruct)
        end)
        attempt("room actors", room_actors)
        attempt("player location", function()
            ---@type any
            local pawn = sg.player.controller().Pawn
            local location = pawn:K2_GetActorLocation()
            return string.format("%.0f, %.0f, %.0f", location.X, location.Y, location.Z)
        end)
        spawn_commoner(function()
            attempt("active curses", active_curses)
            attempt("screenshot", function()
                local controller = sg.player.controller()
                kismet():ExecuteConsoleCommand(controller, "HighResShot 1280x720", controller)
            end)
            sg.timer.after(3000, finish)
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
            attempt("redirect the first stages", redirect_first_stages)
            attempt("test curse", test_curse)
            attempt("commoner stats from content.json", function()
                local stats = assert(sg.enemies.stats("BP_Commoner", { "MaxHealth", "MovementSpeed" }))
                return string.format("max health %s, movement speed %s", stats.MaxHealth, stats.MovementSpeed)
            end)
            attempt("hook portal", hook_portal)
            start_run()
        elseif not room_started then
            report_room()
        end
    end)
end)
