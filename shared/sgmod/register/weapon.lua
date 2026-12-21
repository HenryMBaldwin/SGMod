--- The weapon fields of a new item: whose model it has, its attacks and upgrades, and the numbers on its card.

local items = require("sgmod.content.items")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Weapon = {}

-- Each attack slot's field name and its property on the weapon asset, in the order the game lists them.
local SLOTS = {
    { "primary", "PrimaryAbility" },
    { "primary_sprinting", "PrimarySprintingAbility" },
    { "primary_falling", "PrimaryFallingAbility" },
    { "secondary", "SecondaryAbility" },
    { "utility", "UtilityAbility" },
    { "special", "SpecialAbility" },
    { "defensive", "DefensiveAbility" },
    { "block", "BlockAbility" },
}
-- The attribute a weapon effect adds to, and the asset's damage numbers the game shows for it.
local CARD_DAMAGE = {
    BasePhysicalDamage = "PhysicalDamage",
    BaseBlightDamage = "BlightDamage",
    BaseSoulDamage = "SoulDamage",
    BaseSanguineDamage = "SanguineDamage",
    BaseFireDamage = "FireDamage",
    BaseLightningDamage = "LightningDamage",
    BaseFatigueDamage = "FatigueDamage",
}
local ADD, ATTRIBUTE_BASED = 0, 1
local FIELDS = { model = true, attacks = true, upgrades = true }
for _, slot in ipairs(SLOTS) do
    FIELDS[slot[1]] = true
end

local function is_reference(value)
    return type(value) == "string" or (type(value) == "table" and value.object ~= nil)
end

local MODEL_FIELDS = { actor = true, stance = true, socket = true, translation = true, rotation = true, scale = true }

local function three_numbers(value)
    if type(value) ~= "table" or #value ~= 3 then
        return false
    end
    for _, number in ipairs(value) do
        if type(number) ~= "number" then
            return false
        end
    end
    return true
end

--- Whether a weapon's model is an actor of the mod's own with a stance, which sgmod builds an instance class for.
---@param model any
---@return boolean
function Weapon.is_own_model(model)
    return type(model) == "table" and model.object == nil
end

