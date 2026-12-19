--- Registration of runtime items with the game's item pool.

local game_paths = require("sgmod.game.paths")
local items = require("sgmod.content.items")
local log = require("sgmod.log")
local paths = require("sgmod.core.paths")
local util = require("sgmod.core.util")

local Register = {}

local registered = {}
local warned_tags = false

local function tag_struct(name)
    return { TagName = FName(name) }
end

local function tag_names(tags)
    local names = {}
    for _, tag in ipairs(util.list(tags)) do
        names[#names + 1] = tag.TagName:ToString()
    end
    return names
end

local function is_registered(tag, family_tag)
    return util.safe(function()
        ---@diagnostic disable-next-line: undefined-field
        return StaticFindObject(game_paths.objects.tag_library):MatchesTag(
            tag_struct(tag),
            tag_struct(family_tag),
            false
        )
    end) == true
end

-- Lists the tag in the mod's tag file, which the game reads at its next startup.
local function declare_tag(mod_name, tag)
    local file = paths.tags_directory .. "/SGMod_" .. mod_name .. ".ini"
    local contents = util.read_file(file) or "[/Script/GameplayTags.GameplayTagsList]\n"
    local line = string.format('GameplayTagList=(Tag="%s",DevComment="SGMod %s")', tag, mod_name)
    if contents:find(line, 1, true) then
        return true
    end
    return util.write_file(file, contents .. line .. "\n")
end

local function retag(object, old_tag, new_tag)
    local tags, parents = {}, {}
    for _, name in ipairs(tag_names(object.ItemTagContainer.GameplayTags)) do
        tags[#tags + 1] = tag_struct(name == old_tag and new_tag or name)
    end
    for _, name in ipairs(tag_names(object.ItemTagContainer.ParentTags)) do
        parents[#parents + 1] = tag_struct(name)
    end
    object.ItemTag = tag_struct(new_tag)
    object.ItemTagContainer = { GameplayTags = tags, ParentTags = parents }
end

local function unregister(manager, entry)
    pcall(function()
        manager.ItemMap:Remove(tag_struct(entry.tag))
    end)
    items.remove(entry)
end

--- Adds an item made with sg.register.clone to the game's item pool under its own gameplay tag.
--- The game then offers it like its own items: rolled by rarity, filtered by deity and by what the player owns.
--- Its tag is Item.<Family>.<Mod>_<id>, and its id becomes <Mod>_<id>. A new tag works fully from the game's
--- next start: SGMod lists it in NinjaGarden/Config/Tags, and until then owning the item does not stop the game
--- offering it. The item leaves the pool when the mod unloads.
---@param item SG.ClonedItem
---@return boolean ok
---@return string? err
function Register.item(item)
    if type(item) ~= "table" or item.object == nil or item.source == nil then
        error("sg.register.item: item must come from sg.register.clone", 2)
    end
    local family = game_paths.item_families[item.kind]
        or (item.source.tag and item.source.tag:match("^Item%.([^.]+)%."))
    if not family then
        return false, "the source item has no Item.<Family>.<Name> tag: " .. tostring(item.source.tag)
    end
    local mod_name = item.owner or require("sgmod.mod").find_name() or "unknown"
    local id = mod_name:gsub("[^%w_]", "_") .. "_" .. item.local_id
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
        retag(item.object, item.tag ~= tag and item.tag or item.source.tag, tag)
        manager.ItemMap:Add(tag_struct(tag), item.object)
    end)
    if not ok then
        return false, string.format("could not register %s: %s", tag, tostring(err))
    end
    item.tag = tag
    item.id = id
    items.add(item)

    if not is_registered(tag, "Item." .. family) then
        local declared, declare_error = declare_tag(mod_name, tag)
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
