---@diagnostic disable: need-check-nil, param-type-mismatch

local function show_hud(stub)
    return stub.show_hud()
end

return {
    {
        "root is the HUD widget in the viewport, or nil",
        function(stub)
            local ui = require("sgmod").ui
            assert(ui.root() == nil)
            local hidden = stub.hud()
            function hidden:IsInViewport()
                return false
            end
            local root = stub.hud()
            stub.instances.W_PrimaryUILayout_C = { hidden, root }
            assert(ui.root() == root)
        end,
    },

    {
        "a panel waits for the HUD, then attaches a text block at its anchor",
        function(stub)
            local ui = require("sgmod").ui
            local panel = ui.panel({ anchor = "top_right", padding = 10 })
            panel:set_lines({ "one", 2 })
            assert(not panel.attached and #stub.constructed_widgets == 0)

            local root, overlay = show_hud(stub)
            assert(panel.attached and #overlay.children == 1)
            local slot = overlay.children[1]
            assert(slot.horizontal == 3 and slot.vertical == 1 and slot.padding.Left == 10)
            local widget = slot.child
            assert(widget.outer == root and widget.text == "one\n2" and widget.visibility == 3)
            assert(widget.color.SpecifiedColor.R == 1 and widget.color.ColorUseRule == 0)
        end,
    },

    {
        "set_visible and toggle collapse and show the widget, and lines update in place",
        function(stub)
            local ui = require("sgmod").ui
            local panel = ui.panel()
            local _, overlay = show_hud(stub)
            local widget = overlay.children[1].child
            panel:toggle()
            assert(widget.visibility == 1 and not panel.visible)
            panel:set_visible(true)
            assert(widget.visibility == 3)
            panel:set_lines({ "updated" })
            assert(widget.text == "updated" and #overlay.children == 1)
        end,
    },

    {
        "a recreated HUD gets a new widget with the same text",
        function(stub)
            local ui = require("sgmod").ui
            local panel = ui.panel({ anchor = "bottom" })
            panel:set_lines({ "kept" })
            local first_root, first_overlay = show_hud(stub)
            first_root:Destroy()
            local _, second_overlay = show_hud(stub)
            assert(panel.attached and #second_overlay.children == 1)
            local widget = second_overlay.children[1].child
            assert(widget.text == "kept" and second_overlay.children[1].horizontal == 2)
            assert(first_overlay.children[1].child.removed)
        end,
    },

    {
        "remove takes the widget off the HUD and stops reattaching",
        function(stub)
            local ui = require("sgmod").ui
            local panel = ui.panel()
            local first_root, overlay = show_hud(stub)
            local widget = overlay.children[1].child
            panel:remove()
            panel:remove()
            assert(widget.removed and not panel.active and not panel.attached)
            first_root:Destroy()
            local _, second_overlay = show_hud(stub)
            assert(#second_overlay.children == 0)
        end,
    },

    {
        "a panel that cannot attach logs why and stays detached",
        function(stub)
            local ui = require("sgmod").ui
            local panel = ui.panel()
            local root = stub.hud()
            root.WidgetTree = nil
            stub.construct(require("sgmod.game.paths").classes.hud_root, root)
            stub.advance_frames(1)
            assert(not panel.attached)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:match("could not attach to the HUD") ~= nil
            end
            assert(logged)
        end,
    },

    {
        "panel options and methods check their arguments",
        function()
            local ui = require("sgmod").ui
            for _, call in ipairs({
                function()
                    ---@diagnostic disable-next-line: assign-type-mismatch
                    ui.panel({ anchor = "middle" })
                end,
                function()
                    ---@diagnostic disable-next-line: assign-type-mismatch
                    ui.panel({ padding = "wide" })
                end,
                function()
                    ui.panel():set_lines("text")
                end,
                function()
                    ui.panel():set_visible(1)
                end,
            }) do
                local ok, err = pcall(call)
                assert(
                    not ok and (tostring(err):match("must be a") or tostring(err):match("unknown anchor")),
                    tostring(err)
                )
            end
        end,
    },
    {
        "push opens a widget class on the local player's menu layer and close deactivates it",
        function(stub)
            local ui = require("sgmod").ui
            local path = "/Game/Mods/MyMod/W_Picker.W_Picker_C"
            local missing, missing_err = ui.push(path)
            assert(missing == nil and missing_err == "no widget class at " .. path, missing_err)
            local class = stub.object("W_Picker_C", "WidgetBlueprintGeneratedClass")
            stub.loadable[path] = class
            local no_player, player_err = ui.push(path)
            assert(no_player == nil and player_err == "no local player yet", player_err)

            local controller =
                stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { Player = "the player" })
            function controller:IsLocalPlayerController()
                return true
            end
            stub.instances.PlayerController = { controller }
            local screen = stub.object("W_Picker_C_0", "W_Picker_C", { deactivated = 0 })
            function screen:DeactivateWidget()
                self.deactivated = self.deactivated + 1
            end
            local library = stub.object("Default__NG_UIBlueprintLibrary", "NG_UIBlueprintLibrary")
            function library:PushContentToLayer_ForPlayer(player, layer, widget_class)
                assert(player == "the player" and layer.TagName:ToString() == "UI.Layer.GameMenu")
                return widget_class == class and screen or nil
            end
            stub.objects["/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"] = library
            assert(ui.push(path) == screen)
            ui.close(screen)
            ui.close(nil)
            assert(screen.deactivated == 1)
        end,
    },

    {
        "create makes a widget of a class for the local player",
        function(stub)
            local ui = require("sgmod").ui
            local path = "/Game/Mods/MyMod/W_Row.W_Row_C"
            local missing, missing_err = ui.create(path)
            assert(missing == nil and missing_err == "no widget class at " .. path, missing_err)
            local class = stub.object("W_Row_C", "WidgetBlueprintGeneratedClass")
            stub.loadable[path] = class
            local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C")
            function controller:IsLocalPlayerController()
                return true
            end
            stub.instances.PlayerController = { controller }
            local row = stub.object("W_Row_C_0", "W_Row_C")
            local library = stub.object("Default__WidgetBlueprintLibrary", "WidgetBlueprintLibrary")
            function library:Create(world, widget_class, owner)
                assert(world == controller and owner == controller)
                return widget_class == class and row or nil
            end
            stub.objects["/Script/UMG.Default__WidgetBlueprintLibrary"] = library
            assert(ui.create(path) == row)
        end,
    },

    {
        "on_click calls back for the clicked button only, and says when a button's class has no click event",
        function(stub)
            local util = require("sgmod.core.util")
            local core_paths = require("sgmod.core.paths")
            os.execute("mkdir -p '" .. core_paths.ue4ss_directory .. "/UE4SS_Signatures'")
            util.write_file(
                core_paths.ue4ss_directory .. "/UE4SS-settings.ini",
                "[Hooks]\nHookProcessLocalScriptFunction = 1\n"
            )
            util.write_file(
                core_paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua",
                "-- signature"
            )
            local ui = require("sgmod").ui
            local function button(name, class_path)
                local widget = stub.object(name, "W_Button_C")
                local class = stub.object(name .. "_Class", "WidgetBlueprintGeneratedClass")
                function class:GetFullName()
                    return "WidgetBlueprintGeneratedClass " .. class_path
                end
                function widget:GetClass()
                    return class
                end
                return widget
            end
            local class_path = "/Game/Mods/MyMod/W_Button.W_Button_C"
            local event = class_path .. ":BP_OnClicked"
            stub.loaded_functions[event] = true
            stub.objects[event] = stub.object("BP_OnClicked", "Function")
            local first, second = button("First", class_path), button("Second", class_path)
            local clicks = {}
            local handle = assert(ui.on_click(first, function(clicked)
                clicks[#clicks + 1] = clicked
            end))
            assert(ui.on_click(second, function() end))
            stub.call_hook(event, nil, stub.param(first))
            stub.call_hook(event, nil, stub.param(second))
            assert(#clicks == 1 and clicks[1] == first)
            handle:remove()
            stub.call_hook(event, nil, stub.param(first))
            assert(#clicks == 1)

            local hover = class_path .. ":BP_OnHovered"
            stub.loaded_functions[hover] = true
            stub.objects[hover] = stub.object("BP_OnHovered", "Function")
            local hovers = 0
            assert(ui.on(first, "BP_OnHovered", function()
                hovers = hovers + 1
            end))
            stub.call_hook(hover, nil, stub.param(first))
            stub.call_hook(event, nil, stub.param(first))
            assert(hovers == 1 and #clicks == 1)

            local plain = button("Plain", "/Game/UI/EscapeMenu/W_MenuButton_Base.W_MenuButton_Base_C")
            local none, err = ui.on_click(plain, function() end)
            assert(none == nil and tostring(err):find("has no BP_OnClicked event in its graph", 1, true), tostring(err))
        end,
    },
}
