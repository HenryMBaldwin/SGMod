---@diagnostic disable: need-check-nil, param-type-mismatch

local repo = arg and arg[0] and arg[0]:match("^(.*)/tests/run%.lua$") or "."

return {
    {
        "Build Overlay toggles its panel and persists its visibility",
        function(stub)
            os.execute("mkdir -p '" .. SGMOD_ROOT .. "/SGBuildOverlay/scripts'")
            os.execute(
                "cp '"
                    .. repo
                    .. "/examples/SGBuildOverlay/scripts/main.lua' '"
                    .. SGMOD_ROOT
                    .. "/SGBuildOverlay/scripts/'"
            )
            dofile(SGMOD_ROOT .. "/SGBuildOverlay/scripts/main.lua")
            local _, overlay = stub.show_hud()
            local panel = overlay.children[1].child
            assert(panel.text == "Build\nNo equipped items" and panel.visibility == 3)
            stub.press(Key.F7)
            assert(panel.visibility == 1)
            local state = assert(loadfile(SGMOD_ROOT .. "/SGBuildOverlay/state.lua", "t", {}))()
            assert(state.visible == false)
        end,
    },
}
