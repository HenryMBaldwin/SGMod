--- The local player: controller, player state, authority, map and equipped items.
--- The player exists in the hub and in runs; these return nil or empty only during boot and map changes.

local find = require("sgmod.find")
local util = require("sgmod.core.util")

local Player = {}

local cached_controller

local function is_local(controller)
    return util.valid(controller)
        and util.safe(function()
            return controller:IsLocalPlayerController()
        end) == true
end

--- The local player's controller, or nil before it exists.
---@return any?
function Player.controller()
    if is_local(cached_controller) then
        return cached_controller
    end
    cached_controller = nil
    for _, controller in ipairs(find.all("PlayerController")) do
        if is_local(controller) then
            cached_controller = controller
            return controller
        end
    end
    return nil
end

--- The local player's state (NG_PlayerState), or nil before it exists.
---@return any?
function Player.state()
    local controller = Player.controller()
    if not controller then
        return nil
    end
    local state = util.safe(function()
        return controller.PlayerState
    end)
    if util.valid(state) then
        return state
    end
    return nil
end

--- Whether this machine has authority over the game: true when hosting or playing solo, nil before the player exists.
---@return boolean?
function Player.is_host()
    local controller = Player.controller()
    if not controller then
        return nil
    end
    return util.safe(function()
        return controller:HasAuthority()
    end)
end

--- The current map's name as the world reports it (see sg.game.paths.maps), or nil before the player exists.
---@return string?
function Player.map()
    local controller = Player.controller()
    if not controller then
        return nil
    end
    return util.safe(function()
        return util.name(controller:GetWorld())
    end)
end

--- The local player's equipped item assets, as game objects. Empty before the player exists.
---@return any[]
function Player.equipped_objects()
    local state = Player.state()
    if not state then
        return {}
    end
    return util.list(util.safe(function()
        return state:GetEquippedItems({}, {})
    end))
end

--- The local player's equipped items as catalog entries. Items missing from the catalog are skipped.
---@return SG.Item[]
function Player.equipped_items()
    local items = require("sgmod.content.items")
    local entries = {}
    for _, object in ipairs(Player.equipped_objects()) do
        local entry = items.from_object(object)
        if entry then
            entries[#entries + 1] = entry
        end
    end
    return entries
end

--- Whether a player has an item equipped.
---@param item SG.Item|string An item, or "<kind>:<id>" such as "blessing:MyMod_Gale".
---@param player_state any? The player's state. Default the local player's.
---@return boolean
function Player.has(item, player_state)
    local tag = type(item) == "table" and item.tag or nil
    if type(item) == "string" then
        local kind, id = item:match("^([%w_.]+):(.+)$")
        local found = kind and require("sgmod.content.items").get(kind, id)
        tag = found and found.tag
    end
    player_state = player_state or Player.state()
    if not tag or not util.valid(player_state) then
        return false
    end
    local equipped = util.list(util.safe(function()
        return player_state:GetEquippedItems({}, {})
    end))
    for _, object in ipairs(equipped) do
        local equipped_tag = util.safe(function()
            return object.ItemTag.TagName:ToString()
        end)
        if equipped_tag == tag then
            return true
        end
    end
    return false
end

--- The player character's bones in skeleton order, as { name, parent } with lowercase names.
---@type { name: SG.PlayerBone, parent: SG.PlayerBone? }[]
Player.bones = require("sgmod.game.generated.bones")

Player.attach = require("sgmod.attach").player

return Player
