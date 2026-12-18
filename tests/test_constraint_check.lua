local repo = debug.getinfo(1, "S").source:sub(2):match("^(.*)/tests/[^/]+$")
local MAIN = repo .. "/mods/SGConstraintCheck/scripts/main.lua"

local GET_RANDOM_ITEM = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"
local GENERATE_LOOT_LIST = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList"
local STATUE_GROUP_CLASS = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"
local SETUP_STATUE = STATUE_GROUP_CLASS .. ":SetupStatue"
local ASSET = "/Game/Textures/UI/Deities/UI_HousesSymbol_Keeper_01.UI_HousesSymbol_Keeper_01"
local EQUIP_ITEM = "/Script/NinjaGarden.NG_PlayerState:EquipItem"

local function enable_blueprint_hooks()
    local util = require("sgmod.core.util")
    local paths = require("sgmod.core.paths")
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

local function text(value)
    return {
        ToString = function()
            return value
        end,
    }
end

local function seed_item(stub)
    return stub.object("Seed_KillHeal", "NG_ItemAsset", {
        ItemName = text("Blessed Seedling"),
        ItemTag = tag("Item.Seed.KillHeal"),
        PrayerTag = tag("Gameplay.Prayer.Matriarch"),
        ItemRarity = 2,
        Price = 300,
    })
end

local function expose_item_catalog(stub, items)
    local library = stub.object("Default__NG_ItemBlueprintFunctionLibrary", "NG_ItemBlueprintFunctionLibrary")
    function library:GetItems(instigator, _, _, can_drop_only, ignore_requirements)
        assert(instigator:IsValid() and ignore_requirements == true and can_drop_only == false)
        local wrapped = {}
        for i, item in ipairs(items) do
            wrapped[i] = stub.param(item)
        end
        return wrapped
    end
    stub.objects["/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary"] = library
end

local function leave_map(stub)
    for _, controller in ipairs(stub.instances.PlayerController or {}) do
        controller:Destroy()
    end
    stub.instances.PlayerController = nil
end

local function enter_map(stub, map_name, with_state)
    leave_map(stub)
    local world = stub.object(map_name, "World")
    local state = with_state and stub.object("NG_PlayerState_0", "NG_PlayerState") or stub.invalid_object()
    function state:GetEquippedItems()
        return {}
    end
    function state:HasAuthority()
        return true
    end
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    function controller:GetWorld()
        return world
    end
    function controller:HasAuthority()
        return true
    end
    stub.instances.PlayerController = { controller }
    stub.instances.World = { world }
    return state
end

