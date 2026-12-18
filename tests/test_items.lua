---@diagnostic disable: need-check-nil, param-type-mismatch

local LIBRARY = "/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary"

local function tag(name)
    return { TagName = FName(name) }
end

local function text(value)
    return {
        ToString = function()
            return value
        end,
    }
end

local function item(stub, asset_name, class_name, fields)
    local object = stub.object(asset_name, class_name, fields)
    local folder = class_name == "NG_TreeItemAsset" and "Trees" or "Items"
    function object:GetFullName()
        return class_name .. " /Game/GameplayAbilitySystem/" .. folder .. "/" .. asset_name .. "." .. asset_name
    end
    return object
end

local function sample_items(stub)
    return {
        seed = item(stub, "Seed_KillHeal", "NG_ItemAsset", {
            ItemTag = tag("Item.Seed.KillHeal"),
            ItemName = text("Blessed Seedling"),
            ItemDescription = text("On kill:\tGrow a flower"),
            PrayerTag = tag("Gameplay.Prayer.Matriarch"),
            ItemRarity = 2,
            Price = 300,
        }),
        blessing = item(stub, "Blessing_Old", "NG_ItemAsset", {
            ItemTag = tag("Item.blessing.Old"),
            ItemName = text("Old Blessing"),
            PrayerTag = tag("None"),
            ItemRarity = 0,
            Price = 0,
        }),
        upgrade = item(stub, "Upgrade_Mace_Charge", "NG_ItemAsset", {
            ItemTag = tag("Item.AbilityUpgrade.Mace.Special2.ChargeAoe"),
            ItemName = text("Special: Focused Strength"),
            PrayerTag = tag("None"),
            ItemRarity = 1,
        }),
        weapon = item(stub, "Tree_Mace", "NG_TreeItemAsset", {
            ItemTag = tag("Item.Tree.Mace"),
            ItemName = text("Mace"),
        }),
        untagged = item(stub, "Item_NoTag", "NG_ItemAsset", { ItemTag = tag("None"), ItemName = text("") }),
    }
end

local function expose(stub, objects, options)
    options = options or {}
    local library = stub.object("Default__NG_ItemBlueprintFunctionLibrary", "NG_ItemBlueprintFunctionLibrary")
    library.calls = 0
    function library:GetItems(instigator, _, _, can_drop_only, ignore_requirements)
        self.calls = self.calls + 1
        assert(instigator:IsValid() and can_drop_only == false and ignore_requirements == true)
        if options.fail_first and self.calls == 1 then
            error("boom")
        end
        local wrapped = {}
        for i, object in ipairs(objects) do
            wrapped[i] = stub.param(object)
        end
        return wrapped
    end
    stub.objects[LIBRARY] = library
    return library
end

-- An NG_AssetManager whose ItemMap holds the given items, keyed by tag name.
local function item_pool(stub, objects)
    local item_map = {}
    function item_map:Find(key)
        for _, object in ipairs(objects) do
            if object.ItemTag and object.ItemTag.TagName:ToString() == key.TagName:ToString() then
                return object
            end
        end
        return nil
    end
    stub.instances.NG_AssetManager = { stub.object("NG_AssetManager_0", "NG_AssetManager", { ItemMap = item_map }) }
end

local function add_player(stub, equipped)
    local state = stub.object("BP_PlayerState_C_0", "BP_PlayerState_C")
    function state:GetEquippedItems()
        local wrapped = {}
        for i, object in ipairs(equipped or {}) do
            wrapped[i] = stub.param(object)
        end
        return wrapped
    end
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    stub.instances.PlayerController = { controller }
end

