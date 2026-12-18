local util = require("sgmod.util")

return {
    {
        "writes to console and file",
        function(stub)
            local log = require("sgmod.log")
            local logger = log.new("T", SGMOD_ROOT .. "/T.log")
            logger:info("hello %d", 1)
            logger:warn("careful")
            assert(stub.printed[#stub.printed - 1] == "[T] hello 1\n")
            assert(stub.printed[#stub.printed] == "[T] WARN: careful\n")
            local contents = assert(util.read_file(SGMOD_ROOT .. "/T.log"))
            assert(contents:match("%[T%] hello 1") and contents:match("WARN: careful"))
        end,
    },

    {
        "new truncates the file",
        function()
            local log = require("sgmod.log")
            log.new("T2", SGMOD_ROOT .. "/T2.log"):info("one")
            log.new("T2", SGMOD_ROOT .. "/T2.log"):info("two")
            local contents = assert(util.read_file(SGMOD_ROOT .. "/T2.log"))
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

    {
        "logger level overrides the default for that logger only",
        function(stub)
            local log = require("sgmod.log")
            local verbose = log.new("Verbose")
            local quiet = log.new("Quiet")
            assert(verbose:set_level("debug"))
            local printed_before = #stub.printed
            verbose:debug("shown")
            quiet:debug("hidden")
            assert(#stub.printed == printed_before + 1)
            assert(stub.printed[#stub.printed] == "[Verbose] DEBUG: shown\n")
        end,
    },

    {
        "set_level nil follows the default again",
        function(stub)
            local log = require("sgmod.log")
            local logger = log.new("Reset")
            logger:set_level("error")
            logger:set_level(nil)
            local printed_before = #stub.printed
            logger:info("shown")
            assert(#stub.printed == printed_before + 1)
        end,
    },

    {
        "default level applies to loggers without their own",
        function(stub)
            local log = require("sgmod.log")
            local logger = log.new("Default")
            assert(log.set_default_level("warn"))
            local printed_before = #stub.printed
            logger:info("hidden")
            logger:warn("shown")
            assert(#stub.printed == printed_before + 1)
        end,
    },

    {
        "unknown level names are rejected",
        function()
            local log = require("sgmod.log")
            local logger = log.new("Bad")
            ---@diagnostic disable-next-line: param-type-mismatch
            assert(not logger:set_level("verbose"))
            assert(logger.level == nil)
            ---@diagnostic disable-next-line: param-type-mismatch
            assert(not log.set_default_level("loud"))
            assert(log.default_level == "info")
        end,
    },

    {
        "a logger without a file writes to the console only",
        function(stub)
            local log = require("sgmod.log")
            local logger = log.new("ConsoleOnly")
            logger:info("hello")
            assert(stub.printed[#stub.printed] == "[ConsoleOnly] hello\n")
            assert(util.read_file(SGMOD_ROOT .. "/ConsoleOnly.log") == nil)
        end,
    },

    {
        "use_as_core routes SDK messages to the mod's logger",
        function()
            local log = require("sgmod.log")
            local guard = require("sgmod.guard")
            local mod_logger = log.new("MyMod", SGMOD_ROOT .. "/MyMod.log")
            log.use_as_core(mod_logger)
            guard.call(nil, "label", function()
                error("boom")
            end)
            local contents = assert(util.read_file(SGMOD_ROOT .. "/MyMod.log"))
            assert(contents:match("ERROR: label"))
        end,
    },
}
