---@diagnostic disable: need-check-nil, param-type-mismatch, missing-fields

local fixtures = require("game_fixtures")
local seed, attribute = fixtures.seed, fixtures.attribute

local function name_of(object)
    return object.ItemName:ToString()
end

local function printed(stub, text)
    for _, line in ipairs(stub.printed) do
        if line:find(text, 1, true) then
            return true
        end
    end
    return false
end

return {
    {
        "edit changes the item's fields and remove puts the originals back",
        function(stub)
            local sg = require("sgmod")
            local item, donor = seed(stub), attribute(stub)
            local handle = sg.register.edit(item, {
                name = "Lasting Relief",
                rarity = "legendary",
                price = 40,
                effect_from = donor,
                can_drop = false,
            })
            local object = item.object
            assert(name_of(object) == "Lasting Relief" and object.ItemRarity == 2 and object.Price == 40)
            assert(object.GameplayEffect == "GE_Weed_StatSwiftness_C" and object.bCanDrop == false)
            handle:remove()
            handle:remove()
            assert(name_of(object) == "Temporary Relief" and object.ItemRarity == 1 and object.Price == 100)
            assert(object.GameplayEffect == "GE_Seed_TemporaryHeals_C" and object.bCanDrop == nil)
        end,
    },

    {
        "the later edit wins a field, is named in the log, and removing it brings back the earlier one",
        function(stub)
            local edits = require("sgmod.register.edits")
            local item = seed(stub)
            local first = edits.add("ModA", item, { price = 10, name = "A's Relief" })
            local second = edits.add("ModB", item, { price = 20 })
            assert(item.object.Price == 20 and name_of(item.object) == "A's Relief")
            assert(printed(stub, "ModB's price for " .. tostring(item.id) .. " replaces ModA's"))
            second:remove()
            assert(item.object.Price == 10)
            first:remove()
            assert(item.object.Price == 100 and name_of(item.object) == "Temporary Relief")
        end,
    },

    {
        "removing the earlier edit keeps the later one",
        function(stub)
            local edits = require("sgmod.register.edits")
            local item = seed(stub)
            local first = edits.add("ModA", item, { price = 10 })
            local second = edits.add("ModB", item, { price = 20 })
            first:remove()
            assert(item.object.Price == 20)
            second:remove()
            assert(item.object.Price == 100)
        end,
    },

    {
        "unloading the mod undoes its edits",
        function(stub)
            local sg = require("sgmod")
            local item = seed(stub)
            sg.register.edit(item, { price = 5 })
            stub.unload()
            assert(item.object.Price == 100)
        end,
    },

    {
        "edit rejects bad arguments at the caller",
        function(stub)
            local sg = require("sgmod")
            local item = seed(stub)
            local cases = {
                { {}, { price = 1 }, "item must be an item" },
                { item, "price", "fields must be a table" },
                { item, { cost = 1 }, 'unknown field "cost"' },
                { item, { price = 1.5 }, "fields.price must be an integer" },
                { item, { rarity = "epic" }, "fields.rarity must be" },
                { item, { can_drop = "no" }, "fields.can_drop must be a boolean" },
                { item, { effect_from = "attribute:Swiftness" }, "fields.effect_from must be an item" },
            }
            for _, case in ipairs(cases) do
                local ok, err = pcall(function()
                    sg.register.edit(case[1], case[2])
                end)
                assert(not ok and err:find(case[3], 1, true), err)
                assert(err:find("test_edits.lua", 1, true), err)
            end
        end,
    },
}
