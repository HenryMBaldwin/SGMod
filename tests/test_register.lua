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
}
