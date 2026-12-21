-- Gives a seed chest two picks with an offer rule, opens it in a run and takes two seeds without leaving the screen.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        quit_when_complete = true,
        picks = 2,
        -- How many times confirm is pressed after the first.
        confirms = 2,
        -- The confirm after which the chest rerolls. 0 for no reroll.
        reroll_after = 1,
        -- Whether an upgrade chest is spawned and opened after the first chest.
        upgrade_chest = true,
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
local UPGRADE_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_UpgradeSeed.BP_SeedChoice_UpgradeSeed_C"
local SEED_CHOICE = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C"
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

local INTERACTABLE_BASE = "/Game/Blueprints/Chests/BP_Interactable_Base.BP_Interactable_Base_C"

local function interactable_classes()
    local counts, names = {}, {}
    for _, actor in ipairs(actors_of(INTERACTABLE_BASE)) do
        local name = util.name(actor:GetClass()) or "unknown"
        if not counts[name] then
            names[#names + 1] = name
        end
        counts[name] = (counts[name] or 0) + 1
    end
    table.sort(names)
    for i, name in ipairs(names) do
        names[i] = name .. " x" .. counts[name]
    end
    return table.concat(names, ", ")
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

local function offers(chest)
    local names = {}
    for _, field in ipairs({ "ReplicatedItemAssets", "ItemAssets" }) do
        local list = util.safe(function()
            return util.list(chest[field])
        end) or {}
        for _, asset in ipairs(list) do
            local tag = util.safe(function()
                return util.unwrap(asset).ItemTag.TagName:ToString()
            end)
            if tag then
                names[#names + 1] = tag
            end
        end
        if #names > 0 then
            return names
        end
    end
    return names
end

local function open(chest, done)
    attempt("stand at chest", function()
        return stand_at(chest)
    end)
    sg.timer.after_frames(10, function()
        attempt("open chest", function()
            local pawn = sg.player.controller().Pawn
            chest:PostInteract(pawn, interaction_component)
        end)
        sg.timer.after(1500, function()
            local offered = offers(chest)
            step("offers", #offered > 0 and table.concat(offered, ", ") or "none")
            done(offered)
        end)
    end)
end

local rule_runs = {}
sg.offers.rule("seed_chest", function(offer)
    local ids = {}
    for index, item in ipairs(offer.items) do
        ids[index] = item.id
    end
    rule_runs[#rule_runs + 1] = string.format("%d of %s, %d picks", offer.count, table.concat(ids, ", "), offer.picks)
    offer.picks = offer.picks + mod.config.picks - 1
end)

local function choice_widgets()
    local shown = 0
    for _, widget in ipairs(FindAllOf("W_SeedChoice_Item_C") or {}) do
        ---@type any
        local choice = widget
        if util.safe(function()
            return choice:IsVisible()
        end) then
            shown = shown + 1
        end
    end
    return shown
end

local function hook_selection()
    report.selection = {}
    local function record(text)
        local lines = report.selection
        lines[#lines + 1] = text
        mod.log:info("%s", text)
    end
    sg.events.on("item_equipped", function(event)
        record("item_equipped " .. tostring(event.item and event.item.tag) .. " level " .. tostring(event.level))
    end)
end

local function chest_state(chest)
    local tags = {}
    for index, name in ipairs(util.list(chest.Tags)) do
        tags[index] = name:ToString()
    end
    return string.format(
        "tags [%s], %d items, %d shown, used up %s, count %d, cards on screen %d",
        table.concat(tags, ", "),
        #util.list(chest.ItemAssets),
        chest.Items:GetArrayNum(),
        tostring(chest.HasSelectedSeed),
        chest.NumberOfItems,
        choice_widgets()
    )
end

-- The screen the game's menu layer shows.
local function menu_screen()
    for _, object in ipairs(FindAllOf("CommonActivatableWidgetContainerBase") or {}) do
        ---@type any
        local stack = object
        local shown = util.safe(function()
            return stack:GetFName():ToString() == "GameMenu_Stack" and stack:GetActiveWidget()
        end)
        if util.valid(shown) then
            return util.name(shown:GetClass())
        end
    end
    return "none"
end

-- Presses confirm once for each pick the chest could give and once more, with a screenshot after each.
local function pick(chest, number, done)
    press("confirm", function()
        sg.timer.after(2000, function()
            step("after confirm " .. number, chest_state(chest))
            step("menu screen", menu_screen())
            step("seeds equipped", #report.selection)
            attempt("screenshot", function()
                local controller = sg.player.controller()
                ---@diagnostic disable-next-line: undefined-field
                system_library():ExecuteConsoleCommand(controller, "Shot showui", controller)
            end)
            local wait = 1000
            if number == mod.config.reroll_after then
                wait = 3000
                attempt("reroll", function()
                    chest:MulticastRerollItems(sg.player.controller().Pawn.PlayerState)
                end)
                sg.timer.after(2000, function()
                    step("after the reroll", chest_state(chest))
                    step("offers after the reroll", table.concat(offers(chest), ", "))
                    step("rule runs", #rule_runs .. ": " .. table.concat(rule_runs, " | "))
                end)
            end
            sg.timer.after(wait, function()
                if number > mod.config.confirms then
                    return done()
                end
                pick(chest, number + 1, done)
            end)
        end)
    end)
end

local function take_from(chest, name, done)
    open(chest, function(offered)
        if #offered == 0 then
            return done()
        end
        step("rule runs", #rule_runs .. ": " .. table.concat(rule_runs, " | "))
        attempt(name .. " when opened", function()
            return chest_state(chest)
        end)
        pick(chest, 1, done)
    end)
end

local function open_upgrade_chest()
    ---@type any
    local chest = attempt("spawn an upgrade chest", function()
        local pawn = sg.player.controller().Pawn
        local at = pawn:K2_GetActorLocation()
        return pawn:GetWorld():SpawnActor(
            sg.assets.load(UPGRADE_CHEST),
            { X = at.X + 300, Y = at.Y, Z = at.Z },
            { Pitch = 0, Yaw = 0, Roll = 0 }
        )
    end)
    if not util.valid(chest) then
        return finish()
    end
    sg.timer.after(3000, function()
        attempt("upgrade chest", function()
            return string.format("upgrades only %s, count %d", tostring(chest.UpgradesOnly), chest.NumberOfItems)
        end)
        take_from(chest, "upgrade chest", finish)
    end)
end

local function take_seeds(chests)
    attempt("hook selection", hook_selection)
    take_from(chests[1], "chest", mod.config.upgrade_chest and open_upgrade_chest or finish)
end

local function open_chest()
    attempt("interactables at start", interactable_classes)
    attempt("kill all enemies", function()
        cheats():KillAllEnemies()
    end)
    sg.timer.after(4000, function()
        attempt("interactables after clearing", interactable_classes)
        local chests = actors_of(SEED_CHOICE)
        step("seed chests", #chests)
        for index, chest in ipairs(chests) do
            local offered = offers(chest)
            step("chest " .. index .. " offers before opening", #offered > 0 and table.concat(offered, ", ") or "none")
        end
        if #chests < 1 then
            return finish()
        end
        take_seeds(chests)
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
        else
            open_chest()
        end
    end)
end)
