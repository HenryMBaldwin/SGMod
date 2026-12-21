---@diagnostic disable: need-check-nil, param-type-mismatch, missing-fields, undefined-field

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

local ICON = "/Game/Mods/Test/T_Icon.T_Icon"

-- A texture at ICON and a system library that turns objects into soft references.
local function icon_textures(stub)
    stub.loadable[ICON] = stub.object("T_Icon", "Texture2D")
    stub.loadable["/Game/Mods/Test/SM_Hat.SM_Hat"] = stub.object("SM_Hat", "StaticMesh")
    stub.objects["/Script/Engine.Default__KismetSystemLibrary"] =
        stub.object("Default__KismetSystemLibrary", "KismetSystemLibrary", {
            Conv_ObjectToSoftObjectReference = function(_, object)
                return { soft = object:GetFName():ToString() }
            end,
        })
end

return {
    {
        "edit sets an item's icon from a texture path and remove puts the original back",
        function(stub)
            local sg = require("sgmod")
            icon_textures(stub)
            local item = seed(stub)
            item.object.SoftItemIcon = "original icon"
            local handle = sg.register.edit(item, { icon = ICON })
            assert(item.object.SoftItemIcon.soft == "T_Icon")
            handle:remove()
            assert(item.object.SoftItemIcon == "original icon")
            local ok, err = pcall(sg.register.edit, item, { icon = "/Game/Mods/Test/T_Missing.T_Missing" })
            assert(not ok and err:find("no texture at /Game/Mods/Test/T_Missing", 1, true), err)
            ok, err = pcall(sg.register.edit, item, { icon = "/Game/Mods/Test/SM_Hat.SM_Hat" })
            assert(not ok and err:find("is a StaticMesh, not a texture", 1, true), err)
        end,
    },
    {
        "a clone takes its icon from a texture path",
        function(stub)
            require("sgmod")
            icon_textures(stub)
            fixtures.allow_construction(stub)
            local clone = assert(require("sgmod.register.clone").item(seed(stub), { id = "Iconic", icon = ICON }))
            assert(clone.object.SoftItemIcon.soft == "T_Icon")
            local missing, err = require("sgmod.register.clone").item(
                seed(stub),
                { id = "Missing", icon = "/Game/Mods/Test/T_Gone.T_Gone" }
            )
            assert(missing == nil and err:find("no texture at", 1, true), err)
        end,
    },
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

    {
        "an edit's unlock changes what the item needs and removing it restores the game's",
        function(stub)
            local sg = require("sgmod")
            local item = seed(stub)
            item.object.UnlockedTag = { TagName = FName("Progression.Item.TemporaryHeals") }
            local function unlock()
                return item.object.UnlockedTag.TagName:ToString()
            end
            local open = sg.register.edit(item, { unlock = false })
            assert(unlock() == "None")
            local own = sg.register.edit(item, { unlock = "Crown" })
            assert(unlock():match("^Progression%.Mod%..+%.Crown$"), unlock())
            own:remove()
            assert(unlock() == "None")
            open:remove()
            assert(unlock() == "Progression.Item.TemporaryHeals")
            ---@diagnostic disable-next-line: assign-type-mismatch
            local ok, err = pcall(sg.register.edit, item, { unlock = 3 })
            assert(not ok and tostring(err):find("fields.unlock must be an unlock's id or tag", 1, true), err)
        end,
    },

    {
        "an edit's effect changes the plain numbers of the item's gameplay effect, and removing it restores them",
        function(stub)
            local sg = require("sgmod")
            local item = seed(stub)
            local function modifier(attribute_name, value, calculation)
                return {
                    Attribute = { AttributeName = FName(attribute_name) },
                    ModifierMagnitude = {
                        MagnitudeCalculationType = calculation or 0,
                        ScalableFloatMagnitude = { Value = value },
                    },
                }
            end
            local modifiers = {
                modifier("BasePhysicalDamage", 12),
                modifier("BasePhysicalDamage", 0, 1),
                modifier("BasePhysicalDamage", 3),
                modifier("BaseFatigueDamage", 150),
            }
            local effect = stub.object("Default__GE_Seed_C", "GE_Seed_C", { Modifiers = modifiers })
            item.object.GameplayEffect = {
                GetCDO = function()
                    return effect
                end,
            }
            local function numbers()
                local values = {}
                for index, each in ipairs(modifiers) do
                    values[index] = each.ModifierMagnitude.ScalableFloatMagnitude.Value
                end
                return table.concat(values, ",")
            end
            local first = sg.register.edit(item, { effect = { BasePhysicalDamage = 20, ["BasePhysicalDamage#2"] = 5 } })
            assert(numbers() == "20,0,5,150", numbers())
            local second = sg.register.edit(item, { effect = { BasePhysicalDamage = 30, BaseFatigueDamage = 100 } })
            assert(numbers() == "30,0,5,100", numbers())
            second:remove()
            assert(numbers() == "20,0,5,150", numbers())
            first:remove()
            assert(numbers() == "12,0,3,150", numbers())
            for _, case in ipairs({
                {
                    { effect = { Reach = 3 } },
                    "TemporaryHeals's effect has no number named Reach; it has BasePhysicalDamage (12), "
                        .. "BasePhysicalDamage#2 (3), BaseFatigueDamage (150)",
                },
                { { effect = { BasePhysicalDamage = "more" } }, "effect must map attribute names to numbers" },
                { { effect = { BasePhysicalDamage = 1 }, effect_from = item }, "pass effect or effect_from, not both" },
            }) do
                local ok, err = pcall(sg.register.edit, item, case[1])
                assert(not ok and tostring(err):find(case[2], 1, true), tostring(err))
            end
            assert(numbers() == "12,0,3,150", numbers())
        end,
    },

    {
        "an edit's set changes numbers of the item's asset, in a struct too, and removing it restores them",
        function(stub)
            local sg = require("sgmod")
            local item = seed(stub)
            item.object.Strength = 8
            item.object.PhysicalDamage = { BaseValue = 30.0 }
            local first = sg.register.edit(item, { set = { Strength = 12, ["PhysicalDamage.BaseValue"] = 45 } })
            assert(item.object.Strength == 12 and item.object.PhysicalDamage.BaseValue == 45)
            local second = sg.register.edit(item, { price = 5, set = { Strength = 20 } })
            assert(item.object.Strength == 20 and item.object.Price == 5)
            second:remove()
            assert(item.object.Strength == 12 and item.object.Price == 100)
            first:remove()
            assert(item.object.Strength == 8 and item.object.PhysicalDamage.BaseValue == 30.0)
            for _, case in ipairs({
                { { set = { Wingspan = 3 } }, "TemporaryHeals has no number named Wingspan" },
                { { set = { ItemName = 3 } }, "TemporaryHeals has no number named ItemName" },
                { { set = { Strength = "lots" } }, "fields.set must map property names to numbers" },
            }) do
                local ok, err = pcall(sg.register.edit, item, case[1])
                assert(not ok and tostring(err):find(case[2], 1, true), tostring(err))
            end
            assert(item.object.Strength == 8)
        end,
    },
}
