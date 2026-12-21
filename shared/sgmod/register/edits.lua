--- Changes to the game's own items, undone when the mod that made them unloads.

local arguments = require("sgmod.core.arguments")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Edits = {}

local RARITY_VALUES = { common = 0, rare = 1, legendary = 2 }
local FIELDS = {
    name = {
        property = "ItemName",
        value = function(text)
            return FText(text)
        end,
    },
    description = {
        property = "ItemDescription",
        value = function(text)
            return FText(text)
        end,
    },
    rarity = {
        property = "ItemRarity",
        value = function(rarity)
            return RARITY_VALUES[rarity]
        end,
    },
    price = {
        property = "Price",
        value = function(price)
            return price
        end,
    },
    effect_from = {
        property = "GameplayEffect",
        value = function(item)
            return item.object.GameplayEffect
        end,
    },
    icon = {
        property = "SoftItemIcon",
        value = function(path)
            return assert(require("sgmod.register.icon").reference(path))
        end,
    },
    can_drop = {
        property = "bCanDrop",
        value = function(can_drop)
            return can_drop
        end,
    },
    unlock = {
        property = "UnlockedTag",
        value = function(tag)
            return require("sgmod.core.tags").struct(tag)
        end,
        -- Kept as the tag's name: the struct read from the item is the one an edit overwrites.
        read = function(object)
            return object.UnlockedTag.TagName:ToString()
        end,
    },
}
local FIELD_ORDER = { "name", "description", "rarity", "price", "effect_from", "icon", "can_drop", "unlock" }
local SET_PREFIX = "set:"
local EFFECT_PREFIX = "effect:"
-- EGameplayEffectMagnitudeCalculation::ScalableFloat.
local SCALABLE_FLOAT = 0

