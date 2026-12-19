local util = require("sgmod.core.util")

local function write(path, contents)
    os.execute("mkdir -p '" .. path:match("^(.*)/[^/]+$") .. "'")
    assert(util.write_file(path, contents))
end

local function mod_folder(mod_name)
    os.execute("mkdir -p '" .. SGMOD_ROOT .. "/" .. mod_name .. "'")
end

local function with_package_path(extra, fn)
    local original = package.path
    package.path = original .. ";" .. extra
    local ok, err = pcall(fn)
    package.path = original
    assert(ok, err)
end

local function mod_script(mod_name, file_name, contents)
    local path = SGMOD_ROOT .. "/" .. mod_name .. "/scripts/" .. file_name
    write(path, contents)
    return path
end

return {
    {
        "sg.mod() finds the mod from UE4SS's package.path",
        function()
            with_package_path(SGMOD_ROOT .. "/FromPath/scripts/?.lua", function()
                local mod = require("sgmod").mod()
                assert(mod.name == "FromPath")
                assert(mod.paths.root == SGMOD_ROOT .. "/FromPath")
            end)
        end,
    },

    {
        "package.path entries for shared libraries are ignored",
        function()
            with_package_path(SGMOD_ROOT .. "/shared/?.lua;" .. SGMOD_ROOT .. "/RealMod/scripts/?.lua", function()
                assert(require("sgmod").mod().name == "RealMod")
            end)
        end,
    },

    {
        "without package.path, sg.mod() from main.lua uses the call stack",
        function()
            local main = mod_script("FromMain", "main.lua", 'local mod = require("sgmod").mod()\nreturn mod')
            local mod = dofile(main)
            assert(mod.name == "FromMain")
        end,
    },

    {
        "without package.path, a helper file in the mod resolves to the mod",
        function()
            local helper = mod_script(
                "FromHelper",
                "helper.lua",
                [[
                return function()
                    local mod = require("sgmod").mod()
                    return mod
                end
            ]]
            )
            local get_mod = dofile(helper)
            assert(get_mod().name == "FromHelper")
        end,
    },

    {
        "without package.path, calls through shared library code resolve to the mod",
        function()
            local library = SGMOD_ROOT .. "/shared/helperlib/helperlib.lua"
            write(
                library,
                [[
                return function()
                    local mod = require("sgmod").mod()
                    return mod
                end
            ]]
            )
            local main =
                mod_script("FromLibrary", "main.lua", string.format("local mod = dofile(%q)()\nreturn mod", library))
            assert(dofile(main).name == "FromLibrary")
        end,
    },

    {
        "sg.mod() outside any mod asks for the name",
        function()
            local sgmod = require("sgmod")
            local ok, err = pcall(sgmod.mod)
            assert(not ok and tostring(err):match("pass its name"), err)
        end,
    },

    {
        "an explicit name is used and the result is cached",
        function()
            local sgmod = require("sgmod")
            local mod = sgmod.mod("Explicit")
            assert(mod.name == "Explicit")
            assert(sgmod.mod({ name = "Explicit" }) == mod)
        end,
    },

    {
        "the mod's logger becomes the SDK's core logger",
        function()
            mod_folder("CoreLogger")
            local mod = require("sgmod").mod("CoreLogger")
            assert(require("sgmod.log").core == mod.log)
            mod.log:info("hello")
            local contents = assert(util.read_file(SGMOD_ROOT .. "/CoreLogger/CoreLogger.log"))
            assert(contents:match("hello"))
        end,
    },

    {
        "config merges defaults with the mod's config.lua",
        function()
            write(SGMOD_ROOT .. "/Configured/config.lua", 'return { key = "F8", log_level = "debug" }')
            local mod = require("sgmod").mod({ name = "Configured", config = { key = "F7", visible = true } })
            assert(mod.config.key == "F8")
            assert(mod.config.visible == true)
            assert(mod.log.level == "debug")
        end,
    },

    {
        "a broken config.lua is reported and defaults are used",
        function(stub)
            write(SGMOD_ROOT .. "/BrokenConfig/config.lua", "return {")
            local mod = require("sgmod").mod({ name = "BrokenConfig", config = { key = "F7" } })
            assert(mod.config.key == "F7")
            local reported = false
            for _, line in ipairs(stub.printed) do
                reported = reported or line:match("config%.lua ignored") ~= nil
            end
            assert(reported)
        end,
    },

    {
        "config.lua has no access to globals",
        function()
            write(SGMOD_ROOT .. "/Sandboxed/config.lua", "return { has_os = os ~= nil }")
            local mod = require("sgmod").mod("Sandboxed")
            assert(mod.config.has_os == false)
        end,
    },

    {
        "an unknown log_level is reported",
        function(stub)
            write(SGMOD_ROOT .. "/BadLevel/config.lua", 'return { log_level = "loud" }')
            require("sgmod").mod("BadLevel")
            assert(stub.printed[#stub.printed]:match("log_level"))
        end,
    },

    {
        "state survives a reload",
        function()
            mod_folder("Stateful")
            local mod = require("sgmod").mod("Stateful")
            mod.state.visible = false
            mod.state.counts = { seeds = 3, ["two words"] = 1 }
            assert(mod:save_state())
            for module_name in pairs(package.loaded) do
                if module_name:match("^sgmod") then
                    package.loaded[module_name] = nil
                end
            end
            local reloaded = require("sgmod").mod("Stateful")
            assert(reloaded ~= mod)
            assert(reloaded.state.visible == false)
            assert(reloaded.state.counts.seeds == 3 and reloaded.state.counts["two words"] == 1)
        end,
    },

    {
        "cloud_state keeps state with the game's Steam saves, carrying over state.lua once",
        function()
            mod_folder("Clouded")
            write(SGMOD_ROOT .. "/Clouded/state.lua", "return { hat = 'vali' }")
            local mod = require("sgmod").mod({ name = "Clouded", cloud_state = true })
            assert(mod.cloud_state and mod.paths.state == SGMOD_SAVES .. "/sgmod_Clouded.sav")
            assert(mod.state.hat == "vali")
            mod.state.hat = "batoush"
            assert(mod:save_state())
            for module_name in pairs(package.loaded) do
                if module_name:match("^sgmod") then
                    package.loaded[module_name] = nil
                end
            end
            local reloaded = require("sgmod").mod({ name = "Clouded", cloud_state = true })
            assert(reloaded.state.hat == "batoush")
            assert(util.read_file(SGMOD_ROOT .. "/Clouded/state.lua"):match("vali"))
        end,
    },

    {
        "cloud_state falls back to state.lua when the cloud save folder is missing",
        function(stub)
            mod_folder("Grounded")
            local saves = SGMOD_SAVES
            SGMOD_SAVES = saves .. "/missing"
            local ok, mod = pcall(require("sgmod").mod, { name = "Grounded", cloud_state = true })
            SGMOD_SAVES = saves
            assert(ok and not mod.cloud_state and mod.paths.state == SGMOD_ROOT .. "/Grounded/state.lua")
            assert(stub.printed[#stub.printed]:match("Steam Cloud save folder was not found"))
        end,
    },

    {
        "a failed state write keeps the previous state and reports false",
        function(stub)
            mod_folder("WriteFails")
            local mod = require("sgmod").mod("WriteFails")
            mod.state.round = 1
            assert(mod:save_state())
            os.execute("mkdir -p '" .. mod.paths.state .. ".tmp'")
            mod.state.round = 2
            assert(not mod:save_state())
            assert(stub.printed[#stub.printed]:match("could not save state"))
            assert(util.read_file(mod.paths.state):match("round = 1"))
            os.execute("rm -rf '" .. mod.paths.state .. ".tmp'")
        end,
    },

    {
        "state left in the temporary file by an interrupted save is loaded",
        function()
            write(SGMOD_ROOT .. "/Interrupted/state.lua.tmp", "return { round = 3 }")
            local mod = require("sgmod").mod("Interrupted")
            assert(mod.state.round == 3)
        end,
    },

    {
        "an invalid state file is reported and replaced with empty state",
        function(stub)
            write(SGMOD_ROOT .. "/BadStateFile/state.lua", "return 5")
            local mod = require("sgmod").mod("BadStateFile")
            assert(next(mod.state) == nil)
            local reported = false
            for _, line in ipairs(stub.printed) do
                reported = reported or line:match("state%.lua ignored") ~= nil
            end
            assert(reported)
        end,
    },

    {
        "config defaults apply on the first call only",
        function(stub)
            mod_folder("ConfigOnce")
            local defaults = { key = "F7" }
            local sgmod = require("sgmod")
            local mod = sgmod.mod({ name = "ConfigOnce", config = defaults })
            assert(sgmod.mod({ name = "ConfigOnce", config = defaults }) == mod)
            local printed = #stub.printed
            sgmod.mod({ name = "ConfigOnce", config = { key = "F9" } })
            assert(mod.config.key == "F7")
            assert(#stub.printed == printed + 1 and stub.printed[#stub.printed]:match("first sg%.mod%(%) call only"))
        end,
    },

    {
        "saving unsupported state values fails with a report",
        function()
            mod_folder("BadState")
            local mod = require("sgmod").mod("BadState")
            mod.state.callback = function() end
            assert(not mod:save_state())
        end,
    },

    {
        "disable uninstalls the mod",
        function(stub)
            local mod = require("sgmod").mod("Disabled")
            mod:disable("testing")
            assert(stub.uninstalled)
        end,
    },
}
