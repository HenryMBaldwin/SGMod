---@diagnostic disable: need-check-nil, param-type-mismatch, missing-fields

local function text(value)
    return {
        ToString = function()
            return value
        end,
    }
end

local function seed(stub)
    local object = stub.object("Seed_TemporaryHeals", "NG_ItemAsset", {
        ItemTag = { TagName = FName("Item.Seed.TemporaryHeals") },
        ItemName = text("Temporary Relief"),
        ItemDescription = text("Gain a healing charge."),
        PrayerTag = { TagName = FName("None") },
        ItemRarity = 1,
        Price = 100,
        GameplayEffect = "GE_Seed_TemporaryHeals_C",
    })
    return require("sgmod").content.items.describe(object)
end

local function weed(stub)
    local object = stub.object("Weed_StatSwiftness", "NG_ItemAsset", {
        ItemTag = { TagName = FName("Item.Weed.Swiftness") },
        ItemName = text("Dexterity"),
        GameplayEffect = "GE_Weed_StatSwiftness_C",
    })
    return require("sgmod").content.items.describe(object)
end

-- Constructs objects by copying the template's fields, the way a template construction does.
local function allow_construction(stub)
    stub.objects["/Engine/Transient"] = stub.object("Transient", "Package")
    local constructed = {}
    StaticConstructObject = function(class, outer, name, flags, internal, _, _, template)
        assert(class ~= nil and outer:IsValid())
        local fields = {}
        for key, value in pairs(template) do
            if type(value) ~= "function" then
                fields[key] = value
            end
        end
        local object = stub.object(name:ToString(), template:GetClass():GetFName():ToString(), fields)
        object.flags, object.internal = flags, internal
        stub.objects["/Engine/Transient." .. name:ToString()] = object
        constructed[#constructed + 1] = object
        return object
    end
    return constructed
end

-- An NG_AssetManager whose ItemMap is keyed by tag name.
local function asset_manager(stub)
    local entries = {}
    local item_map = {}
    function item_map:Find(key)
        return entries[key.TagName:ToString()]
    end
    function item_map:Add(key, value)
        entries[key.TagName:ToString()] = value
    end
    function item_map:Remove(key)
        entries[key.TagName:ToString()] = nil
    end
    local manager = stub.object("NG_AssetManager_0", "NG_AssetManager", { ItemMap = item_map })
    stub.instances.NG_AssetManager = { manager }
    return manager, entries
end

local function tag_library(stub, registered)
    local library = stub.object("Default__BlueprintGameplayTagLibrary", "BlueprintGameplayTagLibrary")
    function library:MatchesTag(tag, parent)
        return registered[tag.TagName:ToString()] == true and parent.TagName:ToString() == "Item.Seed"
    end
    stub.objects["/Script/GameplayTags.Default__BlueprintGameplayTagLibrary"] = library
end

local function with_container(item, names, parents)
    local tags, parent_tags = {}, {}
    for i, name in ipairs(names) do
        tags[i] = { TagName = FName(name) }
    end
    for i, name in ipairs(parents) do
        parent_tags[i] = { TagName = FName(name) }
    end
    item.object.ItemTagContainer = { GameplayTags = tags, ParentTags = parent_tags }
    return item
end

local function tag_file()
    local paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. paths.tags_directory .. "'")
    return paths.tags_directory .. "/SGMod_" .. (require("sgmod.mod").find_name() or "unknown") .. ".ini"
end

local function container_names(object)
    local names = {}
    for i, tag in ipairs(object.ItemTagContainer.GameplayTags) do
        names[i] = tag.TagName:ToString()
    end
    return table.concat(names, ",")
end

-- Makes the catalog ready with the given item objects: a player exists and GetItems returns them.
local function catalog_with(stub, objects)
    local library = stub.object("Default__NG_ItemBlueprintFunctionLibrary", "NG_ItemBlueprintFunctionLibrary")
    function library:GetItems()
        local wrapped = {}
        for i, object in ipairs(objects) do
            wrapped[i] = stub.param(object)
        end
        return wrapped
    end
    stub.objects["/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary"] = library
    local state = stub.object("BP_PlayerState_C_0", "BP_PlayerState_C")
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    stub.instances.PlayerController = { controller }
end

