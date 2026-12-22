-- Opens a screen from this mod's pak in the hub, records what it holds and clicks one of its buttons with the confirm input.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

local SCREEN = "/Game/Mods/SGProbeScreen/W_Picker.W_Picker_C"
local CONFIRM = "/Game/Input/Actions/UI/IA_UI_Confirm.IA_UI_Confirm"
local HOLD_FRAMES = 10

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        ---@diagnostic disable-next-line: undefined-field
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

-- Holds the confirm input for a few frames, as a key press does.
local function press_confirm(done)
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem") --[[@as any]]
    local action = sg.assets.load(CONFIRM)
    local held = 0
    local function hold()
        held = held + 1
        input:InjectInputVectorForAction(action, { X = 1, Y = 0, Z = 0 }, {}, {})
        if held < HOLD_FRAMES then
            sg.timer.after_frames(1, hold)
        else
            sg.timer.after_frames(1, done)
        end
    end
    hold()
end

local function probe()
    ---@type any
    local screen = attempt("open the screen", function()
        return assert(sg.ui.push(SCREEN))
    end)
    if not screen then
        return finish()
    end
    sg.timer.after(2500, function()
        attempt("the screen", function()
            return string.format(
                "%s, activated %s, title %s",
                tostring(util.name(screen:GetClass())),
                tostring(screen:IsActivated()),
                screen.Title:GetText():ToString()
            )
        end)
        local clicked = {}
        for index = 1, 3 do
            attempt("button " .. index, function()
                local button = screen["Option" .. index]
                assert(sg.ui.on_click(button, function()
                    clicked[#clicked + 1] = index
                end))
                return string.format(
                    "%s, text %s",
                    tostring(util.name(button:GetClass())),
                    button.ButtonRichText:GetText():ToString()
                )
            end)
        end
        attempt("screenshot", function()
            local controller = sg.player.controller()
            ---@diagnostic disable-next-line: undefined-field
            sg.assets
                .find("/Script/Engine.Default__KismetSystemLibrary")
                :ExecuteConsoleCommand(controller, "Shot showui", controller)
        end)
        sg.timer.after(1500, function()
            attempt("focus the second button", function()
                screen.Option2:SetFocus()
            end)
            sg.timer.after(500, function()
                press_confirm(function()
                    sg.timer.after(1000, function()
                        step("buttons clicked", #clicked > 0 and table.concat(clicked, ", ") or "none")
                        attempt("the third button's click event, called directly", function()
                            screen.Option3:BP_OnClicked()
                        end)
                        step("buttons clicked after that", #clicked > 0 and table.concat(clicked, ", ") or "none")
                        attempt("close the screen", function()
                            sg.ui.close(screen)
                        end)
                        sg.timer.after(1500, function()
                            step("the screen after closing", tostring(util.valid(screen) and screen:IsActivated()))
                            finish()
                        end)
                    end)
                end)
            end)
        end)
    end)
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after(4000, function()
        local ok, err = pcall(probe)
        if not ok then
            step("probe", "error: " .. tostring(err))
            finish()
        end
    end)
end)