local function load_mod(stub)
    enable_blueprint_hooks()
    for _, path in ipairs({ GET_RANDOM_ITEM, GENERATE_LOOT_LIST, SETUP_STATUE, EQUIP_ITEM }) do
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
            stub.show_hud()
            stub.advance_frames(1)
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
    {
        "step 5 probes pass when items, the player, the loot list and EquipItem are readable",
        function(stub)
            local item = seed_item(stub)
            expose_item_catalog(stub, { item })
            load_mod(stub)

            local state = enter_map(stub, "L_Hub", true)
            stub.advance_ms(2000)
            enter_map(stub, "L_Forest_01", true)
            stub.advance_ms(3000)

            local chest = stub.object("BP_SeedChoice_C_0", "BP_SeedChoice_C", {
                LootList = { item },
                ReplicatedItemAssets = { item },
            })
            stub.call_hook(GENERATE_LOOT_LIST, nil, stub.param(chest))
            stub.call_hook(EQUIP_ITEM, nil, stub.param(state), stub.param(item), stub.param(1), stub.param(false))
            stub.press(Key.F8)

            for _, check_name in ipairs({ "item_registry", "item_fields", "local_player", "loot_list", "item_equipped" }) do
                local line = status_line(stub, check_name)
                assert(line and line:match("PASS"), check_name .. ": " .. tostring(line))
            end
            assert(status_line(stub, "item_fields"):match("Blessed Seedling"))
            assert(status_line(stub, "loot_list"):match("1 items: Blessed Seedling"))
            assert(status_line(stub, "item_equipped"):match("level 1, host true"))
            local catalog =
                require("sgmod.core.util").read_file(SGMOD_ROOT .. "/SGConstraintCheck/item_catalog_probe.tsv")
            assert(
                catalog
                    and catalog:match("Item%.Seed%.KillHeal\tBlessed Seedling\tmatriarch\tGameplay%.Prayer%.Matriarch")
            )
        end,
    },

    {
        "local_player waits until both the hub and a run map have a player state",
        function(stub)
            load_mod(stub)
            enter_map(stub, "L_Hub", true)
            stub.advance_ms(2000)
            stub.press(Key.F8)
            assert(status_line(stub, "local_player"):match("WAITING.*L_Hub: controller 1/1, state 1/1"))
            leave_map(stub)
            stub.advance_ms(2000)
            stub.press(Key.F8)
            assert(status_line(stub, "local_player"):match("no local controller in"))
        end,
    },

    {
        "item_registry fails with the reason when GetItems returns nothing",
        function(stub)
            expose_item_catalog(stub, {})
            load_mod(stub)
            enter_map(stub, "L_Hub", true)
            stub.advance_ms(2000)
            stub.press(Key.F8)
            assert(status_line(stub, "item_registry"):match("FAIL.*returned no items"))
        end,
    },
    {
        "game_paths passes once every path has resolved, even if not all at the same time",
        function(stub)
            load_mod(stub)
            local game_paths = require("sgmod.game.paths")
            local entries = {}
            for _, group in ipairs({ "classes", "functions", "objects" }) do
                for _, path in pairs(game_paths[group]) do
                    entries[#entries + 1] = path
                end
            end
            for _, path in ipairs(entries) do
                if not path:match("BP_Prayer_Statue_Group") then
                    stub.objects[path] = stub.object(game_paths.short_name(path))
                end
            end
            stub.advance_ms(2000)
            stub.press(Key.F8)
            local waiting = status_line(stub, "game_paths")
            assert(waiting:match("WAITING.*waiting for classes%.statue_group, functions%.setup_statue"), waiting)

            for _, path in ipairs(entries) do
                stub.objects[path] = path:match("BP_Prayer_Statue_Group") and stub.object(game_paths.short_name(path))
                    or nil
            end
            stub.advance_ms(2000)
            stub.press(Key.F8)
            local line = status_line(stub, "game_paths")
            assert(line:match("PASS.*all " .. #entries .. " paths resolved"), line)
        end,
    },
    {
        "deities passes when every catalog deity tag is known and every icon loads",
        function(stub)
            for _, deity in ipairs(require("sgmod.content.deities").all()) do
                for _, icon in ipairs({ deity.symbol, deity.blessing_icon }) do
                    stub.loadable[icon] = stub.object(icon:match("([^.]+)$"), "Texture2D")
                end
            end
            expose_item_catalog(stub, { seed_item(stub) })
            load_mod(stub)
            enter_map(stub, "L_Hub", true)
            stub.advance_ms(2000)
            stub.press(Key.F8)
            local line = status_line(stub, "deities")
            assert(line:match("PASS.*all tags known, all icons load; blessings: dream 0"), line)
        end,
    },

    {
        "deities fails naming unknown deity tags and icons that do not load",
        function(stub)
            local item = seed_item(stub)
            item.PrayerTag = tag("Gameplay.Prayer.Newcomer")
            expose_item_catalog(stub, { item })
            load_mod(stub)
            enter_map(stub, "L_Hub", true)
            stub.advance_ms(2000)
            stub.press(Key.F8)
            local line = status_line(stub, "deities")
            assert(
                line:match("FAIL.*unknown deity tags: Gameplay%.Prayer%.Newcomer; icons that did not load: /Game/"),
                line
            )
        end,
    },
}
