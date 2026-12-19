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
        "lists every problem with the entry that has it",
        function()
            local content, err = read([[
{
  "items": [
    { "id": "Bad Id", "from": "HealStatBuff", "rarity": "epic", "price": 2.5, "colour": "red" },
    { "id": "Twice", "from": "seed:A" },
    { "id": "Twice", "from": "spell:B", "effect_from": "Swiftness", "name": 3 }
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
}
