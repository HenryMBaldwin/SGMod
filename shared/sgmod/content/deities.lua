--- The generated prayer deities and their blessings from the live item catalog.

local arguments = require("sgmod.core.arguments")

local Deities = {}

---@class SG.Deity
---@field id string The tag's last part in lowercase, such as "matriarch" or "tree" (Magnolia).
---@field name string
---@field tag string Such as "Gameplay.Prayer.Matriarch".
---@field symbol string The deity's house symbol texture.
---@field blessing_icon string? The blessing icon texture. Nil when the game has none.

local DEITIES = require("sgmod.game.generated.deities")

local by_id, by_tag = {}, {}
for _, entry in ipairs(DEITIES) do
    by_id[entry.id] = entry
    by_tag[entry.tag] = entry
end

--- Every deity, in the order above.
---@return SG.Deity[]
function Deities.all()
    local result = {}
    for i, entry in ipairs(DEITIES) do
        result[i] = entry
    end
    return result
end

--- One deity by id, such as "matriarch", or nil.
---@param id string
---@return SG.Deity?
function Deities.by_id(id)
    arguments.check("sg.content.deities.by_id", "id", id, "string")
    return by_id[id]
end

--- One deity by its prayer tag, such as "Gameplay.Prayer.Matriarch", or nil.
---@param tag string
---@return SG.Deity?
function Deities.by_tag(tag)
    arguments.check("sg.content.deities.by_tag", "tag", tag, "string")
    return by_tag[tag]
end

--- The deity's blessings from the item catalog. Empty before the catalog is built, and for deities without blessings.
---@param id string
---@return SG.Item[]
function Deities.blessings(id)
    arguments.check("sg.content.deities.blessings", "id", id, "string")
    local entry = by_id[id]
    local result = {}
    if not entry then
        return result
    end
    for _, item in ipairs(require("sgmod.content.items").of_kind("blessing")) do
        if item.deity_tag == entry.tag then
            result[#result + 1] = item
        end
    end
    return result
end

return Deities
