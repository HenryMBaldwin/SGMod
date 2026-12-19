return {
    {
        "require sgmod resolves through the shared search paths",
        function()
            local sgmod = require("sgmod")
            assert(sgmod.VERSION:match("^%d+%.%d+%.%d+$"), sgmod.VERSION)
            assert(type(sgmod.mod) == "function")
            assert(sgmod.timer == require("sgmod.timer"))
            assert(sgmod.log == require("sgmod.log"))
            for _, name in ipairs({ "hooks", "input", "find", "assets", "capabilities", "claims", "selfcheck" }) do
                assert(sgmod[name] == require("sgmod." .. name), name)
            end
            assert(type(sgmod.on_construct) == "function" and type(sgmod.on_unload) == "function")
        end,
    },
}
