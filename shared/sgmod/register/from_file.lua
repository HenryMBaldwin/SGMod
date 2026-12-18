--- New items declared in a mod's content.json.

local game_paths = require("sgmod.game.paths")
local json = require("sgmod.core.json")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local FromFile = {}

local RARITIES = { common = true, rare = true, legendary = true }
local ITEM_FIELDS = {
    id = true,
    from = true,
    name = true,
    description = true,
    rarity = true,
    price = true,
    effect_from = true,
}

local function item_reference(value)
    if type(value) ~= "string" then
        return nil
    end
    local kind, id = value:match("^([%w_]+):(.+)$")
    if kind and game_paths.item_families[kind] then
        return { kind = kind, id = id }
    end
    return nil
end

local function check_entry(entry, label, problems)
    local function problem(format, ...)
        problems[#problems + 1] = label .. ": " .. string.format(format, ...)
    end
    if type(entry) ~= "table" then
        problem("must be an object")
        return
    end
    for key in pairs(entry) do
        if not ITEM_FIELDS[key] then
            problem("unknown field %q", tostring(key))
        end
    end
    if type(entry.id) ~= "string" or not entry.id:match("^[%w_]+$") then
        problem("id must be letters, digits and underscores")
    end
    if not item_reference(entry.from) then
        problem('from must be "<kind>:<id>", such as "seed:HealStatBuff"')
    end
    if entry.effect_from ~= nil and not item_reference(entry.effect_from) then
        problem('effect_from must be "<kind>:<id>", such as "weed:Swiftness"')
    end
    for _, field in ipairs({ "name", "description" }) do
        if entry[field] ~= nil and type(entry[field]) ~= "string" then
            problem("%s must be a string", field)
        end
    end
    if entry.rarity ~= nil and not RARITIES[entry.rarity] then
        problem('rarity must be "common", "rare" or "legendary"')
    end
    if entry.price ~= nil and math.type(entry.price) ~= "integer" then
        problem("price must be a whole number")
    end
end

--- Reads and checks a content file, returning its item entries or every problem found.
---@param path string
---@return table[]? entries
---@return string? err
function FromFile.read(path)
    local text = util.read_file(path)
    if not text then
        return nil, "could not read " .. path
    end
    local document, decode_error = json.decode(text)
    if decode_error then
        return nil, path .. ": " .. decode_error
    end
    if type(document) ~= "table" or type(document.items) ~= "table" then
        return nil, path .. ': expected an object with an "items" list'
    end
    local problems = {}
    for key in pairs(document) do
        if key ~= "items" then
            problems[#problems + 1] = string.format("unknown field %q", tostring(key))
        end
    end
    local seen = {}
    for index, entry in ipairs(document.items) do
        local label = string.format("items[%d]", index)
        if type(entry) == "table" and type(entry.id) == "string" then
            label = label .. " (" .. entry.id .. ")"
            if seen[entry.id] then
                problems[#problems + 1] = label .. ": another item already has this id"
            end
            seen[entry.id] = true
        end
        check_entry(entry, label, problems)
    end
    if #problems > 0 then
        return nil, path .. ":\n  " .. table.concat(problems, "\n  ")
    end
    return document.items
end

-- The catalog item a checked "<kind>:<id>" reference names, or nil and the reference's description.
local function find_item(reference)
    local kind, id = reference:match("^([%w_]+):(.+)$")
    local item = require("sgmod.content.items").get(kind, id)
    return item, string.format("no %s named %s", kind, id)
end

local function register_entry(entry, path)
    local source, missing = find_item(entry.from)
    if not source then
        return false, string.format("%s: %s: %s in this game version", path, entry.id, missing)
    end
    local effect_from
    if entry.effect_from then
        local effect_missing
        effect_from, effect_missing = find_item(entry.effect_from)
        if not effect_from then
            return false, string.format("%s: %s: effect_from: %s", path, entry.id, effect_missing)
        end
    end
    local clone, clone_error = require("sgmod.register.clone").item(source, {
        id = entry.id,
        name = entry.name,
        description = entry.description,
        rarity = entry.rarity,
        price = entry.price,
        effect_from = effect_from,
    })
    if not clone then
        return false, string.format("%s: %s: %s", path, entry.id, clone_error)
    end
    local ok, register_error = require("sgmod.register.items").item(clone)
    if not ok then
        return false, string.format("%s: %s: %s", path, entry.id, register_error)
    end
    return true
end

--- Adds the items in a content file to the game once the catalog is ready.
--- Checks the whole file first, and returns every problem without adding anything if it finds any.
---@param path string? Defaults to content.json in the calling mod's folder.
---@return boolean ok
---@return string? err
function FromFile.items(path)
    if path ~= nil and type(path) ~= "string" then
        error("sg.register.items_from_file: path must be a string", 2)
    end
    if path == nil then
        local mod_name = require("sgmod.mod").find_name()
        if not mod_name then
            error("sg.register.items_from_file: could not find the mod's folder; pass the file's path", 2)
        end
        path = require("sgmod.core.paths").for_mod(mod_name).root .. "/content.json"
    end
    local entries, err = FromFile.read(path)
    if not entries then
        log.core:error("%s", err)
        return false, err
    end
    require("sgmod.events").on("catalog_ready", function()
        for _, entry in ipairs(entries) do
            local ok, register_error = register_entry(entry, path)
            if not ok then
                log.core:error("%s", register_error)
            end
        end
    end)
    return true
end

return FromFile
