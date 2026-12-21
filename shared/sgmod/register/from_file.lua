--- What a mod declares in its content.json: new items, edits to the game's items and enemies, unlocks and drops.

local game_paths = require("sgmod.game.paths")
local json = require("sgmod.core.json")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local FromFile = {}

local RARITIES = { common = true, rare = true, legendary = true }
local DROP_FIELDS = { enemy = true, enemy_tag = true, chance = true, item = true, unlock = true, message = true }
local EDIT_FIELDS = {
    item = true,
    name = true,
    description = true,
    rarity = true,
    price = true,
    effect_from = true,
    can_drop = true,
    icon = true,
    unlock = true,
    set = true,
    effect = true,
}
local ITEM_FIELDS = {
    id = true,
    from = true,
    asset = true,
    kind = true,
    name = true,
    description = true,
    rarity = true,
    price = true,
    effect_from = true,
    effect = true,
    icon = true,
    deity = true,
    unlock = true,
    set = true,
    flavor = true,
    weapon = true,
    relic = true,
    passive = true,
}
local OPERATIONS = { "add", "multiply", "multiply_compound", "override", "add_final" }

-- Whether value is a modifier's number, a list with a number for each level, or a share of an attribute.
local function magnitude(value)
    if type(value) == "number" then
        return true
    end
    if type(value) == "table" and value.of ~= nil then
        local fields = 0
        for _ in pairs(value) do
            fields = fields + 1
        end
        return type(value.of) == "string" and type(value.times) == "number" and fields == 2
    end
    if type(value) ~= "table" or #value == 0 then
        return false
    end
    for _, number in ipairs(value) do
        if type(number) ~= "number" then
            return false
        end
    end
    return true
end

local EFFECT_FIELDS = { modifiers = true, abilities = true, tags = true }

