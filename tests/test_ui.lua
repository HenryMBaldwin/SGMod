---@diagnostic disable: need-check-nil, param-type-mismatch

local function show_hud(stub)
    local root, overlay = stub.hud()
    stub.instances.W_PrimaryUILayout_C = { root }
    stub.advance_ms(500)
    return root, overlay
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
            stub.instances.W_PrimaryUILayout_C = { root }
            stub.advance_ms(500)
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
}
