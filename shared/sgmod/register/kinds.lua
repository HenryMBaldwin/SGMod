--- Kinds of item that mods add. Each has its own tag family, Item.Mod.<Mod>.<kind>, which no game screen or chest lists.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Kinds = {}

local FAMILY_PARENT = "Item.Mod"
-- declared[owner][id] is true for each kind the mod declares.
local declared = {}

-- The mod's kinds by id. Starts from its content.json, since another mod's kinds are declared in another Lua state.
local function of_mod(mod_name)
    local owner = tags.owner(mod_name)
    if declared[owner] then
        return declared[owner]
    end
    declared[owner] = {}
    local path = require("sgmod.core.paths").mods_directory .. "/" .. mod_name .. "/content.json"
    local document = require("sgmod.core.json").decode(util.read_file(path) or "")
    for _, id in ipairs(type(document) == "table" and type(document.kinds) == "table" and document.kinds or {}) do
        if type(id) == "string" then
            declared[owner][id] = true
        end
    end
    return declared[owner]
end

--- Whether an id can name a kind: a letter, then letters, digits and underscores.
---@param id any
---@return boolean
function Kinds.is_id(id)
    return type(id) == "string" and id:match("^%a[%w_]*$") ~= nil
end

--- Declares a kind of item for the named mod and returns its full name, <Mod>.<id>.
---@param mod_name string
---@param id string
---@return string kind
function Kinds.declare_for(mod_name, id)
    local owner = tags.owner(mod_name)
    of_mod(mod_name)[id] = true
    local family = FAMILY_PARENT .. "." .. owner .. "." .. id
    if not tags.registered(family, family) then
        local written, err = tags.declare(mod_name, family)
        if not written then
            log.core:warn("could not write the tag file for %s: %s", family, tostring(err))
        end
    end
    return owner .. "." .. id
end

--- Declares a kind of item for the calling mod and returns its full name, <Mod>.<id>.
--- Items of the kind are tagged Item.Mod.<Mod>.<id>.<owner>_<item id>. Other mods name the kind by its full name.
---@param id string A letter, then letters, digits and underscores.
---@return string kind
function Kinds.declare(id)
    arguments.check("sg.register.kind", "id", id, "string")
    if not Kinds.is_id(id) then
        error(string.format("sg.register.kind: %q must be a letter, then letters, digits and underscores", id), 2)
    end
    if game_paths.item_families[id] then
        error(string.format("sg.register.kind: %q is one of the game's kinds", id), 2)
    end
    local mod_name = require("sgmod.mod").find_name()
    if not mod_name then
        error("sg.register.kind: could not find the calling mod's folder", 2)
    end
    return Kinds.declare_for(mod_name, id)
end

--- The tag family and full name of a kind as a mod names it: one of the game's, its own, or another mod's <Mod>.<id>.
---@param mod_name string The mod naming the kind.
---@param kind string
---@return string? family Such as "Seed" or "Mod.Hats.hat".
---@return string name The kind's full name, or why it is unknown.
function Kinds.resolve(mod_name, kind)
    if type(kind) ~= "string" then
        return nil, "kind must be a string"
    end
    if game_paths.item_families[kind] then
        return game_paths.item_families[kind], kind
    end
    local owner_name, id = kind:match("^([%w_]+)%.([%w_]+)$")
    if not owner_name then
        owner_name, id = mod_name, kind
    end
    if not Kinds.is_id(id) or not of_mod(owner_name)[id] then
        return nil, string.format("unknown item kind %q", kind)
    end
    local owner = tags.owner(owner_name)
    return "Mod." .. owner .. "." .. id, owner .. "." .. id
end

--- The kind and item id in a mod kind's item tag, or nil for any other tag.
---@param tag string Such as "Item.Mod.Hats.hat.Hats_Crown".
---@return string? kind Such as "Hats.hat".
---@return string? id
function Kinds.of_tag(tag)
    local owner, id, rest = tag:match("^Item%.Mod%.([^.]+)%.([^.]+)%.(.+)$")
    if not owner then
        return nil
    end
    return owner .. "." .. id, rest
end

return Kinds
