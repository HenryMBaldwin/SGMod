local NATIVE = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"
local BLUEPRINT = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList"
local NATIVE_CLASS = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary"

local function enable_blueprint_hooks(enabled, with_signature)
    local util = require("sgmod.core.util")
    local paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. paths.ue4ss_directory .. "/UE4SS_Signatures'")
    util.write_file(
        paths.ue4ss_directory .. "/UE4SS-settings.ini",
        "[Hooks]\nHookProcessEvent = 1\nHookProcessLocalScriptFunction = " .. (enabled and "1" or "0") .. "\n"
    )
    local signature = paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
    if with_signature then
        util.write_file(signature, "-- signature")
    else
        os.remove(signature)
    end
end

local function logged(stub, pattern)
    for _, line in ipairs(stub.printed) do
        if line:match(pattern) then
            return true
        end
    end
    return false
end

return {
    {
        "native before and after run around the call",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local hooks = require("sgmod.hooks")
            local order = {}
            local hook = hooks.native(NATIVE, {
                before = function(_, argument)
                    order[#order + 1] = "before " .. argument
                end,
                after = function(_, argument)
                    order[#order + 1] = "after " .. argument
                end,
            })
            assert(hook.registered)
            stub.call_hook(NATIVE, "original", "self", "x")
            assert(order[1] == "before x" and order[2] == "after x", table.concat(order, ","))
        end,
    },

    {
        "a returned value overrides the result and an error leaves it unchanged",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local hooks = require("sgmod.hooks")
            local fail = false
            hooks.native(NATIVE, {
                after = function()
                    if fail then
                        error("boom")
                    end
                    return "replaced"
                end,
            })
            assert(stub.call_hook(NATIVE, "original") == "replaced")
            fail = true
            assert(stub.call_hook(NATIVE, "original") == "original")
            assert(logged(stub, "hook GetRandomItem %(test_hooks%.lua:%d+%) after: .*boom"))
        end,
    },

    {
        "a hook on an unloaded function registers once it loads",
        function(stub)
            local hooks = require("sgmod.hooks")
            local calls = 0
            local hook = hooks.native(NATIVE, {
                after = function()
                    calls = calls + 1
                end,
            })
            assert(hook.active and not hook.registered)
            assert(logged(stub, "waiting for .*GetRandomItem"))
            stub.construct(NATIVE_CLASS, stub.object("Library", "NG_ItemBlueprintFunctionLibrary"))
            assert(not hook.registered)
            stub.loaded_functions[NATIVE] = true
            stub.construct(NATIVE_CLASS, stub.object("Library", "NG_ItemBlueprintFunctionLibrary"))
            assert(hook.registered)
            assert(stub.active_actions() == 0)
            stub.construct(NATIVE_CLASS, stub.object("Library", "NG_ItemBlueprintFunctionLibrary"))
            assert(not stub.construct_listeners[1].active)
            stub.call_hook(NATIVE, nil)
            assert(calls == 1)
        end,
    },

    {
        "a RegisterHook that returns nil without raising is retried",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            stub.register_returns_nil = true
            local hook = require("sgmod.hooks").native(NATIVE, { after = function() end })
            assert(hook.active and not hook.registered)
            stub.register_returns_nil = false
            stub.construct(NATIVE_CLASS, stub.object("Library", "NG_ItemBlueprintFunctionLibrary"))
            assert(hook.registered)
        end,
    },

    {
        "the Blueprint setting is read only from the [Hooks] section",
        function(stub)
            local util = require("sgmod.core.util")
            local paths = require("sgmod.core.paths")
            os.execute("mkdir -p '" .. paths.ue4ss_directory .. "/UE4SS_Signatures'")
            util.write_file(paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua", "-- signature")
            util.write_file(
                paths.ue4ss_directory .. "/UE4SS-settings.ini",
                "[Other]\nHookProcessLocalScriptFunction = 1\n\n[Hooks]\n; comment\nHookProcessLocalScriptFunction = 0\n"
            )
            stub.loaded_functions[BLUEPRINT] = true
            local hook = require("sgmod.hooks").blueprint(BLUEPRINT, { after = function() end })
            assert(not hook.active and hook.reason:match("%[Hooks%]"))
        end,
    },

    {
        "remove unregisters and stops callbacks",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local hooks = require("sgmod.hooks")
            local calls = 0
            local hook = hooks.native(NATIVE, {
                after = function()
                    calls = calls + 1
                end,
            })
            hook:remove()
            hook:remove()
            stub.call_hook(NATIVE, nil)
            assert(calls == 0)
            assert(stub.active_hooks(NATIVE) == 0)
        end,
    },

    {
        "removing a pending hook stops its retries",
        function(stub)
            local hooks = require("sgmod.hooks")
            local hook = hooks.native(NATIVE, { after = function() end })
            hook:remove()
            stub.loaded_functions[NATIVE] = true
            stub.construct(NATIVE_CLASS, stub.object("Library", "NG_ItemBlueprintFunctionLibrary"))
            assert(stub.active_hooks(NATIVE) == 0)
            assert(not stub.construct_listeners[1].active)
        end,
    },

    {
        "KismetArrayLibrary functions are refused at the call site",
        function()
            local hooks = require("sgmod.hooks")
            local ok, err = pcall(function()
                hooks.native("/Script/Engine.KismetArrayLibrary:Array_Add", { after = function() end })
            end)
            assert(not ok and tostring(err):match("test_hooks%.lua:%d+: .*cannot be hooked safely"), err)
        end,
    },

    {
        "native and blueprint check their paths and callbacks",
        function()
            local hooks = require("sgmod.hooks")
            assert(not pcall(hooks.native, BLUEPRINT, { after = function() end }))
            assert(not pcall(hooks.blueprint, NATIVE, { after = function() end }))
            assert(not pcall(hooks.native, NATIVE, {}))
            assert(not pcall(hooks.native, "GetRandomItem", { after = function() end }))
            assert(not pcall(hooks.blueprint, BLUEPRINT, { before = function() end, after = function() end }))
        end,
    },

    {
        "blueprint hooks run after the call when the capability is present",
        function(stub)
            enable_blueprint_hooks(true, true)
            stub.loaded_functions[BLUEPRINT] = true
            local hooks = require("sgmod.hooks")
            local calls = 0
            local hook = hooks.blueprint(BLUEPRINT, {
                after = function()
                    calls = calls + 1
                end,
            })
            assert(hook.registered)
            stub.call_hook(BLUEPRINT, nil)
            assert(calls == 1)
        end,
    },

    {
        "blueprint hooks are refused when the setting is off",
        function(stub)
            enable_blueprint_hooks(false, true)
            stub.loaded_functions[BLUEPRINT] = true
            local hook = require("sgmod.hooks").blueprint(BLUEPRINT, { after = function() end })
            assert(not hook.active and hook.reason:match("HookProcessLocalScriptFunction"))
            assert(stub.active_hooks() == 0)
            assert(logged(stub, "refused: HookProcessLocalScriptFunction"))
        end,
    },

    {
        "blueprint hooks are refused without the signature file",
        function(stub)
            enable_blueprint_hooks(true, false)
            stub.loaded_functions[BLUEPRINT] = true
            local hook = require("sgmod.hooks").blueprint(BLUEPRINT, { after = function() end })
            assert(not hook.active and hook.reason:match("signature"))
        end,
    },

    {
        "a second mutating hook from another mod is refused",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            stub.shared_variables["sgmod.claim:" .. NATIVE] = "SGSeedRestrict"
            require("sgmod").mod("SGFavourSeeds")
            local hook = require("sgmod.hooks").native(NATIVE, { after = function() end, mutates = true })
            assert(not hook.active)
            assert(hook.reason:match("SGSeedRestrict already changes"))
            assert(stub.active_hooks() == 0)
        end,
    },

    {
        "a mod can hold several mutating hooks on one function; the claim clears with the last",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local package_path = package.path
            package.path = package.path .. ";" .. SGMOD_ROOT .. "/Owner/scripts/?.lua"
            local hooks = require("sgmod.hooks")
            local first = hooks.native(NATIVE, { after = function() end, mutates = true })
            local second = hooks.native(NATIVE, { after = function() end, mutates = true })
            assert(first.active and second.active)
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == "Owner")
            first:remove()
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == "Owner")
            second:remove()
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == nil)
            package.path = package_path
        end,
    },

    {
        "claims are released when the mod unloads",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local package_path = package.path
            package.path = package.path .. ";" .. SGMOD_ROOT .. "/Unloading/scripts/?.lua"
            require("sgmod.hooks").native(NATIVE, { after = function() end, mutates = true })
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == "Unloading")
            stub.unload()
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == nil)
            package.path = package_path
        end,
    },
}
