local function content_file(text)
    local path = SGMOD_ROOT .. "/content_test.json"
    local file = assert(io.open(path, "w"))
    file:write(text)
    file:close()
    return path
end

local function read(text)
    return require("sgmod.register.from_file").read(content_file(text))
end

return {
    {
        "reads a valid file's item entries",
        function()
            local entries, err = read([[
{
  "items": [
    { "id": "Quickening", "from": "seed:HealStatBuff", "name": "Quickening",
      "description": "Gain 1 Dexterity.", "rarity": "rare", "price": 275, "effect_from": "weed:Swiftness" }
  ]
}]])
            assert(entries, err)
            assert(#entries == 1 and entries[1].id == "Quickening" and entries[1].price == 275)
        end,
    },

    {
        "lists every problem with the entry that has it",
        function()
            local entries, err = read([[
{
  "items": [
    { "id": "Bad Id", "from": "HealStatBuff", "rarity": "epic", "price": 2.5, "colour": "red" },
    { "id": "Twice", "from": "seed:A" },
    { "id": "Twice", "from": "spell:B", "effect_from": "Swiftness", "name": 3 }
  ],
  "extra": true
}]])
            assert(entries == nil)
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
        "names the file for a missing file, bad JSON and a missing items list",
        function()
            local missing = SGMOD_ROOT .. "/no_such_content.json"
            local _, err = require("sgmod.register.from_file").read(missing)
            assert(err == "could not read " .. missing, err)
            local _, json_err = read('{ "items": [ }')
            assert(json_err:match("content_test%.json: line 1: "), json_err)
            local _, shape_err = read("[]")
            assert(shape_err:match('expected an object with an "items" list'), shape_err)
        end,
    },

    {
        "items_from_file logs and returns the problems without registering",
        function(stub)
            local sg = require("sgmod")
            local ok, err = sg.register.items_from_file(content_file('{ "items": [ { "id": "x" } ] }'))
            assert(ok == false and err and err:match("from must be"), err)
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("from must be", 1, true) ~= nil
            end
            assert(logged)
            local bad = pcall(sg.register.items_from_file, 5)
            assert(not bad)
        end,
    },
}
