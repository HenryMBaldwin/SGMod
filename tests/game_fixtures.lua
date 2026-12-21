--- Mock game objects for tests: items, the asset manager, the tag library and the item catalog.

local Fixtures = {}

local function text(value)
    return {
        ToString = function()
            return value
        end,
    }
end

function Fixtures.seed(stub)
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

function Fixtures.attribute(stub)
    local object = stub.object("Weed_StatSwiftness", "NG_ItemAsset", {
        ItemTag = { TagName = FName("Item.Weed.Swiftness") },
        ItemName = text("Dexterity"),
        GameplayEffect = "GE_Weed_StatSwiftness_C",
    })
    return require("sgmod").content.items.describe(object)
end

-- Constructs objects by copying the template's fields, the way a template construction does.
function Fixtures.allow_construction(stub)
    stub.objects["/Engine/Transient"] = stub.object("Transient", "Package")
    local constructed = {}
    StaticConstructObject = function(class, outer, name, flags, internal, _, _, template)
        assert(class ~= nil and outer:IsValid())
        local fields = { ItemTagContainer = { GameplayTags = {}, ParentTags = {} } }
        for key, value in pairs(template or {}) do
            if type(value) ~= "function" then
                fields[key] = value
            end
        end
        local class_name = template and template:GetClass():GetFName():ToString() or "NG_ItemAsset"
        local object = stub.object(name:ToString(), class_name, fields)
        object.flags, object.internal = flags, internal
        stub.objects["/Engine/Transient." .. name:ToString()] = object
        constructed[#constructed + 1] = object
        return object
    end
    return constructed
end

-- An NG_AssetManager whose ItemMap is keyed by tag name; also returns its entries and the tags in the order added.
function Fixtures.asset_manager(stub)
    local entries, added = {}, {}
    local item_map = {}
    function item_map:Find(key)
        return entries[key.TagName:ToString()]
    end
    function item_map:Add(key, value)
        entries[key.TagName:ToString()] = value
        table.insert(added, key.TagName:ToString())
    end
    function item_map:Remove(key)
        entries[key.TagName:ToString()] = nil
    end
    local manager = stub.object("NG_AssetManager_0", "NG_AssetManager", { ItemMap = item_map })
    stub.instances.NG_AssetManager = { manager }
    return manager, entries, added
end

function Fixtures.tag_library(stub, registered)
    local library = stub.object("Default__BlueprintGameplayTagLibrary", "BlueprintGameplayTagLibrary")
    function library:MatchesTag(tag, parent)
        return registered[tag.TagName:ToString()] == true and parent.TagName:ToString() == "Item.Seed"
    end
    stub.objects["/Script/GameplayTags.Default__BlueprintGameplayTagLibrary"] = library
end

function Fixtures.with_container(item, names, parents)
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

-- Makes the catalog ready with the given item objects: a player exists and GetItems returns them.
function Fixtures.catalog_with(stub, objects)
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

return Fixtures
