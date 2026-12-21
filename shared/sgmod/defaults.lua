--- Remembers a mod's weapon, class or calling a player chose in the hub and equips it there again.
--- The game saves the choice by an asset id, which an item added while the game runs lacks.

local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Defaults = {}

local FILE = "sgmod_defaults.sav"
local SHARED_PREFIX = "sgmod.default."
-- The kinds whose choice the game saves, and the function that saves each.
local SAVED_BY = {
    weapon = game_paths.functions.set_default_weapon,
    class = game_paths.functions.set_default_class,
    calling = game_paths.functions.set_default_calling,
}

local function file_path()
    local directory = require("sgmod.core.paths").cloud_saves_directory()
    return directory and (directory .. "/" .. FILE)
end

local function read_file()
    local path = file_path()
    local saved = path and util.load_table(path)
    return type(saved) == "table" and type(saved.defaults) == "table" and saved.defaults or {}
end

-- The tag remembered for a kind, or nil. Other Lua states read what the loader's state last shared.
local function remembered(kind)
    -- UE4SS's Types.lua omits GetSharedVariable's name parameter.
    ---@diagnostic disable-next-line: redundant-parameter
    local shared = ModRef:GetSharedVariable(SHARED_PREFIX .. kind)
    if type(shared) == "string" then
        return shared ~= "" and shared or nil
    end
    return read_file()[kind]
end

local function remember(kind, tag)
    ModRef:SetSharedVariable(SHARED_PREFIX .. kind, tag or "")
    local path = file_path()
    if not path then
        return
    end
    local defaults = read_file()
    if defaults[kind] == tag then
        return
    end
    defaults[kind] = tag
    local ok, err = util.save_table(path, { defaults = defaults })
    if not ok then
        log.core:warn("could not write %s: %s", FILE, tostring(err))
    end
end

-- Whether the item was added while the game runs, which leaves it without the asset id the game saves.
local function added_while_running(object)
    local library = require("sgmod.assets").find(game_paths.objects.system_library) --[[@as any]]
    return util.safe(function()
        return library:GetPrimaryAssetIdFromObject(object).PrimaryAssetName:ToString()
    end) == "None"
end

-- The tags of the items of a kind the local player has equipped.
local function equipped_tags(kind)
    local family = "Item." .. game_paths.item_families[kind] .. "."
    local found = {}
    for _, object in ipairs(require("sgmod.player").equipped_objects()) do
        local tag = util.safe(function()
            return object.ItemTag.TagName:ToString()
        end)
        if tag and tag:sub(1, #family) == family then
            found[#found + 1] = { tag = tag, object = object }
        end
    end
    return found
end

-- The tag of the equipped item of a kind that was added while the game runs, or nil.
local function chosen_tag(kind)
    local chosen
    for _, entry in ipairs(equipped_tags(kind)) do
        if added_while_running(entry.object) then
            chosen = entry.tag
        end
    end
    return chosen
end

local function has_equipped(kind, tag)
    for _, entry in ipairs(equipped_tags(kind)) do
        if entry.tag == tag then
            return true
        end
    end
    return false
end

-- Equips the item with the tag when the local player is in the hub and the game has the item.
local function equip(kind, tag)
    local player = require("sgmod.player")
    local state = player.state() --[[@as any]]
    if not state or player.map() ~= game_paths.maps.hub or has_equipped(kind, tag) then
        return
    end
    local manager = require("sgmod.find").first(game_paths.short_name(game_paths.classes.asset_manager))
    local object = manager
        and util.unwrap(util.safe(function()
            return manager.ItemMap:Find(tags.struct(tag))
        end))
    if not util.valid(object) then
        return
    end
    state:EquipItem(object, 1, false)
    log.core:info("equipped %s, the %s chosen in the hub", tag, kind)
end

--- Equips an item that was just added when it is the one the player chose in the hub.
---@param item SG.Item
function Defaults.registered(item)
    if SAVED_BY[item.kind] and remembered(item.kind) == item.tag then
        equip(item.kind, item.tag)
    end
end

--- Starts remembering choices and equipping them again on each load of the hub. Runs in the loader's Lua state.
function Defaults.keep()
    local saved = read_file()
    for kind, function_path in pairs(SAVED_BY) do
        ModRef:SetSharedVariable(SHARED_PREFIX .. kind, saved[kind] or "")
        require("sgmod.hooks").native(function_path, {
            after = function(controller, id)
                local local_controller = require("sgmod.player").controller()
                local caller = util.unwrap(controller)
                if not local_controller or util.address(caller) ~= util.address(local_controller) then
                    return
                end
                local asset = util.safe(function()
                    return id:get().PrimaryAssetName:ToString()
                end)
                if asset == nil then
                    return
                end
                -- The game's own items have an id, and the game remembers those itself.
                remember(kind, asset == "None" and chosen_tag(kind) or nil)
            end,
        })
    end
    require("sgmod.events").on("map_loaded", function(event)
        if event.map ~= game_paths.maps.hub then
            return
        end
        for kind in pairs(SAVED_BY) do
            local tag = remembered(kind)
            if tag then
                equip(kind, tag)
            end
        end
    end)
end

return Defaults
