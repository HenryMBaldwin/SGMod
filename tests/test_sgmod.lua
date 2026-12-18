return {
    {
        "require sgmod resolves through the shared search paths",
        function()
            local sgmod = require("sgmod")
            assert(sgmod.VERSION == 1)
            assert(type(sgmod.run) == "function")
        end,
    },

    {
        "run is not implemented yet",
        function()
            local sgmod = require("sgmod")
            local ok, err = pcall(sgmod.run, {})
            assert(not ok and tostring(err):match("not implemented"))
        end,
    },
}
