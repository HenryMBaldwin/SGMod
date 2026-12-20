-- Checks whether a texture from a mod's pak can be a registered item's icon, on the unlock screen, after garbage
-- collection. Needs Progression.Item.SGProbe_Icon in a tag file, the pak with T_TestIcon, and a windowed game.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local ICON = "/Game/Mods/SGProbeItemIcon/T_TestIcon.T_TestIcon"
local UNLOCK = "Progression.Item.SGProbe_Icon"
local UNLOCK_VIEW = "/Game/UI/Unlocks/W_UnlockView.W_UnlockView_C"
local SETTLE_FRAMES = 180
local report = { steps = {}, status = "partial" }
---@type any
local copy
---@type any
local texture

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = tostring(value) }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or result) or ("error: " .. tostring(result)))
    return ok and result or nil
end

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function console(command)
    local controller = sg.player.controller()
    ---@diagnostic disable-next-line: undefined-field
    system_library():ExecuteConsoleCommand(controller, command, controller)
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
                system_library():QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

local function soft_path(soft)
    return util.safe(function()
        return soft:GetObjectID():GetAssetPathName():ToString()
    end) or "?"
end

local function confirm()
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
    local action = sg.assets.load("/Game/Input/Actions/UI/IA_UI_Confirm.IA_UI_Confirm")
    local held = 0
    local function hold()
        held = held + 1
        ---@diagnostic disable-next-line: undefined-field
        input:InjectInputVectorForAction(action, { X = 1, Y = 0, Z = 0 }, {}, {})
        if held < 10 then
            sg.timer.after_frames(1, hold)
        end
    end
    hold()
end

local function open_unlock_view()
    ---@diagnostic disable-next-line: undefined-field
    local view = sg.assets.find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"):PushContentToLayer_ForPlayer(
        sg.player.controller().Player,
        tags.struct("UI.Layer.GameMenu"),
        sg.assets.load(UNLOCK_VIEW)
    )
    view:OnNativeInitWithTags({ GameplayTags = { tags.struct("Progression.Item.Wildfire"), tags.struct(UNLOCK) } })
end

local function screenshot_then(name, next_step)
    attempt("open the unlock screen for " .. name, open_unlock_view)
    sg.timer.after(2500, function()
        attempt("screenshot " .. name, function()
            console("shot showui")
        end)
        sg.timer.after(1500, function()
            confirm()
            sg.timer.after(1500, function()
                confirm()
                sg.timer.after(1500, next_step)
            end)
        end)
    end)
end

sg.events.on("catalog_ready", function()
    step(
        "Wildfire's icon from content.json",
        soft_path(assert(sg.content.items.get("seed", "Wildfire")).object.SoftItemIcon)
    )
    attempt("register the hidden seed", function()
        local source = assert(sg.content.items.get("seed", "Wildfire"))
        local made, err = sg.register.clone(source, { id = "SGProbeIconSeed", name = "Icon Seed", icon = ICON })
        assert(made, err)
        copy = made
        copy.object.bCanDrop = false
        copy.object.UnlockedTag = tags.struct(UNLOCK)
        assert(sg.register.item(copy))
        return soft_path(copy.object.SoftItemIcon)
    end)
end)

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        texture = attempt("load the pak's texture", function()
            local loaded = sg.assets.load(ICON)
            assert(util.valid(loaded), "no texture at " .. ICON)
            return loaded
        end)
        if texture then
            step("texture", util.name(texture) .. " " .. texture:GetFullName())
            attempt("texture size", function()
                return texture:Blueprint_GetSizeX() .. "x" .. texture:Blueprint_GetSizeY()
            end)
            step("the clone's icon", soft_path(copy.object.SoftItemIcon))
            attempt("icon resolves", function()
                ---@diagnostic disable-next-line: undefined-field
                local object = system_library():Conv_SoftObjectReferenceToObject(copy.object.SoftItemIcon)
                return util.valid(object) and util.name(object) or "nothing"
            end)
        end
        sg.unlocks.grant(UNLOCK, sg.player.state())
        sg.timer.after(3000, function()
            confirm()
            sg.timer.after(1500, function()
                confirm()
                sg.timer.after(1500, function()
                    screenshot_then("before garbage collection", function()
                        attempt("collect garbage", function()
                            console("obj gc")
                        end)
                        sg.timer.after(3000, function()
                            step("texture valid after gc", util.valid(texture))
                            attempt("icon resolves after gc", function()
                                ---@diagnostic disable-next-line: undefined-field
                                local object =
                                    system_library():Conv_SoftObjectReferenceToObject(copy.object.SoftItemIcon)
                                return util.valid(object) and util.name(object) or "nothing"
                            end)
                            screenshot_then("after garbage collection", finish)
                        end)
                    end)
                end)
            end)
        end)
    end)
end)