return {
    {
        "clone copies the source, applies the options and roots the object",
        function(stub)
            local constructed = allow_construction(stub)
            local sg = require("sgmod")
            local source, donor = seed(stub), weed(stub)
            local item, err = sg.register.clone(source, {
                id = "SwiftRelief",
                name = "Swift Relief",
                description = "Gain <Math>1</> Dexterity.",
                rarity = "legendary",
                price = 250,
                effect_from = donor,
            })
            assert(item, err)
            assert(#constructed == 1 and constructed[1].flags == 0x80)
            assert(item.object == constructed[1] and item.id == "SwiftRelief" and item.kind == "seed")
            assert(item.name == "Swift Relief" and item.description == "Gain <Math>1</> Dexterity.")
            assert(item.rarity == "legendary" and item.price == 250 and item.source == source)
            assert(item.object.GameplayEffect == "GE_Weed_StatSwiftness_C")
            assert(source.object.ItemRarity == 1 and source.object.GameplayEffect == "GE_Seed_TemporaryHeals_C")
            assert(item.object:GetFName():ToString():match("^SGMod_.+_SwiftRelief$"))
        end,
    },

    {
        "cloning the same id again reuses the object and reapplies the options",
        function(stub)
            local constructed = allow_construction(stub)
            local sg = require("sgmod")
            local source = seed(stub)
            local first = sg.register.clone(source, { id = "Relief", price = 10 })
            local second = sg.register.clone(source, { id = "Relief", price = 20 })
            assert(#constructed == 1 and first.object == second.object and second.price == 20)
        end,
    },

    {
        "bad options are errors at the call and a failed construction returns the reason",
        function(stub)
            allow_construction(stub)
            local sg = require("sgmod")
            local source = seed(stub)
            local cases = {
                { nil, { id = "A" }, "source must be an item" },
                { source, { id = "bad id" }, "options.id must be" },
                { source, { id = "A", rarity = "epic" }, "options.rarity must be" },
                { source, { id = "A", price = 1.5 }, "options.price must be an integer" },
                { source, { id = "A", name = 3 }, "options.name must be a string" },
                { source, { id = "A", effect_from = {} }, "options.effect_from must be an item" },
            }
            for _, case in ipairs(cases) do
                local ok, err = pcall(sg.register.clone, case[1], case[2])
                assert(not ok and tostring(err):match(case[3]), tostring(err))
            end
            StaticConstructObject = function()
                error("no memory")
            end
            local item, err = sg.register.clone(source, { id = "Broken" })
            assert(item == nil and err:match("could not clone TemporaryHeals as Broken: .*no memory"), err)
        end,
    },

    {
        "register adds the clone to the item map under its own tag and lists a new tag in the tag file",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local file = tag_file()
            os.remove(file)
            local sg = require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals", "Gameplay.Prayer.Tree" }, {
                "Item.Seed",
                "Item",
            })
            local item = sg.register.clone(source, { id = "SwiftRelief" })
            local ok, err = sg.register.item(item)
            assert(ok, err)
            local prefix = item.id:match("^(.+)_SwiftRelief$")
            assert(prefix and item.tag == "Item.Seed." .. item.id, item.tag)
            assert(entries[item.tag] == item.object)
            assert(item.object.ItemTag.TagName:ToString() == item.tag)
            assert(container_names(item.object) == item.tag .. ",Gameplay.Prayer.Tree")
            assert(container_names(source.object) == "Item.Seed.TemporaryHeals,Gameplay.Prayer.Tree")
            local contents = require("sgmod.core.util").read_file(file)
            assert(contents and contents:find('GameplayTagList=(Tag="' .. item.tag .. '"', 1, true), contents)
            assert(sg.register.item(item))
            local _, count = require("sgmod.core.util").read_file(file):gsub("GameplayTagList", "")
            assert(count == 1)
            stub.unload()
            assert(entries[item.tag] == nil)
        end,
    },

    {
        "a registered tag writes no tag file and a tag taken by another item is refused",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            local sg = require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
            local item = sg.register.clone(source, { id = "Known" })
            local file = tag_file()
            os.remove(file)
            local mod_prefix = (require("sgmod.mod").find_name() or "unknown"):gsub("[^%w_]", "_")
            tag_library(stub, { ["Item.Seed." .. mod_prefix .. "_Known"] = true })
            assert(sg.register.item(item))
            assert(require("sgmod.core.util").read_file(file) == nil)

            local other = sg.register.clone(source, { id = "Taken" })
            entries["Item.Seed." .. mod_prefix .. "_Taken"] = stub.object("Seed_Other", "NG_ItemAsset")
            local ok, err = sg.register.item(other)
            assert(not ok and err:match("another item already uses the tag"), err)
            local ok2, err2 = pcall(sg.register.item, source)
            assert(not ok2 and tostring(err2):match("item must come from sg.register.clone"), err2)
        end,
    },

    {
        "the loader registers a mod's content.json items under the manifest's name",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
            local effect = weed(stub)
            catalog_with(stub, { source.object, effect.object })
            local folder = SGMOD_ROOT .. "/RegisterFolder"
            os.execute('mkdir -p "' .. folder .. '"')
            local function write(name, contents)
                local file = assert(io.open(folder .. "/" .. name, "w"))
                file:write(contents)
                file:close()
            end
            write("manifest.json", '{ "name": "DataSeeds" }')
            write(
                "content.json",
                [[{ "items": [ { "id": "Swift", "from": "seed:TemporaryHeals",
                "name": "Swift Relief", "rarity": "legendary", "effect_from": "weed:Swiftness" } ] }]]
            )
            local sg = require("sgmod")
            local loaded = require("sgmod.loader").run({
                RegisterFolder = {
                    __files = { { __name = "manifest.json" }, { __name = "content.json" }, { __name = "enabled.txt" } },
                },
            })
            assert(#loaded == 1 and loaded[1].name == "DataSeeds" and loaded[1].data_only)
            local registered = sg.content.items.get("seed", "DataSeeds_Swift")
            assert(registered, "the item was not registered")
            assert(registered.tag == "Item.Seed.DataSeeds_Swift")
            assert(registered.name == "Swift Relief" and registered.rarity == "legendary")
            assert(entries[registered.tag] == registered.object)
            assert(registered.object.GameplayEffect == "GE_Weed_StatSwiftness_C")
            assert(registered.object:GetFName():ToString() == "SGMod_DataSeeds_Swift")
        end,
    },

    {
        "a reloaded mod reuses its clone and registers it again after unload removed it",
        function(stub)
            local constructed = allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local sg = require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
            local item = sg.register.clone(source, { id = "Reloaded" })
            assert(sg.register.item(item))
            local tag = item.tag
            local object = item.object
            stub.unload()
            assert(entries[tag] == nil)

            for module_name in pairs(package.loaded) do
                if module_name:match("^sgmod") then
                    package.loaded[module_name] = nil
                end
            end
            ModRef = stub.new_mod_ref()
            sg = require("sgmod")
            local again = sg.register.clone(source, { id = "Reloaded" })
            local ok, err = sg.register.item(again)
            assert(ok, err)
            assert(again.object == object and #constructed == 1)
            assert(again.tag == tag and entries[tag] == object)
            assert(container_names(object) == tag)
        end,
    },
}
