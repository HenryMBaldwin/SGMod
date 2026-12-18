return {
    {
        "every fires once per period",
        function(stub)
            local timer = require("sgmod.timer")
            local runs = 0
            timer.every(100, function()
                runs = runs + 1
            end)
            stub.advance_ms(350)
            assert(runs == 3, runs)
        end,
    },

    {
        "after fires once and becomes inactive",
        function(stub)
            local timer = require("sgmod.timer")
            local runs = 0
            local handle = timer.after(100, function()
                runs = runs + 1
            end)
            assert(handle:is_active())
            stub.advance_ms(500)
            assert(runs == 1)
            assert(not handle:is_active())
        end,
    },

    {
        "cancel stops a timer and is safe to repeat",
        function(stub)
            local timer = require("sgmod.timer")
            local runs = 0
            local handle = timer.every(100, function()
                runs = runs + 1
            end)
            stub.advance_ms(100)
            handle:cancel()
            handle:cancel()
            stub.advance_ms(500)
            assert(runs == 1)
            assert(stub.active_actions() == 0)
        end,
    },

    {
        "a timer can cancel itself from its callback",
        function(stub)
            local timer = require("sgmod.timer")
            local runs = 0
            local handle
            handle = timer.every(100, function()
                runs = runs + 1
                if runs == 2 then
                    handle:cancel()
                end
            end)
            stub.advance_ms(1000)
            assert(runs == 2)
        end,
    },

    {
        "a failing callback is reported and keeps running",
        function(stub)
            local timer = require("sgmod.timer")
            local runs = 0
            timer.every(10, function()
                runs = runs + 1
                error("boom")
            end)
            stub.advance_ms(50)
            assert(runs == 5)
            assert(stub.printed[1]:match("timer%.every %(test_timer%.lua:%d+%): .*boom"), stub.printed[1])
        end,
    },

    {
        "frame timers fire on frames",
        function(stub)
            local timer = require("sgmod.timer")
            local looped, once = 0, 0
            timer.every_frames(2, function()
                looped = looped + 1
            end)
            timer.after_frames(3, function()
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
            local timer = require("sgmod.timer")
            local handle = timer.every_frames(1, function() end)
            assert(not handle:is_active())
            assert(stub.active_actions() == 0)
            assert(stub.printed[#stub.printed]:match("EngineTick"))
        end,
    },

    {
        "bad arguments raise an error at the call site",
        function()
            local timer = require("sgmod.timer")
            local ok, err = pcall(function()
                ---@diagnostic disable-next-line: param-type-mismatch
                timer.every(1.5, function() end)
            end)
            assert(not ok and tostring(err):match("period_ms must be an integer of at least 1"), err)
            ok = pcall(timer.every, 0, function() end)
            assert(not ok)
            ok = pcall(timer.after, 0, function() end)
            assert(ok)
        end,
    },
}