local function list_of(objects)
    local list = {}
    for _, key in ipairs({ "seed", "blessing", "upgrade", "weapon", "untagged" }) do
        list[#list + 1] = objects[key]
    end
    return list
end

return {
    {
        "the catalog is empty before the player exists and is built once it does",
        function(stub)
            local items = require("sgmod").content.items
            local library = expose(stub, list_of(sample_items(stub)))
            assert(not items.ready() and #items.all() == 0 and items.get("seed", "KillHeal") == nil)
            assert(library.calls == 0)
            add_player(stub)
            assert(items.ready() and #items.all() == 5)
            items.all()
            assert(library.calls == 1)
        end,
    },

    {
        "a lookup miss rescans the game's items at most once per frame and finds items added since",
        function(stub)
            local items = require("sgmod").content.items
            local objects = list_of(sample_items(stub))
            local library = expose(stub, objects)
            item_pool(stub, objects)
            add_player(stub)
            assert(items.ready() and library.calls == 1)
            stub.advance_frames(1)
            assert(items.get("seed", "Late") == nil and library.calls == 2)
            assert(items.get("seed", "Late") == nil and library.calls == 2)
            local late = stub.object("Seed_Late", "NG_ItemAsset", {
                ItemTag = { TagName = FName("Item.Seed.Late") },
                ItemName = FText("Late Seed"),
            })
            objects[#objects + 1] = late
            assert(items.get("seed", "Late") == nil)
            stub.advance_frames(1)
            local entry = items.get("seed", "Late")
            assert(entry and entry.name == "Late Seed" and items.from_object(late) == entry)
            assert(#items.all() == 6 and library.calls == 3)
        end,
    },

    {
        "an item another mod registered leaves the catalog once it leaves the game's item pool",
        function(stub)
            local items = require("sgmod").content.items
            local objects = list_of(sample_items(stub))
            expose(stub, objects)
            item_pool(stub, objects)
            add_player(stub)
            assert(items.ready())
            local late = stub.object("Seed_Late", "NG_ItemAsset", { ItemTag = { TagName = FName("Item.Seed.Late") } })
            objects[#objects + 1] = late
            stub.advance_frames(1)
            assert(items.get("seed", "Late"))
            table.remove(objects)
            assert(items.get("seed", "Late") == nil and items.from_object(late) == nil)
            stub.advance_frames(1)
            assert(#items.all() == 5 and #items.of_kind("seed") == 1)
            assert(items.get("seed", "KillHeal"), "base game items are never checked against the pool")
        end,
    },

    {
        "entries carry kind, id, names, rarity and path, with None read as nil",
        function(stub)
            local items = require("sgmod").content.items
            expose(stub, list_of(sample_items(stub)))
            add_player(stub)

            local seed = items.get("seed", "KillHeal")
            assert(seed.kind == "seed" and seed.tag == "Item.Seed.KillHeal" and seed.name == "Blessed Seedling")
            assert(seed.deity_tag == "Gameplay.Prayer.Matriarch" and seed.deity == "matriarch")
            assert(seed.rarity == "legendary" and seed.price == 300)
            assert(seed.path == "/Game/GameplayAbilitySystem/Items/Seed_KillHeal.Seed_KillHeal")

            local blessing = items.by_tag("Item.blessing.Old")
            assert(blessing.kind == "blessing" and blessing.rarity == "common")
            assert(blessing.deity_tag == nil and blessing.deity == nil)

            local upgrade = items.get("ability_upgrade", "Mace.Special2.ChargeAoe")
            assert(upgrade and upgrade.rarity == "rare")

            local weapon = items.get("weapon", "Mace")
            assert(weapon and weapon.rarity == nil and weapon.price == nil)

            local untagged = items.get("unknown", "Item_NoTag")
            assert(untagged and untagged.tag == nil and untagged.name == nil)

            assert(#items.of_kind("seed") == 1 and #items.of_kind("weapon") == 1 and #items.of_kind("curse") == 0)
            assert(items.by_path(seed.path) == seed)
        end,
    },

    {
        "from_object accepts objects and parameter wrappers, and equipped_items skips unknown items",
        function(stub)
            local sg = require("sgmod")
            local objects = sample_items(stub)
            expose(stub, list_of(objects))
            local stranger = stub.object("Seed_Unknown", "NG_ItemAsset")
            add_player(stub, { objects.seed, stranger, objects.weapon })

            assert(sg.content.items.from_object(objects.seed).id == "KillHeal")
            assert(sg.content.items.from_object(stub.param(objects.weapon)).kind == "weapon")
            assert(sg.content.items.from_object(stranger) == nil)

            local equipped = sg.player.equipped_items()
            assert(#equipped == 2 and equipped[1].id == "KillHeal" and equipped[2].id == "Mace")
        end,
    },

    {
        "lists handed out are copies",
        function(stub)
            local items = require("sgmod").content.items
            expose(stub, list_of(sample_items(stub)))
            add_player(stub)
            local all = items.all()
            table.remove(all)
            local seeds = items.of_kind("seed")
            seeds[1] = nil
            assert(#items.all() == 5 and #items.of_kind("seed") == 1)
        end,
    },

    {
        "a failed build is logged once and retried on the next lookup",
        function(stub)
            local items = require("sgmod").content.items
            expose(stub, list_of(sample_items(stub)), { fail_first = true })
            add_player(stub)
            assert(#items.all() == 0)
            local warned = false
            for _, line in ipairs(stub.printed) do
                warned = warned or line:match("item catalog: GetItems raised") ~= nil
            end
            assert(warned)
            assert(#items.all() == 5)
        end,
    },

    {
        "dump writes one TSV row per item with tabs in text replaced",
        function(stub)
            local items = require("sgmod").content.items
            local util = require("sgmod.core.util")
            expose(stub, list_of(sample_items(stub)))
            local path = SGMOD_ROOT .. "/catalog_test.tsv"
            assert(items.dump(path) == nil)
            add_player(stub)
            assert(items.dump(path) == path)
            local contents = util.read_file(path)
            local rows = 0
            for _ in contents:gmatch("\n") do
                rows = rows + 1
            end
            assert(rows == 6)
            assert(
                contents:match(
                    "seed\tKillHeal\tItem%.Seed%.KillHeal\tBlessed Seedling\tmatriarch\tGameplay%.Prayer%.Matriarch\tlegendary\t300\t"
                )
            )
            local seed_row = assert(contents:match("(seed\tKillHeal[^\n]+)"))
            local columns = 1
            for _ in seed_row:gmatch("\t") do
                columns = columns + 1
            end
            assert(columns == 9)
        end,
    },

    {
        "lookups check their arguments",
        function()
            local items = require("sgmod").content.items
            for _, call in ipairs({
                function()
                    items.of_kind(1)
                end,
                function()
                    items.get("seed", nil)
                end,
                function()
                    items.by_tag(false)
                end,
                function()
                    items.by_path({})
                end,
                function()
                    items.dump(5)
                end,
            }) do
                local ok, err = pcall(call)
                assert(not ok and tostring(err):match("must be a"), tostring(err))
            end
        end,
    },
}
