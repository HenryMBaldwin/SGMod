return {
    {
        "for_mod builds paths inside the mod folder",
        function()
            local paths = require("sgmod.core.paths")
            local mod_paths = paths.for_mod("SGBuildOverlay")
            local root = SGMOD_ROOT .. "/SGBuildOverlay"
            assert(mod_paths.root == root)
            assert(mod_paths.log == root .. "/SGBuildOverlay.log")
            assert(mod_paths.config == root .. "/config.lua")
            assert(mod_paths.state == root .. "/state.lua")
        end,
    },
}
