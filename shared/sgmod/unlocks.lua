--- Unlocks: the game's progression tags, which its save keeps per player and Steam Cloud syncs.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Unlocks = {}

local PARENT = "Progression.Mod"
local warned_restart = false

local function calling_mod(function_name)
    local name = require("sgmod.mod").find_name()
    if not name then
        error(
            function_name
                .. ": could not find the calling mod's folder; pass a full tag such as Progression.Mod.MyMod.Hat",
            3
        )
    end
    return name
end

--- The tag of a mod's unlock: Progression.Mod.<Mod>.<id>.
---@param mod_name string
---@param id string
---@return string
function Unlocks.tag(mod_name, id)
    return PARENT .. "." .. tags.owner(mod_name) .. "." .. id
end

-- A full tag stays as it is; a bare id is the calling mod's.
local function resolve(function_name, unlock)
    arguments.check(function_name, "unlock", unlock, "string", false, 4)
    if unlock:find(".", 1, true) then
        return unlock
    end
    if not unlock:match("^[%w_]+$") then
        error(string.format("%s: %q must be letters, digits and underscores, or a full tag", function_name, unlock), 3)
    end
    return Unlocks.tag(calling_mod(function_name), unlock)
end

--- Declares one of the mod's unlocks and returns its tag. The game knows a new tag from its next start.
---@param id string Letters, digits and underscores.
---@param mod_name string? Defaults to the calling mod.
---@return string tag
function Unlocks.declare(id, mod_name)
    arguments.check("sg.register.unlock", "id", id, "string")
    if not id:match("^[%w_]+$") then
        error(string.format("sg.register.unlock: %q must be letters, digits and underscores", id), 2)
    end
    mod_name = mod_name or calling_mod("sg.register.unlock")
    local tag = Unlocks.tag(mod_name, id)
    if not tags.registered(tag, PARENT) then
        local declared, err = tags.declare(mod_name, tag)
        if not declared then
            log.core:warn("could not write the tag file for %s: %s", tag, tostring(err))
        elseif not warned_restart then
            warned_restart = true
            log.core:warn(
                "new unlock tags were added to NinjaGarden/Config/Tags; restart the game once to register them"
            )
        end
    end
    return tag
end

--- Every player's state in the session, the local player's first.
---@return any[]
function Unlocks.players()
    local states = {}
    local local_state = require("sgmod.player").state()
    if local_state then
        states[1] = local_state
    end
    local game_state = require("sgmod.find").first(game_paths.short_name(game_paths.classes.game_state))
    for _, state in
        ipairs(util.list(game_state and util.safe(function()
            return game_state.PlayerArray
        end)))
    do
        state = util.unwrap(state)
        if util.valid(state) and (not local_state or util.address(state) ~= util.address(local_state)) then
            states[#states + 1] = state
        end
    end
    return states
end

--- Whether the player has the unlock: a bare id is the calling mod's, a full tag any unlock.
---@param unlock string
---@param player any? A PlayerState; defaults to the local player.
---@return boolean
function Unlocks.has(unlock, player)
    local tag = resolve("sg.unlocks.has", unlock)
    player = player or require("sgmod.player").state()
    if not util.valid(player) then
        return false
    end
    return util.safe(function()
        return player:HasMatchingProgressionTag(tags.struct(tag), 1)
    end) == true
end

--- Gives the player the unlock and saves it with the game, unless they have it. Host only.
---@param unlock string A bare id is the calling mod's, a full tag any unlock.
---@param player any? A PlayerState; defaults to the local player.
---@return boolean granted
---@return string? reason Why it was not granted.
function Unlocks.grant(unlock, player)
    local tag = resolve("sg.unlocks.grant", unlock)
    player = player or require("sgmod.player").state()
    if not util.valid(player) then
        return false, "no player"
    end
    if not require("sgmod.player").is_host() then
        return false, "only the host can grant unlocks"
    end
    if not tags.registered(tag, tag) then
        return false, tag .. " is not registered yet; the game registers new tags when it next starts"
    end
    if Unlocks.has(tag, player) then
        return false, "already unlocked"
    end
    local ok, err = pcall(function()
        player:ServerAddProgressionTag(tags.struct(tag), 1, 1, true)
    end)
    if not ok then
        return false, tostring(err)
    end
    log.core:info("unlocked %s", tag)
    return true
end

return Unlocks
