---@diagnostic disable: duplicate-set-field

return {
    {
        "input.bind calls fn for the named key",
        function(stub)
            local input = require("sgmod.input")
            local presses = 0
            input.bind("f7", function()
                presses = presses + 1
            end)
            stub.press(Key.F7)
            assert(presses == 1)
        end,
    },

    {
        "input.bind calls fn on the game thread",
        function(stub)
            local input = require("sgmod.input")
            local on_game_thread
            input.bind("F7", function()
                on_game_thread = IsInGameThread()
            end)
            stub.press(Key.F7)
            assert(on_game_thread == true)
            assert(stub.game_thread_calls == 1)
        end,
    },

    {
        "input.bind maps modifier names",
        function(stub)
            local input = require("sgmod.input")
            local presses = 0
            input.bind("F7", function()
                presses = presses + 1
            end, { "ctrl", "Shift" })
            stub.press(Key.F7)
            assert(presses == 0)
            stub.press(Key.F7, { ModifierKey.CONTROL, ModifierKey.SHIFT })
            assert(presses == 1)
        end,
    },

    {
        "input.bind rejects unknown keys and modifiers at the call site",
        function()
            local input = require("sgmod.input")
            local ok, err = pcall(function()
                input.bind("F99", function() end)
            end)
            assert(not ok and tostring(err):match('test_wrappers%.lua:%d+: .*unknown key "F99"'), err)
            ok, err = pcall(function()
                input.bind("F7", function() end, { "super" })
            end)
            assert(not ok and tostring(err):match('unknown modifier "super"'), err)
            ---@diagnostic disable-next-line: param-type-mismatch
            assert(not pcall(input.bind, 7, function() end))
        end,
    },

    {
        "a removed key bind no longer runs and errors are reported",
        function(stub)
            local input = require("sgmod.input")
            local bind = input.bind("F8", function()
                error("boom")
            end)
            stub.press(Key.F8)
            assert(stub.printed[#stub.printed]:match("input%.bind F8 %(test_wrappers%.lua:%d+%): .*boom"))
            local printed = #stub.printed
            bind:remove()
            stub.press(Key.F8)
            assert(#stub.printed == printed)
        end,
    },

    {
        "find.first returns a valid instance or nil",
        function(stub)
            local find = require("sgmod.find")
            assert(find.first("NG_PlayerController") == nil)
            local controller = stub.object("Controller_0", "NG_PlayerController")
            stub.instances.NG_PlayerController = { controller }
            assert(find.first("NG_PlayerController") == controller)
        end,
    },

    {
        "find.all returns valid instances, or an empty list",
        function(stub)
            local find = require("sgmod.find")
            assert(#find.all("NG_Chest") == 0)
            local destroyed = stub.object("Chest_1", "NG_Chest")
            destroyed:Destroy()
            stub.instances.NG_Chest = { stub.object("Chest_0", "NG_Chest"), destroyed }
            assert(#find.all("NG_Chest") == 1)
        end,
    },

    {
        "assets.load loads once and caches",
        function(stub)
            local assets = require("sgmod.assets")
            local path = "/Game/UI/T_Icon.T_Icon"
            local icon = stub.object("T_Icon", "Texture2D")
            stub.loadable[path] = icon
            assert(assets.find(path) == nil)
            assert(assets.load(path) == icon)
            assert(assets.load(path) == icon)
            assert(stub.load_calls == 1)
        end,
    },

    {
        "assets.load finds assets in mod paks through the engine's blocking load",
        function(stub)
            local assets = require("sgmod.assets")
            local path = "/Game/Mods/MyHat/SM_Hat.SM_Hat"
            local hat = stub.object("SM_Hat", "StaticMesh")
            local requested
            stub.objects["/Script/Engine.Default__KismetSystemLibrary"] =
                stub.object("Default__KismetSystemLibrary", "KismetSystemLibrary", {
                    MakeSoftObjectPath = function(_, asked)
                        return { path = asked }
                    end,
                    Conv_SoftObjPathToSoftObjRef = function(_, soft_path)
                        return soft_path
                    end,
                    LoadAsset_Blocking = function(_, reference)
                        requested = reference.path
                        stub.objects[reference.path] = hat
                        return hat
                    end,
                })
            assert(assets.load(path) == hat)
            assert(requested == path)
            assert(stub.load_calls == 1)
        end,
    },

    {
        "assets.load reports a missing asset once",
        function(stub)
            local assets = require("sgmod.assets")
            assert(assets.load("/Game/Missing.Missing") == nil)
            assert(assets.load("/Game/Missing.Missing") == nil)
            local warnings = 0
            for _, line in ipairs(stub.printed) do
                if line:match("asset not found: /Game/Missing") then
                    warnings = warnings + 1
                end
            end
            assert(warnings == 1)
        end,
    },

    {
        "on_construct calls fn for new objects until removed",
        function(stub)
            local sgmod = require("sgmod")
            local class_path = "/Game/Levels/BP_Prayer_Statue.BP_Prayer_Statue_C"
            local seen = {}
            local listener = sgmod.on_construct(class_path, function(object)
                seen[#seen + 1] = object
            end)
            local statue = stub.object("Statue_0")
            stub.construct(class_path, statue)
            assert(seen[1] == statue)
            listener:remove()
            stub.construct(class_path, stub.object("Statue_1"))
            assert(#seen == 1)
            assert(not stub.construct_listeners[1].active)
        end,
    },

    {
        "on_construct reports errors and keeps listening",
        function(stub)
            local sgmod = require("sgmod")
            local calls = 0
            sgmod.on_construct("/Script/Engine.Actor", function()
                calls = calls + 1
                error("boom")
            end)
            stub.construct("/Script/Engine.Actor", stub.object("A"))
            stub.construct("/Script/Engine.Actor", stub.object("B"))
            assert(calls == 2)
            assert(stub.printed[1]:match("on_construct Actor"))
        end,
    },

    {
        "on_unload runs callbacks in reverse and keeps an existing OnUnload",
        function(stub)
            local order = {}
            ModRef.OnUnload = function()
                order[#order + 1] = "original"
            end
            local sgmod = require("sgmod")
            sgmod.on_unload(function()
                order[#order + 1] = "first"
            end)
            sgmod.on_unload(function()
                order[#order + 1] = "second"
            end)
            stub.unload()
            assert(table.concat(order, ",") == "second,first,original", table.concat(order, ","))
        end,
    },

    {
        "selfcheck reports missing paths",
        function(stub)
            local selfcheck = require("sgmod.selfcheck")
            stub.objects["/Script/NinjaGarden.NG_PlayerController"] = stub.object("NG_PlayerController")
            local missing = selfcheck.require({
                "/Script/NinjaGarden.NG_PlayerController",
                "/Script/NinjaGarden.NG_Removed",
            })
            assert(#missing == 1 and missing[1] == "/Script/NinjaGarden.NG_Removed")
            assert(stub.printed[#stub.printed]:match("selfcheck: /Script/NinjaGarden%.NG_Removed not found"))
        end,
    },

    {
        "capabilities report engine tick",
        function()
            local capabilities = require("sgmod.capabilities")
            assert(capabilities.engine_tick())
            EngineTickAvailable = false
            assert(not capabilities.engine_tick())
        end,
    },
}
