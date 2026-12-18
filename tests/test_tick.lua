return {
    {
        "start registers one loop and only once",
        function(stub)
            local tick = require("sgmod.tick")
            assert(tick.start() and tick.start())
            assert(#stub.loops == 1 and stub.loops[1].delay_ms == tick.BASE_MS)
        end,
    },

    {
        "start fails without EngineTick",
        function(stub)
            EngineTickAvailable = false
            local tick = require("sgmod.tick")
            assert(not tick.start())
            assert(#stub.loops == 0)
        end,
    },

    {
        "every respects period and rounds up to base",
        function(stub)
            local tick = require("sgmod.tick")
            tick.start()
            local slow_runs, fast_runs = 0, 0
            tick.every(150, function()
                slow_runs = slow_runs + 1
            end)
            tick.every(10, function()
                fast_runs = fast_runs + 1
            end)
            stub.run_loops(6)
            assert(slow_runs == 2, slow_runs)
            assert(fast_runs == 6, fast_runs)
        end,
    },

    {
        "after runs once and cancel stops",
        function(stub)
            local tick = require("sgmod.tick")
            tick.start()
            local delayed_runs, repeating_runs = 0, 0
            tick.after(100, function()
                delayed_runs = delayed_runs + 1
            end)
            local repeating = tick.every(50, function()
                repeating_runs = repeating_runs + 1
            end)
            stub.run_loops(1)
            assert(delayed_runs == 0 and repeating_runs == 1)
            stub.run_loops(1)
            assert(delayed_runs == 1)
            tick.cancel(repeating)
            stub.run_loops(3)
            assert(delayed_runs == 1 and repeating_runs == 2 and tick.count() == 0)
        end,
    },

    {
        "subscriptions added during a step run next step",
        function(stub)
            local tick = require("sgmod.tick")
            tick.start()
            local inner_runs = 0
            tick.after(0, function()
                tick.every(50, function()
                    inner_runs = inner_runs + 1
                end)
            end)
            stub.run_loops(1)
            assert(inner_runs == 0)
            stub.run_loops(1)
            assert(inner_runs == 1)
        end,
    },

    {
        "failing owner is disabled and its subscriptions dropped",
        function(stub)
            local tick = require("sgmod.tick")
            local guard = require("sgmod.guard")
            tick.start()
            local failing_owner = { log = require("sgmod.log").new("TK") }
            local healthy_owner = { log = failing_owner.log }
            local healthy_runs = 0
            tick.every(50, function()
                error("x")
            end, failing_owner)
            tick.every(50, function()
                healthy_runs = healthy_runs + 1
            end, healthy_owner)
            stub.run_loops(guard.MAX_ERRORS + 2)
            assert(failing_owner.disabled)
            assert(healthy_runs == guard.MAX_ERRORS + 2)
            assert(tick.count() == 1)
        end,
    },
}
