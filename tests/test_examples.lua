---@diagnostic disable: need-check-nil, param-type-mismatch

local FromFile = require("sgmod.register.from_file")

local repo = arg and arg[0] and arg[0]:match("^(.*)/tests/run%.lua$") or "."

local function catalog()
    local known = {}
    for line in io.lines(repo .. "/gamedata/capture/item_catalog.tsv") do
        local kind, id = line:match("^([^\t]+)\t([^\t]+)\t")
        if kind then
            known[kind .. ":" .. id] = true
        end
    end
    return known
end

local function examples_with_content()
    local found = {}
    local listing = io.popen("ls '" .. repo .. "/examples'")
    for name in listing:lines() do
        local path = repo .. "/examples/" .. name .. "/content.json"
        local file = io.open(path)
        if file then
            file:close()
            found[#found + 1] = path
        end
    end
    listing:close()
    return found
end

return {
    {
        "every example's content.json reads cleanly and names items the game has",
        function()
            local known = catalog()
            local paths = examples_with_content()
            assert(#paths >= 2, "found " .. #paths .. " examples with content.json")
            for _, path in ipairs(paths) do
                local content = assert(FromFile.read(path))
                local references = {}
                for _, entry in ipairs(content.items) do
                    references[#references + 1] = entry.from
                    references[#references + 1] = entry.effect_from
                end
                for _, entry in ipairs(content.drops) do
                    references[#references + 1] = entry.item
                end
                for _, entry in ipairs(content.edits) do
                    references[#references + 1] = entry.item
                    references[#references + 1] = entry.effect_from
                end
                for _, reference in ipairs(references) do
                    assert(known[reference], path .. " names " .. reference .. ", which the game doesn't have")
                end
            end
        end,
    },
}
