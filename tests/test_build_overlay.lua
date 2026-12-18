---@diagnostic disable: need-check-nil, param-type-mismatch

local repo = arg and arg[0] and arg[0]:match("^(.*)/tests/run%.lua$") or "."

return {
    {
        "Build Overlay toggles its panel and persists its visibility",
        function(stub)
            os.execute("mkdir -p '" .. SGMOD_ROOT .. "/SGBuildOverlay'")
            dofile(repo .. "/mods/SGBuildOverlay/scripts/main.lua")
            local root, overlay = stub.hud()
            stub.instances.W_PrimaryUILayout_C = { root }
            stub.advance_ms(500)
            local panel = overlay.children[1].child
            assert(panel.text == "Build\nNo equipped items" and panel.visibility == 3)
            stub.press(Key.F7)
            assert(panel.visibility == 1)
            local state = assert(loadfile(SGMOD_ROOT .. "/SGBuildOverlay/state.lua", "t", {}))()
            assert(state.visible == false)
        end,
    },
}