-- The problems with an item's effect: a class path, or modifiers, abilities and tags to generate one from.
local function effect_problems(effect)
    if type(effect) == "string" then
        return {}
    end
    if type(effect) ~= "table" then
        return { "effect must be a gameplay effect class's path or an object" }
    end
    local problems = {}
    local parts = 0
    for key, list in pairs(effect) do
        if not EFFECT_FIELDS[key] then
            problems[#problems + 1] = string.format("effect has the unknown field %q", tostring(key))
        elseif type(list) ~= "table" then
            problems[#problems + 1] = string.format("effect %s must be a list", key)
        else
            parts = parts + #list
            for _, entry in ipairs(list) do
                if key ~= "modifiers" and type(entry) ~= "string" then
                    problems[#problems + 1] = string.format("effect %s must be a list of strings", key)
                    break
                end
            end
        end
    end
    if parts == 0 then
        problems[#problems + 1] = "effect needs modifiers, abilities or tags"
    end
    local modifiers = type(effect.modifiers) == "table" and effect.modifiers or {}
    for index, modifier in ipairs(modifiers) do
        local label = string.format("effect modifier %d", index)
        if type(modifier) ~= "table" or type(modifier.attribute) ~= "string" then
            problems[#problems + 1] = label .. ' needs an attribute, such as "CritChance"'
        else
            local operations, fields = 0, 0
            for _ in pairs(modifier) do
                fields = fields + 1
            end
            for _, operation in ipairs(OPERATIONS) do
                if magnitude(modifier[operation]) then
                    operations = operations + 1
                end
            end
            if operations ~= 1 or fields ~= 2 then
                problems[#problems + 1] = label
                    .. " needs one of "
                    .. table.concat(OPERATIONS, ", ")
                    .. ' with a number, a list of numbers by level, or { "of": attribute, "times": number }'
            end
        end
    end
    return problems
end

local function item_reference(value)
    if type(value) ~= "string" then
        return nil
    end
    local kind, id = value:match("^([%w_.]+):(.+)$")
    if kind and (game_paths.item_families[kind] or kind:find(".", 1, true)) then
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
    if entry.unlock ~= nil and not require("sgmod.unlocks").is_item_option(entry.unlock) then
        problem("unlock must be an unlock's id or tag, or false for none")
    end
    if entry.asset ~= nil then
        if entry.from ~= nil then
            problem("give from or asset, not both")
        end
        if type(entry.asset) ~= "string" then
            problem("asset must be a string")
        end
        if type(entry.kind) ~= "string" then
            problem('kind must be an item kind, such as "seed"')
        end
        for _, field in ipairs({
            "name",
            "description",
            "rarity",
            "price",
            "effect_from",
            "effect",
            "icon",
            "deity",
            "set",
            "flavor",
            "weapon",
            "relic",
            "passive",
        }) do
            if entry[field] ~= nil then
                problem("%s belongs in the asset when the item has one", field)
            end
        end
        return
    end
    if entry.kind ~= nil and type(entry.kind) ~= "string" then
        problem('kind must be an item kind, such as "hat"')
    end
    if entry.from == nil and entry.kind ~= nil then
        if entry.set ~= nil and type(entry.set) ~= "table" then
            problem("set must be an object")
        end
    elseif not item_reference(entry.from) then
        problem('from must be "<kind>:<id>", such as "seed:HealStatBuff"')
    end
    if entry.effect_from ~= nil and not item_reference(entry.effect_from) then
        problem('effect_from must be "<kind>:<id>", such as "attribute:Swiftness"')
    end
    if entry.effect ~= nil then
        if entry.effect_from ~= nil then
            problem("give effect or effect_from, not both")
        end
        for _, effect_problem in ipairs(effect_problems(entry.effect)) do
            problem("%s", effect_problem)
        end
    end
    if entry.weapon ~= nil then
        local from_kind = type(entry.from) == "string" and entry.from:match("^([%w_.]+):")
        if (entry.kind or from_kind) ~= "weapon" then
            problem("weapon is for an item of kind weapon")
        end
        for _, weapon_problem in ipairs(require("sgmod.register.weapon").problems(entry.weapon)) do
            problem("%s", weapon_problem)
        end
    end
    if entry.relic ~= nil and not item_reference(entry.relic) then
        problem('relic must be "relic:<id>", such as "relic:Windform"')
    end
    for _, field in ipairs({ "name", "description", "flavor", "passive", "icon", "deity" }) do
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

local function check_drop(entry, label, problems)
    local function problem(format, ...)
        problems[#problems + 1] = label .. ": " .. string.format(format, ...)
    end
    if type(entry) ~= "table" then
        problem("must be an object")
        return
    end
    for key in pairs(entry) do
        if not DROP_FIELDS[key] then
            problem("unknown field %q", tostring(key))
        end
    end
    for _, field in ipairs({ "enemy", "enemy_tag", "unlock", "message" }) do
        if entry[field] ~= nil and type(entry[field]) ~= "string" then
            problem("%s must be a string", field)
        end
    end
    if entry.enemy == nil and entry.enemy_tag == nil then
        problem("needs enemy, enemy_tag or both")
    end
    if type(entry.chance) ~= "number" or entry.chance < 0 or entry.chance > 1 then
        problem("chance must be a number from 0 to 1")
    end
    if entry.item == nil and entry.unlock == nil then
        problem("needs item, unlock or both")
    end
    if entry.message ~= nil and entry.unlock == nil then
        problem("message needs unlock")
    end
    if entry.item ~= nil and not item_reference(entry.item) then
        problem('item must be "<kind>:<id>", such as "relic:Lantern"')
    end
end

local function check_list(document, field, check, problems)
    local list = document[field]
    if list == nil then
        return
    end
    if type(list) ~= "table" then
        problems[#problems + 1] = field .. " must be a list"
        return
    end
    for index, entry in ipairs(list) do
        check(entry, string.format("%s[%d]", field, index), problems)
    end
end

local function check_curse(entry, label, problems)
    if type(entry) ~= "table" then
        problems[#problems + 1] = label .. ": must be an object"
        return
    end
    for key in pairs(entry) do
        if key ~= "asset" then
            problems[#problems + 1] = string.format("%s: unknown field %q", label, tostring(key))
        end
    end
    if type(entry.asset) ~= "string" or entry.asset == "" then
        problems[#problems + 1] = label
            .. ': asset must be a curse asset\'s path, such as "/Game/Mods/MyMod/CA_Frost.CA_Frost"'
    end
end

local ENCOUNTER_FIELDS = { id = true, room = true, actor = true, weight = true }

local function check_encounter(entry, label, problems)
    local function problem(format, ...)
        problems[#problems + 1] = label .. ": " .. string.format(format, ...)
    end
    if type(entry) ~= "table" then
        problem("must be an object")
        return
    end
    for key in pairs(entry) do
        if not ENCOUNTER_FIELDS[key] then
            problem("unknown field %q", tostring(key))
        end
    end
    if type(entry.id) ~= "string" or not entry.id:match("^[%w_]+$") then
        problem("id must be letters, digits and underscores")
    end
    for _, field in ipairs({ "room", "actor" }) do
        if entry[field] ~= nil and type(entry[field]) ~= "string" then
            problem("%s must be a string", field)
        end
    end
    if entry.room == nil and entry.actor == nil then
        problem("needs room, actor or both")
    end
    if entry.weight ~= nil and (type(entry.weight) ~= "number" or entry.weight < 0) then
        problem("weight must be a number, 0 or more")
    end
end

local function check_enemy(entry, label, problems)
    local function problem(format, ...)
        problems[#problems + 1] = label .. ": " .. string.format(format, ...)
    end
    if type(entry) ~= "table" then
        problem("must be an object")
        return
    end
    for key in pairs(entry) do
        if key ~= "enemy" and key ~= "set" then
            problem("unknown field %q", tostring(key))
        end
    end
    if type(entry.enemy) ~= "string" or entry.enemy == "" then
        problem('enemy must be an enemy class, such as "BP_Commoner"')
    end
    if type(entry.set) ~= "table" or next(entry.set) == nil then
        problem('set must be an object of stats, such as { "MaxHealth": 40 }')
        return
    end
    for stat, value in pairs(entry.set) do
        if type(stat) ~= "string" or type(value) ~= "number" then
            problem("set.%s must be a number", tostring(stat))
        end
    end
end

local function check_edit(entry, label, problems)
    local function problem(format, ...)
        problems[#problems + 1] = label .. ": " .. string.format(format, ...)
    end
    if type(entry) ~= "table" then
        problem("must be an object")
        return
    end
    for key in pairs(entry) do
        if not EDIT_FIELDS[key] then
            problem("unknown field %q", tostring(key))
        end
    end
    if not item_reference(entry.item) then
        problem('item must be "<kind>:<id>", such as "seed:HealStatBuff"')
    end
    if entry.effect_from ~= nil and not item_reference(entry.effect_from) then
        problem('effect_from must be "<kind>:<id>", such as "attribute:Swiftness"')
    end
    for _, field in ipairs({ "name", "description", "icon" }) do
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
    if entry.can_drop ~= nil and type(entry.can_drop) ~= "boolean" then
        problem("can_drop must be true or false")
    end
    if entry.set ~= nil then
        if type(entry.set) ~= "table" then
            problem('set must be an object of numbers, such as { "Strength": 12 }')
        else
            for property, number in pairs(entry.set) do
                if type(property) ~= "string" or type(number) ~= "number" then
                    problem("set.%s must be a number", tostring(property))
                end
            end
        end
    end
    if entry.effect ~= nil then
        if type(entry.effect) ~= "table" then
            problem('effect must be an object of numbers, such as { "BasePhysicalDamage": 14 }')
        else
            for attribute, number in pairs(entry.effect) do
                if type(attribute) ~= "string" or type(number) ~= "number" then
                    problem("effect.%s must be a number", tostring(attribute))
                end
            end
        end
        if entry.effect_from ~= nil then
            problem("give effect or effect_from, not both")
        end
    end
    if entry.unlock ~= nil and not require("sgmod.unlocks").is_item_option(entry.unlock) then
        problem("unlock must be an unlock's id or tag, or false for none")
    end
end

local function check_unlock(entry, label, problems)
    local id, card, caption = entry, nil, nil
    if type(entry) == "table" then
        id, card, caption = entry.id, entry.card, entry.caption
        for key in pairs(entry) do
            if key ~= "id" and key ~= "card" and key ~= "caption" then
                problems[#problems + 1] = label .. ": unknown field " .. tostring(key)
            end
        end
    end
    if type(id) ~= "string" or not id:match("^[%w_]+$") then
        problems[#problems + 1] = label .. ": must be an id of letters, digits and underscores"
    end
    local cards = require("sgmod.unlocks").cards()
    if card ~= nil and not table.concat(cards, " "):find("%f[%w]" .. tostring(card) .. "%f[%W]") then
        problems[#problems + 1] = label .. ": card must be one of " .. table.concat(cards, ", ")
    end
    if caption ~= nil and (type(caption) ~= "string" or caption == "" or card == nil) then
        problems[#problems + 1] = label .. ": caption must be text, on an unlock with a card"
    end
end

local function check_deity(entry, label, problems)
    for _, problem in ipairs(require("sgmod.register.deities").problems(entry)) do
        problems[#problems + 1] = label .. ": " .. problem
    end
end

local function check_kind(entry, label, problems)
    if not require("sgmod.register.kinds").is_id(entry) then
        problems[#problems + 1] = label .. ": must be a letter, then letters, digits and underscores"
    elseif game_paths.item_families[entry] then
        problems[#problems + 1] = label .. ": " .. entry .. " is one of the game's kinds"
    end
end

---@class SG.ContentFile
---@field items table[]
---@field unlocks (string|{ id: string, card: string?, caption: string? })[]
---@field kinds string[]
---@field drops table[]
---@field edits table[]
---@field enemies table[]
---@field curses table[]
---@field encounters table[]
---@field deities table[]

--- Reads and checks a content file, returning what it declares or every problem found.
--- Besides items, edits, unlocks and drops, it may hold a section for each mod in sections, which that mod reads.
---@param path string
---@param sections table<string, true>? Names of the mods this one depends on.
---@return SG.ContentFile? content
---@return string? err
function FromFile.read(path, sections)
    local text = util.read_file(path)
    if not text then
        return nil, "could not read " .. path
    end
    local document, decode_error = json.decode(text)
    if decode_error then
        return nil, path .. ": " .. decode_error
    end
    if type(document) ~= "table" or #document > 0 then
        return nil, path .. ": expected an object"
    end
    local problems = {}
    for key in pairs(document) do
        local known = key == "items"
            or key == "kinds"
            or key == "edits"
            or key == "unlocks"
            or key == "drops"
            or key == "enemies"
            or key == "curses"
            or key == "encounters"
            or key == "deities"
        if not known and not (sections and sections[key]) then
            problems[#problems + 1] = string.format(
                "unknown field %q (a section for another mod needs that mod in the manifest's dependencies)",
                tostring(key)
            )
        end
    end
    if document.items ~= nil and type(document.items) ~= "table" then
        problems[#problems + 1] = "items must be a list"
    end
    local seen = {}
    for index, entry in ipairs(type(document.items) == "table" and document.items or {}) do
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
    check_list(document, "kinds", check_kind, problems)
    check_list(document, "unlocks", check_unlock, problems)
    check_list(document, "drops", check_drop, problems)
    check_list(document, "edits", check_edit, problems)
    check_list(document, "enemies", check_enemy, problems)
    check_list(document, "curses", check_curse, problems)
    check_list(document, "encounters", check_encounter, problems)
    check_list(document, "deities", check_deity, problems)
    if #problems > 0 then
        return nil, path .. ":\n  " .. table.concat(problems, "\n  ")
    end
    return {
        items = type(document.items) == "table" and document.items or {},
        kinds = document.kinds or {},
        unlocks = document.unlocks or {},
        drops = document.drops or {},
        edits = document.edits or {},
        enemies = document.enemies or {},
        curses = document.curses or {},
        encounters = document.encounters or {},
        deities = document.deities or {},
    }
end

-- The catalog item a checked "<kind>:<id>" reference names, or nil and the reference's description.
local function find_item(reference)
    local kind, id = reference:match("^([%w_.]+):(.+)$")
    local item = require("sgmod.content.items").get(kind, id)
    return item, string.format("no %s named %s", kind, id)
end

local function register_asset(owner, entry, path)
    local item, asset_error = require("sgmod.register.asset").make(
        owner,
        entry.asset,
        { id = entry.id, kind = entry.kind, unlock = entry.unlock }
    )
    if not item then
        return false, string.format("%s: %s: %s", path, entry.id, asset_error)
    end
    local ok, register_error = require("sgmod.register.items").add(item)
    if not ok then
        return false, string.format("%s: %s: %s", path, entry.id, register_error)
    end
    return true
end

local function register_entry(owner, entry, path)
    if entry.asset then
        return register_asset(owner, entry, path)
    end
    local source
    if entry.from then
        local missing
        source, missing = find_item(entry.from)
        if not source then
            return false, string.format("%s: %s: %s in this game version", path, entry.id, missing)
        end
    end
    local effect_from
    if entry.effect_from then
        local effect_missing
        effect_from, effect_missing = find_item(entry.effect_from)
        if not effect_from then
            return false, string.format("%s: %s: effect_from: %s", path, entry.id, effect_missing)
        end
    end
    local relic
    if entry.relic then
        local relic_missing
        relic, relic_missing = find_item(entry.relic)
        if not relic then
            return false, string.format("%s: %s: relic: %s", path, entry.id, relic_missing)
        end
    end
    local effect = entry.effect
    if type(effect) == "table" then
        effect = string.format("/Game/Mods/%s/Generated/%s_Effect.%s_Effect_C", owner, entry.id, entry.id)
        if not util.valid(require("sgmod.assets").load(effect)) then
            local hint = "run sgmod dev or sgmod package, which write it into paks/, and restart the game"
            return false, string.format("%s: %s: its effect has not been generated: %s", path, entry.id, hint)
        end
    end
    local weapon = entry.weapon
    if weapon and require("sgmod.register.weapon").is_own_model(weapon.model) then
        local instance = string.format("/Game/Mods/%s/Generated/%s_Instance.%s_Instance_C", owner, entry.id, entry.id)
        if not util.valid(require("sgmod.assets").load(instance)) then
            local hint = "run sgmod dev or sgmod package, which write it into paks/, and restart the game"
            return false, string.format("%s: %s: its model has not been generated: %s", path, entry.id, hint)
        end
        weapon = {}
        for key, value in pairs(entry.weapon) do
            weapon[key] = value
        end
        weapon.model = instance
    end
    local clone, clone_error = require("sgmod.register.clone").make(owner, source, {
        id = entry.id,
        name = entry.name,
        description = entry.description,
        rarity = entry.rarity,
        price = entry.price,
        effect_from = effect_from,
        effect = effect,
        icon = entry.icon,
        deity = entry.deity,
        unlock = entry.unlock,
        set = entry.set,
        kind = entry.kind,
        flavor = entry.flavor,
        weapon = weapon,
        relic = relic,
        passive = entry.passive,
    })
    if not clone then
        return false, string.format("%s: %s: %s", path, entry.id, clone_error)
    end
    local ok, register_error = require("sgmod.register.items").add(clone)
    if not ok then
        return false, string.format("%s: %s: %s", path, entry.id, register_error)
    end
    return true
end

local function edit_entry(owner, entry, path)
    local item, missing = find_item(entry.item)
    if not item then
        return false, string.format("%s: edit of %s: %s in this game version", path, entry.item, missing)
    end
    local fields = {}
    for key, value in pairs(entry) do
        if key ~= "item" then
            fields[key] = value
        end
    end
    if entry.effect_from then
        local effect_missing
        fields.effect_from, effect_missing = find_item(entry.effect_from)
        if not fields.effect_from then
            return false, string.format("%s: edit of %s: effect_from: %s", path, entry.item, effect_missing)
        end
    end
    if entry.icon then
        local _, icon_error = require("sgmod.register.icon").reference(entry.icon)
        if icon_error then
            return false, string.format("%s: edit of %s: icon: %s", path, entry.item, icon_error)
        end
    end
    if entry.effect then
        local effect_problem = require("sgmod.register.edits").effect_problem(item, entry.effect)
        if effect_problem then
            return false, string.format("%s: edit of %s: %s", path, entry.item, effect_problem)
        end
    end
    require("sgmod.register.edits").add(owner, item, fields)
    return true
end

--- Applies checked edits from FromFile.read as the named mod's, logging each that fails. Call it once the catalog
--- is ready.
---@param owner string
---@param path string The file the edits came from, for messages.
---@param edits table[]
---@return integer applied
function FromFile.edit(owner, path, edits)
    local applied = 0
    for _, entry in ipairs(edits) do
        local ok, err = edit_entry(owner, entry, path)
        if ok then
            applied = applied + 1
        else
            log.core:error("%s", err)
        end
    end
    return applied
end

--- Adds the checked encounters from FromFile.read as the named mod's.
---@param owner string
---@param encounters table[]
---@return integer added
function FromFile.add_encounters(owner, encounters)
    for _, entry in ipairs(encounters) do
        require("sgmod.register.encounters").add(owner, entry)
    end
    return #encounters
end

--- Adds the checked curses from FromFile.read as the named mod's, logging each that fails. Call it once the
--- catalog is ready.
---@param owner string
---@param path string The file the curses came from, for messages.
---@param curses table[]
---@return integer added
function FromFile.add_curses(owner, path, curses)
    local count = 0
    for _, entry in ipairs(curses) do
        local curse, err = require("sgmod.register.curses").add(owner, entry.asset)
        if curse then
            count = count + 1
        else
            log.core:error("%s: curse: %s", path, tostring(err))
        end
    end
    return count
end

--- Adds the checked deities from FromFile.read as the named mod's, logging each that fails.
---@param owner string
---@param path string The file the deities came from, for messages.
---@param deities table[]
---@return integer added
function FromFile.add_deities(owner, path, deities)
    local count = 0
    for _, entry in ipairs(deities) do
        local deity, err = require("sgmod.register.deities").add(owner, entry)
        if deity then
            count = count + 1
        else
            log.core:error("%s: deity %s: %s", path, tostring(entry.id), tostring(err))
        end
    end
    return count
end

--- Applies checked enemy changes from FromFile.read as the named mod's, logging each that fails. Call it once
--- the catalog is ready.
---@param owner string
---@param path string The file the changes came from, for messages.
---@param enemies table[]
---@return integer applied
function FromFile.edit_enemies(owner, path, enemies)
    local count = 0
    for _, entry in ipairs(enemies) do
        local edit, err = require("sgmod.enemies").add(owner, entry.enemy, entry.set)
        if edit then
            count = count + 1
        else
            log.core:error("%s: enemy %s: %s", path, entry.enemy, tostring(err))
        end
    end
    return count
end

--- Declares the unlocks and adds the drops from FromFile.read for the named mod.
---@param owner string
---@param content SG.ContentFile
function FromFile.register_unlocks_and_drops(owner, content)
    for _, id in ipairs(content.kinds) do
        require("sgmod.register.kinds").declare_for(owner, id)
    end
    for _, entry in ipairs(content.unlocks) do
        if type(entry) == "table" then
            require("sgmod.unlocks").declare_for(owner, entry.id, entry.card, entry.caption)
        else
            require("sgmod.unlocks").declare_for(owner, entry)
        end
    end
    for _, drop in ipairs(content.drops) do
        require("sgmod.register.drops").add(owner, drop)
    end
end

--- Adds checked entries from FromFile.read to the game as the named mod's items, logging each that fails.
--- Call it once the catalog is ready.
---@param owner string
---@param path string The file the entries came from, for messages.
---@param entries table[]
---@return integer added
function FromFile.register(owner, path, entries)
    local added = 0
    for _, entry in ipairs(entries) do
        local ok, err = register_entry(owner, entry, path)
        if ok then
            added = added + 1
        else
            log.core:error("%s", err)
        end
    end
    return added
end

return FromFile
