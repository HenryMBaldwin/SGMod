-- Checks where the game lists hidden items whose unlock a player holds, by logging the item lists the game asks for.
-- Needs the Progression.Item, .Utility and .Mushroom SGProbe_Hidden tags in a tag file.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 180
local INTERACTABLE_BASE = "/Game/Blueprints/Chests/BP_Interactable_Base.BP_Interactable_Base_C"
local HIDDEN = {
    { kind = "seed", source = "Wildfire", id = "SGProbeHiddenSeed", unlock = "Progression.Item.SGProbe_Hidden" },
    { kind = "relic", source = "Taunt", id = "SGProbeHiddenRelic", unlock = "Progression.Utility.SGProbe_Hidden" },
    {
        kind = "calling",
        source = "SturdyDwarfleaf",
        id = "SGProbeHiddenCalling",
        unlock = "Progression.Mushroom.SGProbe_Hidden",
    },
}
local FAMILY_TAGS = { "Item.Seed", "Item.Utility", "Item.Mushroom" }
local report = { steps = {}, status = "partial", game_lists = {} }
local hidden_names = {}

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

local function console(command)
    local controller = sg.player.controller()
    ---@diagnostic disable-next-line: undefined-field
    sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):ExecuteConsoleCommand(controller, command, controller)
end

local function finish()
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