-- The problems with a model of the mod's own.
local function own_model_problems(model)
    local problems = {}
    for key in pairs(model) do
        if not MODEL_FIELDS[key] then
            problems[#problems + 1] = string.format("weapon model has the unknown field %q", tostring(key))
        end
    end
    if type(model.actor) ~= "string" or model.actor:sub(1, 1) ~= "/" then
        problems[#problems + 1] =
            'weapon model needs actor, a class path such as "/Game/Mods/MyMod/BP_Blade.BP_Blade_C"'
    end
    if type(model.stance) ~= "string" then
        problems[#problems + 1] = 'weapon model needs stance, a weapon such as "weapon:Warhammer"'
    end
    if model.socket ~= nil and type(model.socket) ~= "string" then
        problems[#problems + 1] = "weapon model socket must be a string"
    end
    for _, field in ipairs({ "translation", "rotation" }) do
        if model[field] ~= nil and not three_numbers(model[field]) then
            problems[#problems + 1] = string.format("weapon model %s must be three numbers", field)
        end
    end
    if model.scale ~= nil and type(model.scale) ~= "number" then
        problems[#problems + 1] = "weapon model scale must be a number"
    end
    return problems
end

--- The problems with the shape of an item's weapon fields.
---@param weapon any
---@return string[]
function Weapon.problems(weapon)
    if type(weapon) ~= "table" then
        return { "weapon must be an object" }
    end
    local problems = {}
    for key, value in pairs(weapon) do
        if not FIELDS[key] then
            problems[#problems + 1] = string.format("weapon has the unknown field %q", tostring(key))
        elseif key == "upgrades" then
            local list = type(value) == "table" and value.object == nil
            for _, upgrade in ipairs(list and value or {}) do
                list = list and is_reference(upgrade)
            end
            if not list then
                problems[#problems + 1] =
                    'weapon upgrades must be a list of items, such as "weapon_mastery:Mace.Primary.Finisher"'
            end
        elseif key == "model" and Weapon.is_own_model(value) then
            for _, problem in ipairs(own_model_problems(value)) do
                problems[#problems + 1] = problem
            end
        elseif not is_reference(value) then
            problems[#problems + 1] =
                string.format('weapon %s must be a weapon, such as "weapon:Warhammer", or a class path', key)
        end
    end
    return problems
end

-- The catalog item a reference names, or nil when it is a class path. Errors when the game has no such item.
local function item_of(reference, field)
    if type(reference) == "table" then
        return reference
    end
    if reference:sub(1, 1) == "/" then
        return nil
    end
    local kind, id = reference:match("^([%w_.]+):(.+)$")
    local item = kind and items.get(kind, id)
    if not item then
        error(string.format("weapon %s: the game has no item %s", field, reference))
    end
    return item
end

local function weapon_of(reference, field)
    local item = item_of(reference, field) --[[@as any]]
    if item and item.kind ~= "weapon" then
        error(string.format("weapon %s: %s is not a weapon", field, tostring(item.id)))
    end
    return item
end

local function class_at(path, field)
    local class = require("sgmod.assets").load(path)
    if not util.valid(class) then
        error(string.format("weapon %s: no class at %s", field, path))
    end
    return class
end

--- Gives a weapon asset the model, attacks and upgrades its weapon fields name.
--- A weapon is "weapon:<id>" or an item. `attacks` takes every attack and the upgrades of one weapon. A slot takes
--- that slot of a weapon, or an ability class by its path. `model` takes a weapon's, or an instance class by its path.
---@param object any An NG_TreeItemAsset.
---@param weapon table
function Weapon.apply(object, weapon)
    if weapon.attacks ~= nil then
        local source = weapon_of(weapon.attacks, "attacks")
        if not source then
            error("weapon attacks must be a weapon")
        end
        for _, slot in ipairs(SLOTS) do
            object[slot[2]] = source.object[slot[2]]
        end
        object.Upgrades = source.object.Upgrades
    end
    for _, slot in ipairs(SLOTS) do
        local field, property = slot[1], slot[2]
        if weapon[field] ~= nil then
            local source = weapon_of(weapon[field], field)
            object[property] = source and source.object[property] or class_at(weapon[field], field)
        end
    end
    if Weapon.is_own_model(weapon.model) then
        error("weapon model: an actor with a stance goes in content.json, where sgmod builds its instance class")
    end
    if weapon.model ~= nil then
        local source = weapon_of(weapon.model, "model")
        object.InstanceType = source and source.object.InstanceType or class_at(weapon.model, "model")
    end
    if weapon.upgrades ~= nil then
        local upgrades = {}
        for index, reference in ipairs(weapon.upgrades) do
            local upgrade = item_of(reference, "upgrades")
            if not upgrade then
                error("weapon upgrades: " .. tostring(reference) .. " is not an item")
            end
            upgrades[index] = upgrade.object
        end
        object.Upgrades = upgrades
    end
end

--- Sets the damage numbers on a weapon's card from what its gameplay effect adds: each flat number, and each
--- share of a stat.
---@param object any An NG_TreeItemAsset with its GameplayEffect set.
function Weapon.card(object)
    local effect = object.GameplayEffect
    if not util.valid(effect) then
        return
    end
    local numbers = {}
    for _, modifier in ipairs(util.list(effect:GetCDO().Modifiers)) do
        local property = CARD_DAMAGE[modifier.Attribute.AttributeName:ToString()]
        if property and modifier.ModifierOp == ADD then
            local entry = numbers[property] or { base = 0, shares = {} }
            numbers[property] = entry
            local magnitude = modifier.ModifierMagnitude
            if magnitude.MagnitudeCalculationType == ATTRIBUTE_BASED then
                local scaled = magnitude.AttributeBasedMagnitude
                local stat = scaled.BackingAttribute.AttributeToCapture.AttributeName:ToString()
                entry.shares[#entry.shares + 1] = { "Stats." .. stat, scaled.Coefficient.Value }
            else
                entry.base = entry.base + magnitude.ScalableFloatMagnitude.Value
            end
        end
    end
    for property, entry in pairs(numbers) do
        object[property] = { BaseValue = entry.base }
        for _, share in ipairs(entry.shares) do
            object[property].Scalars:Add(tags.struct(share[1]), share[2])
        end
    end
end

return Weapon
