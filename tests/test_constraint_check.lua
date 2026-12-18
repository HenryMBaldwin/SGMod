local repo = debug.getinfo(1, "S").source:sub(2):match("^(.*)/tests/[^/]+$")
local MAIN = repo .. "/mods/SGConstraintCheck/scripts/main.lua"

local GET_RANDOM_ITEM = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"
local GENERATE_LOOT_LIST = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList"
local STATUE_GROUP_CLASS = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"
local SETUP_STATUE = STATUE_GROUP_CLASS .. ":SetupStatue"
local ASSET = "/Game/Textures/UI/Deities/UI_HousesSymbol_Keeper_01.UI_HousesSymbol_Keeper_01"

local function enable_blueprint_hooks()
    local util = require("sgmod.util")
    local paths = require("sgmod.paths")
    os.execute("mkdir -p '" .. paths.ue4ss_directory .. "/UE4SS_Signatures'")
    util.write_file(paths.ue4ss_directory .. "/UE4SS-settings.ini", "[Hooks]\nHookProcessLocalScriptFunction = 1\n")
    util.write_file(paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua", "-- signature")
end

local function tag(name)
    return { TagName = FName(name) }
end

local function status_line(stub, check_name)
    local last
    for _, line in ipairs(stub.printed) do
        if line:match("^%[SGConstraintCheck%]%s+%u+%s+" .. check_name .. " ") then
            last = line
        end
    end
    return last
end

local function load_mod(stub)
    enable_blueprint_hooks()
    for _, path in ipairs({ GET_RANDOM_ITEM, GENERATE_LOOT_LIST, SETUP_STATUE }) do
        stub.loaded_functions[path] = true
    end
    stub.loadable[ASSET] = stub.object("UI_HousesSymbol_Keeper_01", "Texture2D")
    os.execute("mkdir -p '" .. SGMOD_ROOT .. "/SGConstraintCheck/scripts'")
    local package_path = package.path
    package.path = package.path .. ";" .. SGMOD_ROOT .. "/SGConstraintCheck/scripts/?.lua"
    dofile(MAIN)
    package.path = package_path
end

local function enter_statue_room(stub, game_honors_override)
    local group = stub.object("BP_Prayer_Statue_Group_C_0", "BP_Prayer_Statue_Group_C", {
        OverrideTag_Statue1 = tag("None"),
        Statue1 = { ChildActor = { PrayerTag = tag("None") } },
    })
    function group:K2_GetActorLocation()
        return { X = 0, Y = 0, Z = 0 }
    end
    stub.construct(STATUE_GROUP_CLASS, group)
    local chosen = game_honors_override and group.OverrideTag_Statue1.TagName:ToString() or "Gameplay.Prayer.Tree"
    group.Statue1.ChildActor.PrayerTag = tag(chosen)
    stub.call_hook(SETUP_STATUE, nil, stub.param(group), stub.param({}))
end

return {
    {
        "every automatic check passes when the engine behaves as expected",
        function(stub)
            load_mod(stub)
            stub.call_hook(GET_RANDOM_ITEM, nil, stub.param({}))
            stub.call_hook(GENERATE_LOOT_LIST, nil, stub.param({}))
            enter_statue_room(stub, true)
            stub.advance_ms(5000)
            stub.press(Key.F8)
            for _, check_name in ipairs({
                "native_hook",
                "blueprint_hook",
                "on_construct",
                "construct_write",
                "find_then_load",
                "call_on_blueprint",
                "input_bind_thread",
                "timer_thread",
            }) do
                local line = status_line(stub, check_name)
                assert(line and line:match("PASS"), check_name .. ": " .. tostring(line))
            end
            assert(status_line(stub, "cursor"):match("MANUAL"))
            assert(status_line(stub, "raw_key_bind_thread"):match("INFO.*off the game thread"))
            local marker = false
            for _, line in ipairs(stub.printed) do
                marker = marker or line:match("print%(%) from inside the GetRandomItem hook") ~= nil
            end
            assert(marker)
        end,
    },

    {
        "sg.input.bind runs on the game thread even when UE4SS key binds do not",
        function(stub)
            load_mod(stub)
            stub.press(Key.F8)
            assert(stub.game_thread_calls > 0)
            assert(status_line(stub, "input_bind_thread"):match("PASS"))
        end,
    },

    {
        "a statue that ignores the override leaves construct_write waiting",
        function(stub)
            load_mod(stub)
            enter_statue_room(stub, false)
            stub.press(Key.F8)
            assert(status_line(stub, "construct_write"):match("WAITING.*Statue1 has Gameplay%.Prayer%.Tree"))
        end,
    },

    {
        "the report runs on its interval and lists waiting checks with hints",
        function(stub)
            load_mod(stub)
            stub.advance_ms(30000)
            assert(status_line(stub, "native_hook"):match("WAITING%s+native_hook%s+open or reroll a seed chest"))
        end,
    },
}
