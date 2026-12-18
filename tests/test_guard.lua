return {
    {
        "call returns result and isolates errors",
        function()
            local guard = require("sgmod.guard")
            local owner = { log = require("sgmod.log").new("G") }
            assert(guard.call(owner, "ok", function(value)
                return value + 1
            end, 1) == 2)
            assert(guard.call(owner, "bad", function()
                error("x")
            end) == nil)
            assert(owner.errors == 1 and not owner.disabled)
        end,
    },

    {
        "repeated errors disable the owner and release it",
        function()
            local guard = require("sgmod.guard")
            local released_owner
            guard.on_release(function(owner)
                released_owner = owner
            end)
            local owner = { log = require("sgmod.log").new("G2") }
            for _ = 1, guard.MAX_ERRORS do
                guard.call(owner, "bad", function()
                    error("x")
                end)
            end
            assert(owner.disabled and released_owner == owner)
            local ran = false
            guard.call(owner, "after", function()
                ran = true
            end)
            assert(not ran)
        end,
    },

    {
        "nil owner logs to core",
        function()
            local guard = require("sgmod.guard")
            assert(guard.call(nil, "bad", function()
                error("x")
            end) == nil)
        end,
    },
}
