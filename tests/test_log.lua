local util = require("sgmod.util")

return {
    { "writes to console and file", function(stub)
        local log = require("sgmod.log")
        local l = log.new("T")
        l:info("hello %d", 1)
        l:warn("careful")
        assert(stub.printed[#stub.printed - 1] == "[T] hello 1\n")
        assert(stub.printed[#stub.printed] == "[T] WARN: careful\n")
        local f = util.read_file(SGCORE_ROOT .. "/logs/T.log")
        assert(f:match("%[T%] hello 1") and f:match("WARN: careful"))
    end },

    { "new truncates the file", function()
        local log = require("sgmod.log")
        log.new("T2"):info("one")
        log.new("T2"):info("two")
        local f = util.read_file(SGCORE_ROOT .. "/logs/T2.log")
        assert(not f:match("one") and f:match("two"))
    end },

    { "level filters and bad format does not throw", function(stub)
        local log = require("sgmod.log")
        local l = log.new("T3")
        local n = #stub.printed
        l:debug("hidden")
        assert(#stub.printed == n)
        l:info("%d", "notanumber")
        assert(#stub.printed == n + 1)
    end },
}
