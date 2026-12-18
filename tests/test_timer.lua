local function new_owner(name)
    return { log = require("sgmod.log").new(name) }
end

return {
    {
        "every fires once per period",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T1"))
            local runs = 0
            scheduler:every(100, function()
                runs = runs + 1
            end)
            stub.advance_ms(350)
            assert(runs == 3, runs)
        end,
    },

    {
        "after fires once and becomes inactive",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T2"))
            local runs = 0
            local timer = scheduler:after(100, function()
                runs = runs + 1
            end)
            assert(timer:is_active())
            stub.advance_ms(500)
            assert(runs == 1)
            assert(not timer:is_active())
            assert(scheduler:count() == 0)
        end,
    },

    {
        "cancel stops a timer and is safe to repeat",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T3"))
            local runs = 0
            local timer = scheduler:every(100, function()
                runs = runs + 1
            end)
            stub.advance_ms(100)
            timer:cancel()
            timer:cancel()
            stub.advance_ms(500)
            assert(runs == 1)
            assert(stub.active_actions() == 0)
        end,
    },

    {
        "a timer can cancel itself from its callback",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T4"))
            local runs = 0
            local timer
            timer = scheduler:every(100, function()
                runs = runs + 1
                if runs == 2 then
                    timer:cancel()
                end
            end)
            stub.advance_ms(1000)
            assert(runs == 2)
        end,
    },

    {
        "frame timers fire on frames",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T5"))
            local looped, once = 0, 0
            scheduler:every_frames(2, function()
                looped = looped + 1
            end)
            scheduler:after_frames(3, function()
                once = once + 1
            end)
            stub.advance_frames(6)
            assert(looped == 3 and once == 1)
            stub.advance_ms(1000)
            assert(looped == 3)
        end,
    },

    {
        "frame timers are inactive without EngineTick",
        function(stub)
            EngineTickAvailable = false
            local scheduler = require("sgmod.timer").new(new_owner("T6"))
            local timer = scheduler:every_frames(1, function() end)
            assert(not timer:is_active())
            assert(stub.active_actions() == 0)
            assert(stub.printed[#stub.printed]:match("EngineTick"))
        end,
    },

    {
        "a scheduling error returns an inactive timer",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T7"))
            ---@diagnostic disable-next-line: param-type-mismatch
            local timer = scheduler:every(1.5, function() end)
            assert(not timer:is_active())
            assert(stub.printed[#stub.printed]:match("could not schedule"))
        end,
    },

    {
        "a failing owner is disabled and only its timers stop",
        function(stub)
            local guard = require("sgmod.guard")
            local timers = require("sgmod.timer")
            local failing_owner = new_owner("Failing")
            local healthy_owner = new_owner("Healthy")
            local failing = timers.new(failing_owner)
            local healthy = timers.new(healthy_owner)
            failing:every(10, function()
                error("x")
            end)
            failing:every(10, function() end)
            local healthy_runs = 0
            healthy:every(10, function()
                healthy_runs = healthy_runs + 1
            end)
            stub.advance_ms(10 * (guard.MAX_ERRORS + 2))
            assert(failing_owner.disabled)
            assert(failing:count() == 0)
            assert(healthy_runs == guard.MAX_ERRORS + 2)
            assert(stub.active_actions() == 1)
        end,
    },

    {
        "cancel_all stops every timer",
        function(stub)
            local scheduler = require("sgmod.timer").new(new_owner("T9"))
            scheduler:every(10, function() end)
            scheduler:after(10, function() end)
            scheduler:every_frames(1, function() end)
            assert(scheduler:count() == 3)
            scheduler:cancel_all()
            assert(scheduler:count() == 0)
            assert(stub.active_actions() == 0)
        end,
    },
}
