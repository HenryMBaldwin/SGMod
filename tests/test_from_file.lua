local function content_file(text)
    local path = SGMOD_ROOT .. "/content_test.json"
    local file = assert(io.open(path, "w"))
    file:write(text)
    file:close()
    return path
end

local function read(text, sections)
    return require("sgmod.register.from_file").read(content_file(text), sections)
end

return {
    {
        "reads a valid file's item entries",
        function()
            local content, err = read([[
{
  "items": [
    { "id": "Quickening", "from": "seed:HealStatBuff", "name": "Quickening",
      "description": "Gain 1 Dexterity.", "rarity": "rare", "price": 275, "effect_from": "attribute:Swiftness" }
  ]
}]])
            assert(content, err)
            local entries = content.items
            assert(#entries == 1 and entries[1].id == "Quickening" and entries[1].price == 275)
            assert(#content.unlocks == 0 and #content.drops == 0)
        end,
    },

    {
        "reads an item with an asset and lists what such an item cannot have",
        function()
            local content, err = read([[
{ "items": [ { "id": "Ember", "kind": "seed", "asset": "/Game/Mods/SomeMod/Item_Ember.Item_Ember" } ] }]])
            assert(content, err)
            assert(content.items[1].asset == "/Game/Mods/SomeMod/Item_Ember.Item_Ember")
            local _, problems = read([[
{ "items": [
  { "id": "Both", "kind": "seed", "asset": "/Game/A.A", "from": "seed:HealStatBuff", "price": 3 },
  { "id": "NoKind", "asset": 4 },
  { "id": "Stray", "from": "seed:HealStatBuff", "kind": 4 }
] }]])
            for _, expected in ipairs({
                "items[1] (Both): give from or asset, not both",
                "items[1] (Both): price belongs in the asset when the item has one",
                "items[2] (NoKind): asset must be a string",
                'items[2] (NoKind): kind must be an item kind, such as "seed"',
                'items[3] (Stray): kind must be an item kind, such as "hat"',
            }) do
                assert(problems:find(expected, 1, true), expected .. "\n" .. problems)
            end
        end,
    },

    {
        "lists every problem with the entry that has it",
        function()
            local content, err = read([[
{
  "items": [
    { "id": "Bad Id", "from": "HealStatBuff", "rarity": "epic", "price": 2.5, "colour": "red" },
    { "id": "Twice", "from": "seed:A" },
    { "id": "Twice", "from": "spell:B", "effect_from": "Swiftness", "name": 3, "icon": 4 }
  ],
  "extra": true
}]])
            assert(content == nil)
            for _, expected in ipairs({
                'unknown field "extra"',
                "items[1] (Bad Id): id must be letters, digits and underscores",
                'items[1] (Bad Id): from must be "<kind>:<id>"',
                'items[1] (Bad Id): rarity must be "common", "rare" or "legendary"',
                "items[1] (Bad Id): price must be a whole number",
                'items[1] (Bad Id): unknown field "colour"',
                "items[3] (Twice): another item already has this id",
                'items[3] (Twice): from must be "<kind>:<id>"',
                'items[3] (Twice): effect_from must be "<kind>:<id>"',
                "items[3] (Twice): name must be a string",
                "items[3] (Twice): icon must be a string",
            }) do
                assert(err:find(expected, 1, true), expected .. "\n" .. err)
            end
            assert(not err:find("items[2]", 1, true), err)
        end,
    },

    {
        "names the file for a missing file, bad JSON and a list instead of an object",
        function()
            local missing = SGMOD_ROOT .. "/no_such_content.json"
            local _, err = require("sgmod.register.from_file").read(missing)
            assert(err == "could not read " .. missing, err)
            local _, json_err = read('{ "items": [ }')
            assert(json_err:match("content_test%.json: line 1: "), json_err)
            local _, shape_err = read("[1]")
            assert(shape_err:match("expected an object"), shape_err)
        end,
    },

    {
        "reads unlocks, drops and sections for mods it depends on",
        function()
            local content, err = read(
                [[
{
  "unlocks": ["ValiCirclet"],
  "drops": [
    { "enemy": "BP_BerserkerBoss", "chance": 0.1, "unlock": "ValiCirclet" },
    { "enemy_tag": "Character.Type.Elite", "chance": 0.05, "item": "relic:Lantern" }
  ],
  "SGCosmeticsFramework": { "cosmetics": [] }
}]],
                { SGCosmeticsFramework = true }
            )
            assert(content, err)
            assert(content.unlocks[1] == "ValiCirclet" and #content.drops == 2 and #content.items == 0)
        end,
    },

    {
        "lists problems with unlocks, drops and sections",
        function()
            local content, err = read([[
{
  "unlocks": ["Vali Circlet"],
  "drops": [
    { "chance": 2, "colour": "red" },
    { "enemy": "BP_Boss", "chance": 0.5, "item": "Lantern" }
  ],
  "SGCosmeticsFramework": {}
}]])
            assert(content == nil)
            for _, expected in ipairs({
                "unlocks[1]: must be an id of letters, digits and underscores",
                'drops[1]: unknown field "colour"',
                "drops[1]: needs enemy, enemy_tag or both",
                "drops[1]: chance must be a number from 0 to 1",
                "drops[1]: needs item, unlock or both",
                'drops[2]: item must be "<kind>:<id>"',
                'unknown field "SGCosmeticsFramework" (a section for another mod needs that mod in the manifest',
            }) do
                assert(err:find(expected, 1, true), expected .. "\n" .. err)
            end
        end,
    },

    {
        "reads edits and lists their problems",
        function()
            local content, err = read(
                [[
{ "edits": [ { "item": "seed:TemporaryHeals", "price": 40, "can_drop": false, "effect_from": "attribute:Swiftness" } ] }]]
            )
            assert(content, err)
            assert(#content.edits == 1 and content.edits[1].price == 40 and content.edits[1].can_drop == false)
            local _, problems = read([[
{ "edits": [ { "item": "TemporaryHeals", "cost": 1, "can_drop": "no", "price": 1.5, "icon": true } ] }]])
            for _, expected in ipairs({
                'edits[1]: item must be "<kind>:<id>"',
                'edits[1]: unknown field "cost"',
                "edits[1]: can_drop must be true or false",
                "edits[1]: price must be a whole number",
                "edits[1]: icon must be a string",
            }) do
                assert(problems:find(expected, 1, true), problems)
            end
        end,
    },

    {
        "edit applies each entry to the catalog's item and logs the ones it cannot find",
        function(stub)
            local fixtures = require("game_fixtures")
            local item, donor = fixtures.seed(stub), fixtures.attribute(stub)
            fixtures.catalog_with(stub, { item.object, donor.object })
            local applied = require("sgmod.register.from_file").edit("SomeMod", "content.json", {
                { item = "seed:" .. item.id, price = 40, effect_from = "attribute:" .. donor.id },
                { item = "seed:NoSuchSeed", price = 1 },
            })
            assert(applied == 1 and item.object.Price == 40)
            assert(item.object.GameplayEffect == "GE_Weed_StatSwiftness_C")
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("edit of seed:NoSuchSeed: no seed named NoSuchSeed", 1, true) ~= nil
            end
            assert(logged)
        end,
    },

    {
        "register logs each entry it cannot add",
        function(stub)
            local added = require("sgmod.register.from_file").register(
                "SomeMod",
                "content.json",
                { { id = "Lost", from = "seed:NoSuchSeed" } }
            )
            assert(added == 0)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("Lost: no seed named NoSuchSeed", 1, true) ~= nil
            end
            assert(logged)
        end,
    },

    {
        "register adds an item from an asset and logs an asset it cannot load",
        function(stub)
            local fixtures = require("game_fixtures")
            local _, entries = fixtures.asset_manager(stub)
            fixtures.tag_library(stub, { ["Item.Seed.SomeMod_Ember"] = true })
            local path = "/Game/Mods/SomeMod/Item_Ember.Item_Ember"
            stub.loadable[path] =
                fixtures.with_container(fixtures.seed(stub), { "Item.Seed.TemporaryHeals" }, {}).object
            local added = require("sgmod.register.from_file").register("SomeMod", "content.json", {
                { id = "Ember", kind = "seed", asset = path },
                { id = "Gone", kind = "seed", asset = "/Game/Mods/SomeMod/Item_Gone.Item_Gone" },
            })
            assert(added == 1, added)
            assert(entries["Item.Seed.SomeMod_Ember"] == stub.loadable[path])
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged
                    or line:find("Gone: no item asset at /Game/Mods/SomeMod/Item_Gone.Item_Gone", 1, true) ~= nil
            end
            assert(logged)
        end,
    },

    {
        "reads an item's effect and lists its problems",
        function()
            local content, err = read([[
{ "items": [
  { "id": "Gale", "kind": "seed", "effect": { "modifiers": [
    { "attribute": "CritChance", "add": 5 }, { "attribute": "MaxHealth", "multiply": 1.5 },
    { "attribute": "MaxEnergy", "add": [10, 25, 40] },
    { "attribute": "BasePhysicalDamage", "add": { "of": "Strength", "times": 0.6 } } ] } },
  { "id": "Own", "kind": "seed", "effect": "/Game/Mods/SomeMod/GE_Own.GE_Own_C" },
  { "id": "Grant", "kind": "seed", "effect": { "abilities": ["/Game/A/GA_Dash.GA_Dash_C"], "tags": ["Gameplay.Untargetable"] } }
] }]])
            assert(content, err)
            assert(content.items[1].effect.modifiers[2].multiply == 1.5)
            assert(content.items[1].effect.modifiers[3].add[2] == 25)
            local _, problems = read([[
{ "items": [
  { "id": "Empty", "kind": "seed", "effect": { "modifiers": [] } },
  { "id": "Two", "kind": "seed", "effect": { "modifiers": [ { "attribute": "CritChance", "add": 5, "multiply": 2 } ] } },
  { "id": "Nameless", "kind": "seed", "effect": { "modifiers": [ { "add": 5 } ] } },
  { "id": "NoLevels", "kind": "seed", "effect": { "modifiers": [ { "attribute": "CritChance", "add": [] } ] } },
  { "id": "Odd", "kind": "seed", "effect": { "abilities": [4], "grants": [] } },
  { "id": "Share", "kind": "seed", "effect": { "modifiers": [ { "attribute": "CritChance", "add": { "of": "Luck" } } ] } },
  { "id": "Hand", "kind": "seed", "weapon": { "model": "weapon:Warhammer" }, "relic": 4 },
  { "id": "Both", "from": "seed:HealStatBuff", "effect": "/Game/A.A_C", "effect_from": "attribute:Swiftness" },
  { "id": "Asset", "kind": "seed", "asset": "/Game/A.A", "effect": "/Game/A.A_C" }
] }]])
            for _, expected in ipairs({
                "items[1] (Empty): effect needs modifiers, abilities or tags",
                "items[2] (Two): effect modifier 1 needs one of add, multiply, multiply_compound, override, add_final",
                'items[3] (Nameless): effect modifier 1 needs an attribute, such as "CritChance"',
                "items[4] (NoLevels): effect modifier 1 needs one of add",
                'with a number, a list of numbers by level, or { "of": attribute, "times": number }',
                "items[5] (Odd): effect abilities must be a list of strings",
                'items[5] (Odd): effect has the unknown field "grants"',
                "items[6] (Share): effect modifier 1 needs one of add",
                "items[7] (Hand): weapon is for an item of kind weapon",
                'items[7] (Hand): relic must be "relic:<id>"',
                "items[8] (Both): give effect or effect_from, not both",
                "items[9] (Asset): effect belongs in the asset when the item has one",
            }) do
                assert(problems:find(expected, 1, true), expected .. "\n" .. problems)
            end
        end,
    },

    {
        "register logs an item whose effect has not been generated",
        function(stub)
            local added = require("sgmod.register.from_file").register("SomeMod", "content.json", {
                { id = "Lost", kind = "seed", effect = { modifiers = { { attribute = "CritChance", add = 5 } } } },
            })
            assert(added == 0, added)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("Lost: its effect has not been generated: run sgmod dev", 1, true) ~= nil
            end
            assert(logged)
        end,
    },

    {
        "register logs a weapon whose model has not been generated",
        function(stub)
            local model = { actor = "/Game/Mods/SomeMod/BP_Blade.BP_Blade_C", stance = "weapon:Warhammer" }
            local added = require("sgmod.register.from_file").register("SomeMod", "content.json", {
                { id = "Blade", kind = "weapon", weapon = { model = model } },
            })
            assert(added == 0, added)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("Blade: its model has not been generated: run sgmod dev", 1, true) ~= nil
            end
            assert(logged)
        end,
    },
}