-- The effect's modifiers that are plain numbers, as { name, magnitude } in the effect's order. A second modifier
-- of an attribute is named "<Attribute>#2".
local function effect_numbers(object)
    local numbers, seen = {}, {}
    local effect = util.safe(function()
        return object.GameplayEffect:GetCDO()
    end)
    if not util.valid(effect) then
        return numbers
    end
    for _, modifier in ipairs(util.list(effect.Modifiers)) do
        if modifier.ModifierMagnitude.MagnitudeCalculationType == SCALABLE_FLOAT then
            local attribute = modifier.Attribute.AttributeName:ToString()
            seen[attribute] = (seen[attribute] or 0) + 1
            local name = seen[attribute] == 1 and attribute or (attribute .. "#" .. seen[attribute])
            numbers[#numbers + 1] = { name = name, magnitude = modifier.ModifierMagnitude.ScalableFloatMagnitude }
        end
    end
    return numbers
end

local function effect_magnitude(object, name)
    for _, number in ipairs(effect_numbers(object)) do
        if number.name == name then
            return number.magnitude
        end
    end
    return nil
end

--- Why an edit's effect table does not fit the item, or nil when it does.
---@param item SG.Item
---@param effect any
---@return string? problem
function Edits.effect_problem(item, effect)
    if type(effect) ~= "table" then
        return "effect must map attribute names to numbers"
    end
    for name, number in pairs(effect) do
        if type(name) ~= "string" or type(number) ~= "number" then
            return "effect must map attribute names to numbers"
        end
        if not effect_magnitude(item.object, name) then
            local known = {}
            for index, each in ipairs(effect_numbers(item.object)) do
                known[index] = string.format("%s (%s)", each.name, tostring(each.magnitude.Value))
            end
            return string.format(
                "%s's effect has no number named %s; it has %s",
                tostring(item.id),
                name,
                #known > 0 and table.concat(known, ", ") or "none"
            )
        end
    end
    return nil
end

--- Reads the number at a property path of one or two names, such as "MaxFatigue" or "PhysicalDamage.BaseValue",
--- after writing value there if one is given.
---@param object any
---@param path string
---@param value number?
---@return any
function Edits.number_at(object, path, value)
    local outer, inner = path:match("^([%w_]+)%.([%w_]+)$")
    local target, key = object, path
    if outer then
        target, key = object[outer], inner
    end
    if value ~= nil then
        target[key] = value
    end
    return target[key]
end

-- The spec of a field: one of FIELDS, or a number from an edit's set or effect table, stored as "set:<path>" or
-- "effect:<name>".
local function spec_of(field)
    if FIELDS[field] then
        return FIELDS[field]
    end
    if field:sub(1, #EFFECT_PREFIX) == EFFECT_PREFIX then
        local name = field:sub(#EFFECT_PREFIX + 1)
        return {
            value = function(number)
                return number
            end,
            read = function(object)
                return effect_magnitude(object, name).Value
            end,
            write = function(object, number)
                effect_magnitude(object, name).Value = number
            end,
        }
    end
    local path = field:sub(#SET_PREFIX + 1)
    return {
        value = function(number)
            return number
        end,
        read = function(object)
            return Edits.number_at(object, path)
        end,
        write = function(object, number)
            Edits.number_at(object, path, number)
        end,
    }
end

local function write(object, spec, value)
    if spec.write then
        spec.write(object, value)
    else
        object[spec.property] = value
    end
end

-- FIELD_ORDER, then the given set fields in name order.
local function ordered(fields)
    local order, extra = { table.unpack(FIELD_ORDER) }, {}
    for field in pairs(fields) do
        if not FIELDS[field] then
            extra[#extra + 1] = field
        end
    end
    table.sort(extra)
    for _, field in ipairs(extra) do
        order[#order + 1] = field
    end
    return order
end

---@class SG.ItemEdit
---@field name string?
---@field description string? Supports the game's markup, such as <Math>1</>.
---@field rarity "common"|"rare"|"legendary"?
---@field price integer?
---@field effect_from SG.Item? An item whose gameplay effect this item applies instead of its own.
---@field can_drop boolean? false stops the game offering the item.
---@field unlock (string|false)? The unlock a player needs: the mod's unlock id or a full tag. false for none.
---@field set table<string, number>? Numbers of the item's asset by property, such as Strength or "PhysicalDamage.BaseValue".
---@field effect table<string, number>? Numbers of the item's gameplay effect by attribute, such as BasePhysicalDamage. Not with effect_from.
---@field icon string? A texture's full path, such as "/Game/Mods/MyMod/T_Icon.T_Icon", usually from the mod's pak.

---@class SG.EditHandle
---@field item SG.Item
---@field owner string
---@field fields SG.ItemEdit
---@field active boolean
local EditHandle = {}
EditHandle.__index = EditHandle

-- Item object address to { object, originals = field to { value }, edits = handles in the order they were made }.
local by_item = {}
local unload_added = false

local function apply(entry)
    local winners = {}
    for _, handle in ipairs(entry.edits) do
        for field in pairs(handle.fields) do
            winners[field] = handle
        end
    end
    local touched = {}
    for field in pairs(winners) do
        touched[field] = true
    end
    for field in pairs(entry.originals) do
        touched[field] = true
    end
    for _, field in ipairs(ordered(touched)) do
        local spec = spec_of(field)
        if winners[field] then
            write(entry.object, spec, spec.value(winners[field].fields[field]))
        elseif entry.originals[field] then
            local original = entry.originals[field].value
            write(entry.object, spec, spec.read and spec.value(original) or original)
            entry.originals[field] = nil
        end
    end
end

local function check(item, fields, level)
    local name = "sg.register.edit"
    if type(item) ~= "table" or item.object == nil then
        error(name .. ": item must be an item from sg.content.items", level)
    end
    arguments.check(name, "fields", fields, "table", false, level + 1)
    for key in pairs(fields) do
        if not FIELDS[key] and key ~= "set" and key ~= "effect" then
            error(string.format("%s: unknown field %q", name, tostring(key)), level)
        end
    end
    if fields.effect ~= nil then
        if fields.effect_from ~= nil then
            error(name .. ": pass effect or effect_from, not both", level)
        end
        local problem = Edits.effect_problem(item, fields.effect)
        if problem then
            error(name .. ": " .. problem, level)
        end
    end
    arguments.check(name, "fields.set", fields.set, "table", true, level + 1)
    for path, number in pairs(fields.set or {}) do
        if type(path) ~= "string" or type(number) ~= "number" then
            error(name .. ": fields.set must map property names to numbers", level)
        end
        local current = util.safe(function()
            return Edits.number_at(item.object, path)
        end)
        if type(current) ~= "number" then
            error(string.format("%s: %s has no number named %s", name, tostring(item.id), path), level)
        end
    end
    arguments.check(name, "fields.name", fields.name, "string", true, level + 1)
    arguments.check(name, "fields.description", fields.description, "string", true, level + 1)
    arguments.check(name, "fields.can_drop", fields.can_drop, "boolean", true, level + 1)
    arguments.check(name, "fields.icon", fields.icon, "string", true, level + 1)
    if fields.icon ~= nil then
        local _, icon_error = require("sgmod.register.icon").reference(fields.icon)
        if icon_error then
            error(name .. ": fields.icon: " .. icon_error, level)
        end
    end
    if fields.unlock ~= nil and not require("sgmod.unlocks").is_item_option(fields.unlock) then
        error(name .. ": fields.unlock must be an unlock's id or tag, or false for none", level)
    end
    if fields.rarity ~= nil and RARITY_VALUES[fields.rarity] == nil then
        error(name .. ': fields.rarity must be "common", "rare" or "legendary"', level)
    end
    if fields.price ~= nil and math.type(fields.price) ~= "integer" then
        error(name .. ": fields.price must be an integer", level)
    end
    if fields.effect_from ~= nil and (type(fields.effect_from) ~= "table" or fields.effect_from.object == nil) then
        error(name .. ": fields.effect_from must be an item from sg.content.items", level)
    end
end

--- Changes fields of one of the game's items until the handle is removed or the mod unloads.
--- When mods change the same field, the latest change wins, and removing it brings back the one before.
---@param item SG.Item
---@param fields SG.ItemEdit
---@return SG.EditHandle
function Edits.edit(item, fields)
    check(item, fields, 3)
    return Edits.add(require("sgmod.mod").find_name() or "unknown", item, fields)
end

--- Edits.edit for a named mod, with fields already checked.
---@param owner string
---@param item SG.Item
---@param fields SG.ItemEdit
---@return SG.EditHandle
function Edits.add(owner, item, fields)
    local key = util.address(item.object) or tostring(item.object)
    local entry = by_item[key]
    if not entry then
        entry = { object = item.object, originals = {}, edits = {} }
        by_item[key] = entry
    end
    if fields.set ~= nil or fields.effect ~= nil then
        fields = util.merge(fields, {})
        for path, number in pairs(fields.set or {}) do
            fields[SET_PREFIX .. path] = number
        end
        for attribute, number in pairs(fields.effect or {}) do
            fields[EFFECT_PREFIX .. attribute] = number
        end
        fields.set, fields.effect = nil, nil
    end
    for field in pairs(fields) do
        if not entry.originals[field] then
            local spec = spec_of(field)
            entry.originals[field] = { value = spec.read and spec.read(item.object) or item.object[spec.property] }
        end
        for _, earlier in ipairs(entry.edits) do
            if earlier.fields[field] ~= nil and earlier.owner ~= owner then
                log.core:warn("%s's %s for %s replaces %s's", owner, field, tostring(item.id), earlier.owner)
            end
        end
    end
    if fields.unlock ~= nil then
        fields = util.merge(fields, {})
        fields.unlock = require("sgmod.unlocks").item_tag(owner, fields.unlock)
    end
    local handle = setmetatable({ item = item, owner = owner, fields = fields, active = true }, EditHandle)
    entry.edits[#entry.edits + 1] = handle
    apply(entry)
    if not unload_added then
        unload_added = true
        require("sgmod.unload").add(function()
            for _, each in pairs(by_item) do
                for i = #each.edits, 1, -1 do
                    each.edits[i]:remove()
                end
            end
        end)
    end
    return handle
end

--- Undoes the edit. Safe to call more than once.
function EditHandle:remove()
    if not self.active then
        return
    end
    self.active = false
    local key = util.address(self.item.object) or tostring(self.item.object)
    local entry = by_item[key]
    if not entry then
        return
    end
    for i, handle in ipairs(entry.edits) do
        if handle == self then
            table.remove(entry.edits, i)
            break
        end
    end
    apply(entry)
    if #entry.edits == 0 then
        by_item[key] = nil
    end
end

return Edits
