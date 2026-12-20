---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for sg.offers.rule.
local paths = require("sgmod.game.paths")

local LIBRARY = paths.objects.item_library

local function enable_blueprint_hooks(stub)
    local util = require("sgmod.core.util")
    local core_paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. core_paths.ue4ss_directory .. "/UE4SS_Signatures'")
    util.write_file(
        core_paths.ue4ss_directory .. "/UE4SS-settings.ini",
        "[Hooks]\nHookProcessLocalScriptFunction = 1\n"
    )
    util.write_file(core_paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua", "-- signature")
    for _, path in pairs(paths.functions) do
        stub.loaded_functions[path] = true
    end
end

-- A hosting local player and a catalog of the given item objects.
local function add_player_and_catalog(stub, objects)
    local library = stub.object("Default__NG_ItemBlueprintFunctionLibrary", "NG_ItemBlueprintFunctionLibrary")
    function library:GetItems()
        local wrapped = {}
        for i, object in ipairs(objects) do
            wrapped[i] = stub.param(object)
        end
        return wrapped
    end
    stub.objects[LIBRARY] = library
    local state = stub.object("BP_PlayerState_C_0", "BP_PlayerState_C")
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    function controller:HasAuthority()
        return true
    end
    stub.instances.PlayerController = { controller }
end

-- A chest offering the three items, and a function that opens it the way the game rolls its offer.
local function chest_with(stub, objects)
    local chest = stub.object("BP_SeedChoice_C_0", "BP_SeedChoice_C", { LootList = objects })
    return chest, function()
        stub.call_hook(paths.functions.generate_loot_list, nil, stub.param(chest))
    end
end

local function three_seeds(stub)
    local objects = {}
    for index, seed_name in ipairs({ "Alpha", "Beta", "Gamma" }) do
        objects[index] = stub.object("Seed_" .. seed_name, "NG_ItemAsset", {
            ItemTag = { TagName = FName("Item.Seed." .. seed_name) },
        })
    end
    return objects
end

local function names(chest)
    local list = {}
    for index, object in ipairs(chest.LootList) do
        list[index] = object:GetFName():ToString()
    end
    return table.concat(list, ",")
end

return {
    {
        "a rule changes the chest's offer in place and removing it stops that",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            local objects = three_seeds(stub)
            add_player_and_catalog(stub, objects)
            local chest, open = chest_with(stub, { objects[1], objects[2], objects[3] })
            local seen
            local rule = sg.offers.rule("seed_chest", function(offer)
                seen = { kind = offer.kind, source = offer.source, first = offer.items[1].id }
                table.remove(offer.items)
            end)
            open()
            assert(names(chest) == "Seed_Alpha,Seed_Beta", names(chest))
            assert(seen.kind == "seed_chest" and seen.source == chest and seen.first == "Alpha")
            rule:remove()
            rule:remove()
            chest.LootList = { objects[1], objects[2], objects[3] }
            open()
            assert(names(chest) == "Seed_Alpha,Seed_Beta,Seed_Gamma" and not rule.active)
        end,
    },

    {
        "rules run from the lowest priority, a failing rule is logged, and an unchanged offer is not written",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            local objects = three_seeds(stub)
            add_player_and_catalog(stub, objects)
            local chest, open = chest_with(stub, { objects[1], objects[2], objects[3] })
            local order = {}
            sg.offers.rule("seed_chest", function(offer)
                order[#order + 1] = "late"
                offer.items[1], offer.items[2] = offer.items[2], offer.items[1]
            end, { priority = 10 })
            sg.offers.rule("seed_chest", function()
                order[#order + 1] = "broken"
                error("no luck")
            end)
            sg.offers.rule("seed_chest", function(offer)
                order[#order + 1] = "early"
                table.remove(offer.items, 1)
            end, { priority = -5 })
            open()
            assert(table.concat(order, ",") == "early,broken,late", table.concat(order, ","))
            assert(names(chest) == "Seed_Gamma,Seed_Beta", names(chest))
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("seed_chest rule failed: .*no luck") ~= nil
            end
            assert(logged)

            stub.unload()
            local untouched = { objects[1], objects[2] }
            chest.LootList = untouched
            open()
            assert(chest.LootList == untouched)
        end,
    },

    {
        "an unknown kind and a missing function are errors at the call",
        function()
            local sg = require("sgmod")
            local ok, err = pcall(sg.offers.rule, "statue", function() end)
            assert(not ok and tostring(err):find('unknown kind "statue"; known kinds: seed_chest', 1, true), err)
            ok, err = pcall(sg.offers.rule, "seed_chest", nil)
            assert(not ok and tostring(err):find("fn must be a function", 1, true), err)
        end,
    },
}
