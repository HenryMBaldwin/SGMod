--- The game's prayer deities and those mods add, with their blessings from the live item catalog.

local arguments = require("sgmod.core.arguments")

local Deities = {}

---@class SG.Deity
---@field id string The tag's last part in lowercase, such as "matriarch" or "tree" (Magnolia).
---@field name string
---@field tag string Such as "Gameplay.Prayer.Matriarch".
---@field symbol string The deity's house symbol texture. A mod's deity has that of the deity whose statue it uses.
---@field blessing_icon string? The texture the blessing choice screen shows. Nil when the game has none.
---@field mod string? The mod that added the deity. Nil for the game's own.

local DEITIES = require("sgmod.game.generated.deities")

local by_id, by_tag = {}, {}
for _, entry in ipairs(DEITIES) do
    by_id[entry.id] = entry
    by_tag[entry.tag] = entry
end

-- Mods' deities are kept in UE4SS's shared variables, which every mod's Lua state reads: the tags under INDEX, and
-- under RECORD .. tag the lines mod, id, name, symbol, blessing icon, then one "<kind>:<id>" for each blessing.
local INDEX = "sgmod.deities"
local RECORD = "sgmod.deity."

local function shared(name)
    -- UE4SS's Types.lua omits GetSharedVariable's name parameter.
    ---@diagnostic disable-next-line: redundant-parameter
    local value = ModRef:GetSharedVariable(name)
    return type(value) == "string" and value or nil
end

local function added_tags()
    local found = {}
    for tag in (shared(INDEX) or ""):gmatch("[^\n]+") do
        found[#found + 1] = tag
    end
    return found
end

-- A mod's deity by tag, with the blessings it offers under offers, or nil.
local function added(tag)
    local record = shared(RECORD .. tag)
    if not record then
        return nil
    end
    local lines = {}
    for line in (record .. "\n"):gmatch("([^\n]*)\n") do
        lines[#lines + 1] = line
    end
    local entry = { mod = lines[1], id = lines[2], name = lines[3], symbol = lines[4], tag = tag, offers = {} }
    entry.blessing_icon = lines[5] ~= "" and lines[5] or nil
    for index = 6, #lines do
        entry.offers[#entry.offers + 1] = lines[index]
    end
    return entry
end

--- Every deity: the game's, then those mods added.
---@return SG.Deity[]
function Deities.all()
    local result = {}
    for _, entry in ipairs(DEITIES) do
        result[#result + 1] = entry
    end
    for _, tag in ipairs(added_tags()) do
        result[#result + 1] = added(tag)
    end
    return result
end

--- Lists a deity a mod added, for every mod to see.
---@param entry SG.Deity
---@param offers string[] The blessings it offers, each as "<kind>:<id>".
function Deities.add(entry, offers)
    local lines = { entry.mod, entry.id, (entry.name:gsub("\n", " ")), entry.symbol, entry.blessing_icon or "" }
    for _, reference in ipairs(offers) do
        lines[#lines + 1] = reference
    end
    ModRef:SetSharedVariable(RECORD .. entry.tag, table.concat(lines, "\n"))
    local tags = added_tags()
    for _, tag in ipairs(tags) do
        if tag == entry.tag then
            return
        end
    end
    tags[#tags + 1] = entry.tag
    ModRef:SetSharedVariable(INDEX, table.concat(tags, "\n"))
end

--- Takes a deity a mod added out of the list.
---@param tag string
function Deities.remove(tag)
    local kept = {}
    for _, other in ipairs(added_tags()) do
        if other ~= tag then
            kept[#kept + 1] = other
        end
    end
    ModRef:SetSharedVariable(INDEX, table.concat(kept, "\n"))
    ModRef:SetSharedVariable(RECORD .. tag, nil)
end

--- One deity by id, such as "matriarch" or a mod's "MyMod_Storm", or nil.
---@param id string
---@return SG.Deity?
function Deities.by_id(id)
    arguments.check("sg.content.deities.by_id", "id", id, "string")
    if by_id[id] then
        return by_id[id]
    end
    for _, tag in ipairs(added_tags()) do
        local entry = added(tag)
        if entry and entry.id == id then
            return entry
        end
    end
    return nil
end

--- One deity by its prayer tag, such as "Gameplay.Prayer.Matriarch", or nil.
---@param tag string
---@return SG.Deity?
function Deities.by_tag(tag)
    arguments.check("sg.content.deities.by_tag", "tag", tag, "string")
    return by_tag[tag] or added(tag)
end

--- The deity's blessings from the item catalog: those with its tag for the game's deities, and those it was given
--- for a mod's. Empty before the catalog is built, and for deities without blessings.
---@param id string
---@return SG.Item[]
function Deities.blessings(id)
    arguments.check("sg.content.deities.blessings", "id", id, "string")
    local entry = Deities.by_id(id)
    local result = {}
    if not entry then
        return result
    end
    local items = require("sgmod.content.items")
    ---@diagnostic disable-next-line: undefined-field
    for _, reference in ipairs(entry.offers or {}) do
        local kind, item_id = reference:match("^([^:]+):(.+)$")
        result[#result + 1] = items.get(kind, item_id)
    end
    if entry.mod then
        return result
    end
    for _, item in ipairs(items.of_kind("blessing")) do
        if item.deity_tag == entry.tag then
            result[#result + 1] = item
        end
    end
    return result
end

return Deities
