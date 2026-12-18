local util = require("sgmod.util")

return {
    {
        "writes to console and file",
        function(stub)
            local log = require("sgmod.log")
            local logger = log.new("T")
            logger:info("hello %d", 1)
            logger:warn("careful")
            assert(stub.printed[#stub.printed - 1] == "[T] hello 1\n")
            assert(stub.printed[#stub.printed] == "[T] WARN: careful\n")
            local contents = util.read_file(SGCORE_ROOT .. "/logs/T.log")
            assert(contents:match("%[T%] hello 1") and contents:match("WARN: careful"))
        end,
    },

    {
        "new truncates the file",
        function()
            local log = require("sgmod.log")
            log.new("T2"):info("one")
            log.new("T2"):info("two")
            local contents = util.read_file(SGCORE_ROOT .. "/logs/T2.log")
            assert(not contents:match("one") and contents:match("two"))
        end,
    },

    {
        "level filters and bad format does not throw",
        function(stub)
            local log = require("sgmod.log")
            local logger = log.new("T3")
            local printed_before = #stub.printed
            logger:debug("hidden")
            assert(#stub.printed == printed_before)
            logger:info("%d", "notanumber")
            assert(#stub.printed == printed_before + 1)
        end,
    },
}
