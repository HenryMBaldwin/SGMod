return {
    {
        "require sgmod resolves through the shared search paths",
        function()
            local sgmod = require("sgmod")
            assert(sgmod.VERSION:match("^%d+%.%d+%.%d+$"), sgmod.VERSION)
            assert(type(sgmod.mod) == "function")
            assert(sgmod.timer == require("sgmod.timer"))
            assert(sgmod.log == require("sgmod.log"))
            for _, name in ipairs({ "hooks", "input", "find", "assets" }) do
                assert(sgmod[name] == require("sgmod." .. name), name)
            end
            for _, name in ipairs({ "capabilities", "claims", "selfcheck" }) do
                assert(sgmod[name] == nil, name)
            end
            assert(sgmod.register.clone == nil and sgmod.register.unlock == nil)
            assert(type(sgmod.register.item) == "function" and type(sgmod.unlocks.declare) == "function")
            assert(type(sgmod.on_construct) == "function" and type(sgmod.on_unload) == "function")
        end,
    },
}