-- The hidden items among a list of item assets, by name.
local function hidden_in(items)
    local found = {}
    for _, item in ipairs(util.list(items)) do
        local name = util.name(util.unwrap(item))
        if name and hidden_names[name] then
            found[#found + 1] = hidden_names[name]
        end
    end
    return #found > 0 and table.concat(found, " ") or "none"
end

local function tag_names(container)
    local names = {}
    for _, tag in ipairs(util.list(container.GameplayTags)) do
        names[#names + 1] = util.unwrap(tag).TagName:ToString()
    end
    return table.concat(names, "+")
end

local function register_hidden_items()
    local done = {}
    for _, hidden in ipairs(HIDDEN) do
        local source = sg.content.items.get(hidden.kind, hidden.source)
        assert(source, hidden.source)
        local copy, err = sg.register.clone(source, { id = hidden.id, name = hidden.id })
        assert(copy, err)
        copy.object.bCanDrop = false
        copy.object.UnlockedTag = tags.struct(hidden.unlock)
        assert(sg.register.item(copy))
        hidden_names[util.name(copy.object)] = hidden.kind
        done[#done + 1] = util.name(copy.object)
    end
    return table.concat(done, ", ")
end

local function log_game_lists()
    sg.hooks.native("NG_ItemBlueprintFunctionLibrary:GetItems", {
        after = function(_, result, _, require_tags, ignore_tags, can_drop_only, ignore_requirements)
            local lists = report.game_lists
            if #lists < 200 then
                lists[#lists + 1] = string.format(
                    "GetItems(require=%s, ignore=%s, can_drop_only=%s, ignore_requirements=%s) hidden: %s",
                    util.safe(function()
                        return tag_names(require_tags:get())
                    end) or "?",
                    util.safe(function()
                        return tag_names(ignore_tags:get())
                    end) or "?",
                    tostring(util.safe(function()
                        return can_drop_only:get()
                    end)),
                    tostring(util.safe(function()
                        return ignore_requirements:get()
                    end)),
                    util.safe(function()
                        return hidden_in(result:get())
                    end) or "?"
                )
            end
        end,
    })
    sg.hooks.native("NG_BlueprintLibrary:GetItemsWithTag", {
        after = function(_, _, out_list, item_tag, _, can_drop_only)
            local lists = report.game_lists
            if #lists < 200 then
                lists[#lists + 1] = string.format(
                    "GetItemsWithTag(%s, can_drop_only=%s) hidden: %s",
                    util.safe(function()
                        return item_tag:get().TagName:ToString()
                    end) or "?",
                    tostring(util.safe(function()
                        return can_drop_only:get()
                    end)),
                    util.safe(function()
                        return hidden_in(out_list:get())
                    end) or "?"
                )
            end
        end,
    })
end

local function grant_unlocks()
    for _, hidden in ipairs(HIDDEN) do
        sg.unlocks.grant(hidden.unlock, sg.player.state())
    end
    local held = {}
    for _, hidden in ipairs(HIDDEN) do
        held[#held + 1] = hidden.unlock .. "=" .. tostring(sg.unlocks.has(hidden.unlock))
    end
    return table.concat(held, ", ")
end

local function ask_for_lists()
    ---@type any
    local library = sg.assets.find(sg.game.paths.objects.item_library)
    local pawn = sg.player.controller().Pawn
    local lines = {}
    for _, family in ipairs(FAMILY_TAGS) do
        for _, can_drop_only in ipairs({ true, false }) do
            for _, ignore_requirements in ipairs({ false, true }) do
                local items = library:GetItems(
                    pawn,
                    { GameplayTags = { tags.struct(family) } },
                    { GameplayTags = {} },
                    can_drop_only,
                    ignore_requirements
                )
                lines[#lines + 1] = string.format(
                    "%s can_drop_only=%s ignore_requirements=%s: %d items, hidden %s",
                    family,
                    tostring(can_drop_only),
                    tostring(ignore_requirements),
                    #util.list(items),
                    hidden_in(items)
                )
            end
        end
    end
    report.asked = lines
    return #lines .. " lists"
end

local function interactables()
    local found = {}
    ---@diagnostic disable-next-line: undefined-field
    sg.assets
        .find("/Script/Engine.Default__GameplayStatics")
        :GetAllActorsOfClass(sg.player.controller().Pawn, sg.assets.load(INTERACTABLE_BASE), found)
    local names = {}
    for _, actor in ipairs(found) do
        local unwrapped = util.unwrap(actor)
        names[#names + 1] = util.name(unwrapped:GetClass()) .. "@" .. util.name(unwrapped)
    end
    report.interactables = names
    return table.concat(names, ", ")
end

local function press(action_path, vector)
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
    local action = sg.assets.load(action_path)
    local held = 0
    local function hold()
        held = held + 1
        ---@diagnostic disable-next-line: undefined-field
        input:InjectInputVectorForAction(action, vector or { X = 1, Y = 0, Z = 0 }, {}, {})
        if held < 10 then
            sg.timer.after_frames(1, hold)
        end
    end
    hold()
end

local function confirm()
    press("/Game/Input/Actions/UI/IA_UI_Confirm.IA_UI_Confirm")
end

local function cancel()
    press("/Game/Input/Actions/UI/IA_UI_Cancel.IA_UI_Cancel")
end

sg.events.on("catalog_ready", function()
    attempt("register hidden items", register_hidden_items)
end)

local started = false
sg.events.on("map_loaded", function(event)
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        step("map", event.map)
        attempt("hook item lists", log_game_lists)
        attempt("grant unlocks", grant_unlocks)
        attempt("ask for lists", ask_for_lists)
        attempt("interactables", interactables)
        -- Each choice is a list of UI presses after talking to the blacksmith.
        local choices = { { name = "callings", presses = { "open callings" } } }
        local function next_screen(index)
            local choice = choices[index]
            if not choice then
                sg.timer.after(1000, finish)
                return
            end
            local before = #report.game_lists

            local function run_presses(at)
                local name = choice.presses[at]
                if not name then
                    sg.timer.after(3000, function()
                        step(choice.name .. " lists asked", #report.game_lists - before)
                        attempt("screenshot " .. choice.name, function()
                            console("shot showui")
                        end)
                        sg.timer.after(1500, function()
                            attempt("close", cancel)
                            sg.timer.after(1500, function()
                                cancel()
                                sg.timer.after(1500, function()
                                    next_screen(index + 1)
                                end)
                            end)
                        end)
                    end)
                    return
                end
                if name == "open callings" then
                    attempt("open the callings screen", function()
                        ---@diagnostic disable-next-line: undefined-field
                        local view = sg.assets
                            .find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary")
                            :PushContentToLayer_ForPlayer(
                                sg.player.controller().Player,
                                tags.struct("UI.Layer.GameMenu"),
                                sg.assets.load("/Game/UI/Callings/W_CallingsView.W_CallingsView_C")
                            )
                        return util.name(view)
                    end)
                elseif name == "navigate down" or name == "navigate up" then
                    press(
                        "/Game/Input/Actions/UI/IA_UI_DirectionalNavigate.IA_UI_DirectionalNavigate",
                        { X = 0, Y = name == "navigate down" and -1 or 1, Z = 0 }
                    )
                else
                    confirm()
                end
                sg.timer.after(1000, function()
                    run_presses(at + 1)
                end)
            end
            sg.timer.after(2500, function()
                run_presses(1)
            end)
        end
        sg.timer.after(3000, function()
            attempt("screenshot the unlock screen", function()
                console("shot showui")
            end)
            attempt("close the unlock screen", confirm)
            sg.timer.after(1500, function()
                attempt("close it again", confirm)
                sg.timer.after(1500, function()
                    attempt("screenshot after closing", function()
                        console("shot showui")
                    end)
                    sg.timer.after(1500, function()
                        next_screen(1)
                    end)
                end)
            end)
        end)
    end)
end)
