return {
    {
        "require sgmod resolves through the shared search paths",
        function()
            local sgmod = require("sgmod")
            assert(sgmod.VERSION == 1)
            assert(type(sgmod.mod) == "function")
            assert(sgmod.timer == require("sgmod.timer"))
            assert(sgmod.log == require("sgmod.log"))
        end,
    },
}
