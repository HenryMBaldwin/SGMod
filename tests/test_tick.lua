return {
    { "start registers one loop and only once", function(stub)
        local tick = require("sgmod.tick")
        assert(tick.start() and tick.start())
        assert(#stub.loops == 1 and stub.loops[1].ms == tick.BASE_MS)
    end },

    { "start fails without EngineTick", function(stub)
        EngineTickAvailable = false
        local tick = require("sgmod.tick")
        assert(not tick.start())
        assert(#stub.loops == 0)
    end },

    { "every respects period and rounds up to base", function(stub)
        local tick = require("sgmod.tick")
        tick.start()
        local a, b = 0, 0
        tick.every(150, function() a = a + 1 end)
        tick.every(10, function() b = b + 1 end)
        stub.run_loops(6)
        assert(a == 2, a)
        assert(b == 6, b)
    end },

    { "after runs once and cancel stops", function(stub)
        local tick = require("sgmod.tick")
        tick.start()
        local a, c = 0, 0
        tick.after(100, function() a = a + 1 end)
        local h = tick.every(50, function() c = c + 1 end)
        stub.run_loops(1)
        assert(a == 0 and c == 1)
        stub.run_loops(1)
        assert(a == 1)
        tick.cancel(h)
        stub.run_loops(3)
        assert(a == 1 and c == 2 and tick.count() == 0)
    end },

    { "subscriptions added during a step run next step", function(stub)
        local tick = require("sgmod.tick")
        tick.start()
        local inner = 0
        tick.after(0, function() tick.every(50, function() inner = inner + 1 end) end)
        stub.run_loops(1)
        assert(inner == 0)
        stub.run_loops(1)
        assert(inner == 1)
    end },

    { "failing owner is disabled and its subs dropped", function(stub)
        local tick = require("sgmod.tick")
        local guard = require("sgmod.guard")
        tick.start()
        local owner = { log = require("sgmod.log").new("TK") }
        local other = 0
        tick.every(50, function() error("x") end, owner)
        tick.every(50, function() other = other + 1 end, { log = owner.log })
        stub.run_loops(guard.MAX_ERRORS + 2)
        assert(owner.disabled)
        assert(other == guard.MAX_ERRORS + 2)
        assert(tick.count() == 1)
    end },
}
