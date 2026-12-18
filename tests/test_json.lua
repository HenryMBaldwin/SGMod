local function json()
    return require("sgmod.core.json")
end

return {
    {
        "decodes objects, arrays, strings, numbers and literals",
        function()
            local value = assert(json().decode([[
{
  "items": [{ "id": "A", "price": 275, "scale": 1.5, "on": true, "off": false, "gone": null }],
  "empty": {}, "none": []
}]]))
            local item = value.items[1]
            assert(item.id == "A" and item.on == true and item.off == false and item.gone == nil)
            assert(math.type(item.price) == "integer" and item.price == 275)
            assert(item.scale == 1.5)
            assert(next(value.empty) == nil and #value.none == 0)
        end,
    },

    {
        "decodes string escapes, including surrogate pairs",
        function()
            local value = assert(json().decode([["a\"b\\c\/d\n\u00e9\ud83d\ude00"]]))
            assert(value == 'a"b\\c/d\né😀', value)
        end,
    },

    {
        "reports the line of a syntax error",
        function()
            local value, err = json().decode('{\n  "a": 1\n  "b": 2\n}')
            assert(value == nil)
            assert(err == 'line 3: expected "," or "}"', err)
        end,
    },

    {
        "rejects trailing text, bad literals and unterminated strings",
        function()
            for _, text in ipairs({ "{} x", "tru", '"open', "[1,]", "-", "" }) do
                local value, err = json().decode(text)
                assert(value == nil and type(err) == "string", text)
            end
        end,
    },
}
