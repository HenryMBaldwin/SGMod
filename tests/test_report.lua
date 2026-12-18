local function error_lines(stub)
    local lines = {}
    for _, line in ipairs(stub.printed) do
        if line:match("ERROR") then
            lines[#lines + 1] = line
        end
    end
    return lines
end

return {
    {
        "protect returns every result unchanged",
        function()
            local report = require("sgmod.core.report")
            local wrapped = report.protect(function(a, b)
                return a, nil, b, false
            end, "test")
            local count = select("#", wrapped(1, 2))
            local first, second, third, fourth = wrapped(1, 2)
            assert(count == 4, count)
            assert(first == 1 and second == nil and third == 2 and fourth == false)
        end,
    },

    {
        "protect returns nothing on error",
        function()
            local report = require("sgmod.core.report")
            local wrapped = report.protect(function()
                error("boom")
            end, "test")
            assert(select("#", wrapped()) == 0)
        end,
    },

    {
        "an error is logged with its label and a traceback",
        function(stub)
            local report = require("sgmod.core.report")
            report.protect(function()
                error("boom")
            end, "timer (main.lua:3)")()
            local lines = error_lines(stub)
            assert(#lines == 1)
            assert(lines[1]:match("timer %(main%.lua:3%):"))
            assert(lines[1]:match("boom"))
            assert(lines[1]:match("stack traceback"))
        end,
    },

    {
        "repeats are summarized once per interval while they continue",
        function(stub)
            local report = require("sgmod.core.report")
            local now = 1000
            report.clock = function()
                return now
            end
            local wrapped = report.protect(function()
                error("boom")
            end, "loop")
            wrapped()
            for _ = 1, 50 do
                now = now + 0.1
                wrapped()
            end
            assert(#error_lines(stub) == 1)
            for _ = 1, 60 do
                now = now + 0.1
                wrapped()
            end
            local lines = error_lines(stub)
            assert(#lines == 2, #lines)
            assert(lines[2]:match("same error repeated 100 times in the last 10 s: .*boom"), lines[2])
        end,
    },

    {
        "an error that returns after a gap flushes the old count and logs in full again",
        function(stub)
            local report = require("sgmod.core.report")
            local now = 1000
            report.clock = function()
                return now
            end
            local wrapped = report.protect(function()
                error("boom")
            end, "loop")
            wrapped()
            now = now + 1
            wrapped()
            wrapped()
            now = now + 60
            wrapped()
            local lines = error_lines(stub)
            assert(#lines == 3, #lines)
            assert(lines[2]:match("same error repeated 2 times in the last 1 s"), lines[2])
            assert(lines[3]:match("stack traceback"))
        end,
    },

    {
        "different errors are logged separately",
        function(stub)
            local report = require("sgmod.core.report")
            local message = "first"
            local wrapped = report.protect(function()
                error(message)
            end, "loop")
            wrapped()
            message = "second"
            wrapped()
            assert(#error_lines(stub) == 2)
        end,
    },

    {
        "label names the calling file and line",
        function()
            local report = require("sgmod.core.report")
            local function register()
                local label = report.label("timer", 2)
                return label
            end
            local label = register()
            assert(label:match("^timer %(test_report%.lua:%d+%)$"), label)
        end,
    },
}
