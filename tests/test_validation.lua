local NATIVE = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"
local BLUEPRINT = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList"

-- Calls fn, which must raise an error naming this test file as the call site and matching pattern.
local function raises_here(pattern, fn)
    local ok, err = pcall(fn)
    assert(not ok, "expected an error matching " .. pattern)
    assert(tostring(err):match("test_validation%.lua:%d+: "), "error not at the call site: " .. tostring(err))
    assert(tostring(err):match(pattern), tostring(err))
end

---@diagnostic disable: param-type-mismatch, assign-type-mismatch, missing-fields
return {
    {
        "hooks reject callbacks that are not functions",
        function()
            local hooks = require("sgmod.hooks")
            raises_here("options%.before must be a function", function()
                hooks.native(NATIVE, { before = 1 })
            end)
            raises_here("options%.after must be a function", function()
                hooks.native(NATIVE, { after = "later" })
            end)
            raises_here("options must be a table", function()
                hooks.native(NATIVE, function() end)
            end)
            raises_here("options%.after must be a function", function()
                hooks.blueprint(BLUEPRINT, { after = true })
            end)
            raises_here("cannot run before", function()
                hooks.blueprint(BLUEPRINT, { before = function() end, after = function() end })
            end)
        end,
    },

    {
        "timers reject callbacks that are not functions",
        function()
            local timer = require("sgmod.timer")
            raises_here("fn must be a function", function()
                timer.after(10, nil)
            end)
            raises_here("fn must be a function", function()
                timer.every(10, "tick")
            end)
            raises_here("fn must be a function", function()
                timer.every_frames(1, {})
            end)
        end,
    },

    {
        "input.bind rejects a bad callback or modifier list",
        function()
            local input = require("sgmod.input")
            raises_here("fn must be a function", function()
                input.bind("F7", nil)
            end)
            raises_here("modifier_names must be a table", function()
                input.bind("F7", function() end, "ctrl")
            end)
        end,
    },

    {
        "on_construct, on_unload and sg.mod reject bad arguments",
        function()
            local sgmod = require("sgmod")
            raises_here("fn must be a function", function()
                sgmod.on_construct("/Script/Engine.Actor", 5)
            end)
            raises_here("fn must be a function", function()
                sgmod.on_unload(nil)
            end)
            raises_here("options must be a table", function()
                sgmod.mod(5)
            end)
        end,
    },

    {
        "find, assets and selfcheck reject bad paths",
        function()
            local sgmod = require("sgmod")
            raises_here("class_name must be a string", function()
                sgmod.find.first(nil)
            end)
            raises_here("class_name must be a string", function()
                sgmod.find.all(42)
            end)
            raises_here("path must be a string", function()
                sgmod.assets.load({})
            end)
            raises_here("path must be a string", function()
                sgmod.assets.find(nil)
            end)
            raises_here("object_paths must be a table", function()
                require("sgmod.selfcheck").require("/Script/Engine.Actor")
            end)
        end,
    },

    {
        "every handle has active, reason and remove",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local sgmod = require("sgmod")
            local handles = {
                sgmod.hooks.native(NATIVE, { after = function() end }),
                sgmod.timer.every(10, function() end),
                sgmod.input.bind("F7", function() end),
                sgmod.on_construct("/Script/Engine.Actor", function() end),
            }
            for _, handle in ipairs(handles) do
                assert(handle.active == true)
                assert(handle.reason == nil)
                handle:remove()
                assert(handle.active == false)
            end
        end,
    },

    {
        "refused handles carry a reason",
        function()
            EngineTickAvailable = false
            local sgmod = require("sgmod")
            local frame_timer = sgmod.timer.every_frames(1, function() end)
            assert(not frame_timer.active and frame_timer.reason:match("EngineTick"))
            local blueprint_hook = sgmod.hooks.blueprint(BLUEPRINT, { after = function() end })
            assert(not blueprint_hook.active and type(blueprint_hook.reason) == "string")
        end,
    },
}
