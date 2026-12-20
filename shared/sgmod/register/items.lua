--- Registration of runtime items with the game's item pool.

local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Register = {}

local registered = {}
local warned_tags = false

local tag_struct = tags.struct

local function retag(object, old_tag, new_tag)
    local container, parents = {}, {}
    for _, name in ipairs(tags.names(object.ItemTagContainer.GameplayTags)) do
        container[#container + 1] = tag_struct(name == old_tag and new_tag or name)
    end
    for _, name in ipairs(tags.names(object.ItemTagContainer.ParentTags)) do
        parents[#parents + 1] = tag_struct(name)
    end
    object.ItemTag = tag_struct(new_tag)
    object.ItemTagContainer = { GameplayTags = container, ParentTags = parents }
end

local function unregister(manager, entry)
    pcall(function()
        manager.ItemMap:Remove(tag_struct(entry.tag))
    end)
    items.remove(entry)
end

--- Adds an item made with sg.register.clone or sg.register.asset to the game's item pool under its own gameplay tag.
--- The game then offers it like its own items: rolled by rarity, filtered by deity and by what the player owns.
--- Its tag is Item.<Family>.<Mod>_<id>, and its id becomes <Mod>_<id>. A new tag works fully from the game's
--- next start: SGMod lists it in NinjaGarden/Config/Tags, and until then owning the item does not stop the game
--- offering it. The item leaves the pool when the mod unloads.
---@param item SG.ClonedItem|SG.AssetItem
---@return boolean ok
---@return string? err
function Register.item(item)
    if type(item) ~= "table" or item.object == nil or item.local_id == nil then
        error("sg.register.item: item must come from sg.register.clone or sg.register.asset", 2)
    end
    local source_tag = item.source and item.source.tag
    local family = game_paths.item_families[item.kind] or (source_tag and source_tag:match("^Item%.([^.]+)%."))
    if not family then
        return false, "the source item has no Item.<Family>.<Name> tag: " .. tostring(source_tag)
    end
    local mod_name = item.owner or require("sgmod.mod").find_name() or "unknown"
    local id = tags.owner(mod_name) .. "_" .. item.local_id
    local tag = "Item." .. family .. "." .. id
    local manager = require("sgmod.find").first(game_paths.short_name(game_paths.classes.asset_manager))
    if not manager then
        return false, "NG_AssetManager not found"
    end
    local existing = util.safe(function()
        return manager.ItemMap:Find(tag_struct(tag))
    end)
    existing = existing and util.unwrap(existing)
    if util.valid(existing) and util.address(existing) ~= util.address(item.object) then
        return false, "another item already uses the tag " .. tag
    end
    local ok, err = pcall(function()
        retag(item.object, item.tag ~= tag and item.tag or source_tag, tag)
        manager.ItemMap:Add(tag_struct(tag), item.object)
    end)
    if not ok then
        return false, string.format("could not register %s: %s", tag, tostring(err))
    end
    item.tag = tag
    item.id = id
    items.add(item)

    if not tags.registered(tag, "Item." .. family) then
        local declared, declare_error = tags.declare(mod_name, tag)
        if not declared then
            log.core:warn("could not write the tag file for %s: %s", tag, tostring(declare_error))
        elseif not warned_tags then
            warned_tags = true
            log.core:warn("new item tags were added to NinjaGarden/Config/Tags; restart the game once to register them")
        end
    end

    if not registered[tag] then
        registered[tag] = true
        require("sgmod.unload").add(function()
            unregister(manager, item)
            registered[tag] = nil
        end)
    end
    return true
end

return Register
