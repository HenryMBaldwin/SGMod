---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field, missing-fields, assign-type-mismatch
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
    local chest = stub.object("BP_SeedChoice_C_0", "BP_SeedChoice_C", { LootList = objects, NumberOfItems = #objects })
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
        "a seed chest shows as many seeds as count, and a raised count has the game roll a longer list",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            local objects = three_seeds(stub)
            add_player_and_catalog(stub, objects)
            local chest, open = chest_with(stub, { objects[1], objects[2], objects[3] })
            chest.FathersFavor = true
            local rolls = 0
            function chest:GenerateLootList()
                rolls = rolls + 1
                assert(self.FathersFavor == false)
                local list = {}
                for index = 1, self.NumberOfItems do
                    list[index] = objects[(index - 1) % 3 + 1]
                end
                self.LootList = list
            end

            local lower = sg.offers.rule("seed_chest", function(offer)
                offer.count = 2
            end)
            open()
            assert(chest.NumberOfItems == 2 and #chest.LootList == 3 and rolls == 0)
            lower:remove()

            chest.NumberOfItems = 3
            local runs = 0
            local raise = sg.offers.rule("seed_chest", function(offer)
                runs = runs + 1
                offer.count = offer.count + 2
            end)
            open()
            assert(chest.NumberOfItems == 5 and #chest.LootList == 5, chest.NumberOfItems .. " " .. #chest.LootList)
            assert(rolls == 1 and runs == 2 and chest.FathersFavor == true)
            raise:remove()

            chest.NumberOfItems, chest.LootList = 3, { objects[1], objects[2], objects[3] }
            local first = sg.offers.rule("seed_chest", function(offer)
                offer.count = offer.count - 2
            end)
            local second = sg.offers.rule("seed_chest", function(offer)
                offer.count = offer.count - 2
            end)
            open()
            assert(chest.NumberOfItems == 1, chest.NumberOfItems)
            first:remove()
            second:remove()

            chest.NumberOfItems = 3
            sg.offers.rule("seed_chest", function(offer)
                offer.count = 2.5
            end)
            open()
            assert(chest.NumberOfItems == 3)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("seed_chest offer was left as the game made it: .*count must be") ~= nil
            end
            assert(logged)
        end,
    },

    {
        "a rule sets how many seeds a chest lets the player take, and a new roll starts from the chest's own numbers",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            local objects = three_seeds(stub)
            add_player_and_catalog(stub, objects)
            local chest, open = chest_with(stub, { objects[1], objects[2], objects[3] })
            local function tags()
                local list = {}
                for index, name in ipairs(chest.Tags or {}) do
                    list[index] = name:ToString()
                end
                return table.concat(list, ",")
            end
            chest.Tags = { FName("Lit") }
            local seen, seen_count, upgrades
            sg.offers.rule("seed_chest", function(offer)
                seen, seen_count, upgrades = offer.picks, offer.count, offer.upgrades
                offer.picks = offer.picks + 2
                offer.count = offer.count - 1
            end)

            open()
            assert(seen == 1 and tags() == "Lit" and chest.NumberOfItems == 2, tags())
            local warned = false
            for _, line in ipairs(stub.printed) do
                warned = warned
                    or line:find("a seed chest gives one pick: SGMod's SGModSeedChest_P is not installed") ~= nil
            end
            assert(warned, table.concat(stub.printed, "\n"))

            local folder = require("sgmod.core.paths").library_paks_directory
            os.execute("mkdir -p '" .. folder .. "'")
            require("sgmod.core.util").write_file(folder .. "/SGModSeedChest_P.utoc", "copy")
            stub.advance_frames(1)
            assert(chest.NumberOfItems == 3)
            open()
            assert(seen == 1 and tags() == "Lit,SGMod.PickAgain,SGMod.PickAgain", tags())

            -- The chest's own code swaps one tag for the other at each pick.
            chest.Tags = { FName("Lit"), FName("SGMod.PickAgain"), FName("SGMod.Picked") }
            stub.advance_frames(1)
            open()
            assert(seen == 1 and tags() == "Lit,SGMod.Picked,SGMod.PickAgain", tags())
            assert(seen_count == 2 and chest.NumberOfItems == 1)
            assert(upgrades == false)
            chest.UpgradesOnly = true
            stub.advance_frames(1)
            open()
            assert(upgrades == true)
        end,
    },

    {
        "a deity limit keeps a chest's seeds of those deities and draws the rest again by the game's roll",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            local function seed_of(name, deity)
                return stub.object("Seed_" .. name, "NG_ItemAsset", {
                    ItemTag = { TagName = FName("Item.Seed." .. name) },
                    PrayerTag = { TagName = FName("Gameplay.Prayer." .. deity) },
                })
            end
            local kept, dropped = seed_of("Alpha", "Tree"), seed_of("Beta", "Dream")
            local draws = { seed_of("Gamma", "Dream"), seed_of("Alpha2", "Tree"), seed_of("Delta", "Tree") }
            add_player_and_catalog(stub, { kept, dropped, draws[1], draws[2], draws[3] })
            local ignored_at_draw = {}
            local library = stub.objects[LIBRARY]
            function library:GetRandomItem(_, family, ignore, can_drop_only, by_rarity)
                assert(family.GameplayTags[1].TagName:ToString() == "Item.Seed" and can_drop_only and by_rarity)
                ignored_at_draw[#ignored_at_draw + 1] = #ignore.GameplayTags
                return stub.param(table.remove(draws, 1))
            end
            local owned = seed_of("Owned", "Tree")
            local state = stub.object("BP_PlayerState_C_9", "BP_PlayerState_C")
            function state:GetEquippedItems()
                return { stub.param(owned) }
            end
            local chest, open = chest_with(stub, { kept, dropped })
            chest.PlayerStateRef = state
            chest["Item Type Tag"] = { TagName = FName("Item.Seed") }
            chest.Tags = {}
            local seen_player
            sg.offers.rule("seed_chest", function(offer)
                seen_player = offer.player
                offer.deities = { { tag = "Gameplay.Prayer.Tree" } }
            end)
            open()
            assert(seen_player == state)
            assert(names(chest) == "Seed_Alpha,Seed_Alpha2", names(chest))
            assert(ignored_at_draw[1] == 3 and ignored_at_draw[2] == 3, table.concat(ignored_at_draw, ","))
            local limit
            for _, name in ipairs(chest.Tags) do
                limit = limit or name:ToString():match("^SGMod%.Deity%.(.+)$")
            end
            assert(limit == "Gameplay.Prayer.Tree", tostring(limit))
        end,
    },

    {
        "a rule with has runs only for a player who has the item",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            add_player_and_catalog(stub, {})
            local blessing =
                stub.object("Blessing", "NG_ItemAsset", { ItemTag = { TagName = FName("Item.Blessing.Indecisive") } })
            local function player(equipped)
                local state = stub.object("BP_PlayerState_C_9", "BP_PlayerState_C")
                function state:GetEquippedItems()
                    local wrapped = {}
                    for index, object in ipairs(equipped) do
                        wrapped[index] = stub.param(object)
                    end
                    return wrapped
                end
                return state
            end
            local runs = 0
            sg.offers.rule("seed_chest", function()
                runs = runs + 1
            end, { has = { tag = "Item.Blessing.Indecisive" } })
            for _, equipped in ipairs({ {}, { blessing } }) do
                local chest, open = chest_with(stub, three_seeds(stub))
                chest.PlayerStateRef = player(equipped)
                chest.Tags = {}
                open()
            end
            assert(runs == 1, runs)
            local ok, err = pcall(sg.offers.rule, "seed_chest", function() end, { has = 4 })
            assert(not ok and tostring(err):find("options.has must be an item", 1, true), tostring(err))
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
            assert(
                not ok
                    and tostring(err):find(
                        'unknown kind "statue"; known kinds: blessing_choices, prayer_statues, seed_chest',
                        1,
                        true
                    ),
                err
            )
            ok, err = pcall(sg.offers.rule, "seed_chest", nil)
            assert(not ok and tostring(err):find("fn must be a function", 1, true), err)
        end,
    },

    {
        "a prayer_statues rule trims the deity pool and the number of statues as the set is created",
        function(stub)
            local sg = require("sgmod")
            add_player_and_catalog(stub, {})
            local function group_with(deity_names)
                local pool = {}
                for index, name in ipairs(deity_names) do
                    pool[index] = { TagName = FName("Gameplay.Prayer." .. name) }
                end
                return stub.object("BP_Prayer_Statue_Group_C_0", "BP_Prayer_Statue_Group_C", {
                    PrayerTags = pool,
                    DisableSecondStatue = false,
                })
            end
            local function pool_of(group)
                local found = {}
                for index, tag in ipairs(group.PrayerTags) do
                    found[index] = tag.TagName:ToString():match("[^.]+$")
                end
                return table.concat(found, ",")
            end
            local seen
            local rule = sg.offers.rule("prayer_statues", function(offer)
                seen = { count = offer.count, first = offer.items[1].name, total = #offer.items }
                table.remove(offer.items)
                offer.count = 1
            end)
            local group = group_with({ "Tree", "Dream", "Heretic" })
            stub.construct(paths.classes.statue_group, group)
            assert(pool_of(group) == "Tree,Dream,Heretic" and group.DisableSecondStatue == true)
            local pinned = group.OverrideTag_Statue1.TagName:ToString()
            assert(pinned == "Gameplay.Prayer.Tree" or pinned == "Gameplay.Prayer.Dream", pinned)
            assert(group.OverrideTag_Statue2 == nil)
            assert(seen.count == 2 and seen.total == 3 and type(seen.first) == "string")

            rule:remove()
            local pair_rule = sg.offers.rule("prayer_statues", function(offer)
                table.remove(offer.items, 1)
            end)
            local pair = group_with({ "Tree", "Dream", "Heretic" })
            stub.construct(paths.classes.statue_group, pair)
            local first, second =
                pair.OverrideTag_Statue1.TagName:ToString(), pair.OverrideTag_Statue2.TagName:ToString()
            assert(first ~= second and not (first .. second):find("Tree", 1, true), first .. " " .. second)
            assert(pair.DisableSecondStatue == false)
            pair_rule:remove()

            local single_rule = sg.offers.rule("prayer_statues", function(offer)
                offer.items = { offer.items[3] }
            end)
            local single = group_with({ "Tree", "Dream", "Heretic" })
            stub.construct(paths.classes.statue_group, single)
            assert(single.OverrideTag_Statue1.TagName:ToString() == "Gameplay.Prayer.Heretic")
            assert(single.OverrideTag_Statue2 == nil and single.DisableSecondStatue == true)
            single_rule:remove()

            local count_rule = sg.offers.rule("prayer_statues", function(offer)
                offer.count = 1
            end)
            local counted = group_with({ "Tree", "Dream" })
            stub.construct(paths.classes.statue_group, counted)
            assert(counted.OverrideTag_Statue1 == nil and counted.DisableSecondStatue == true)
            count_rule:remove()

            sg.offers.rule("prayer_statues", function(offer)
                offer.count = 3
            end)
            local kept = group_with({ "Tree", "Dream" })
            stub.construct(paths.classes.statue_group, kept)
            assert(pool_of(kept) == "Tree,Dream" and kept.DisableSecondStatue == false)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged
                    or line:find("prayer_statues offer was left as the game made it: .*count must be 1 or 2") ~= nil
            end
            assert(logged)
        end,
    },

    {
        "a shop rule changes the stock after the shop's last roll, with each entry's level and cost",
        function(stub)
            enable_blueprint_hooks(stub)
            local sg = require("sgmod")
            local objects = three_seeds(stub)
            objects[3].Price = 80
            add_player_and_catalog(stub, objects)
            local shop = stub.object("BP_Shop_C_0", "BP_Shop_C", {
                Items = {
                    { Item = objects[1], Level = 1, Cost = 90 },
                    { Item = objects[2], Level = 2, Cost = 40 },
                },
            })
            local function roll(family)
                stub.call_hook(
                    paths.functions.generate_shop_items,
                    nil,
                    stub.param(shop),
                    stub.param({ TagName = FName(family) })
                )
            end
            local function stock()
                local lines = {}
                for index, sold in ipairs(shop.Items) do
                    lines[index] = string.format("%s %d %d", sold.Item:GetFName():ToString(), sold.Level, sold.Cost)
                end
                return table.concat(lines, ", ")
            end
            local seen
            local rule = sg.offers.rule("shop", function(offer)
                seen = #offer.items .. " " .. offer.items[1].item.id .. " " .. offer.items[2].cost
                offer.items[1].cost = offer.items[1].cost // 2
                table.remove(offer.items, 2)
                offer.items[#offer.items + 1] = sg.content.items.get("seed", "Gamma")
                offer.items[#offer.items + 1] =
                    { item = assert(sg.content.items.get("seed", "Beta")), level = 3, cost = 5 }
            end)

            roll("Item.Seed")
            assert(seen == nil and stock() == "Seed_Alpha 1 90, Seed_Beta 2 40", stock())
            roll("Item.Utility")
            assert(seen == "2 Alpha 40", seen)
            assert(stock() == "Seed_Alpha 1 45, Seed_Gamma 1 80, Seed_Beta 3 5", stock())

            rule:remove()
            sg.offers.rule("shop", function(offer)
                offer.items[1].cost = 1.5
            end)
            roll("Item.Utility")
            assert(stock() == "Seed_Alpha 1 45, Seed_Gamma 1 80, Seed_Beta 3 5", stock())
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("entry 1 needs a whole level and cost", 1, true) ~= nil
            end
            assert(logged, table.concat(stub.printed, "\n"))
        end,
    },
}
