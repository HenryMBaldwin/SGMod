--- Unlocks: the game's progression tags, which its save keeps per player and Steam Cloud syncs.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Unlocks = {}

local PARENT = "Progression.Mod"
-- The progression family whose unlocks the game's unlock screen shows with each card.
local CARD_FAMILIES = {
    seed = "Progression.Item",
    relic = "Progression.Utility",
    calling = "Progression.Mushroom",
    weapon = "Progression.Weapon",
    class = "Progression.Class",
}
-- card_tags[owner][id] is the tag of an unlock declared with a card.
local card_tags = {}
local LEDGER_FILE = "sgmod_unlocks.sav"
local warned_restart = false
local rewards_made = 0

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

local function card_tag(owner, id, card)
    return CARD_FAMILIES[card] .. ".Mod." .. owner .. "." .. id
end

-- The mod's unlocks that have a card, by id. Starts from its content.json, which the loader reads in another Lua state.
local function cards_of(mod_name)
    local owner = tags.owner(mod_name)
    if card_tags[owner] then
        return card_tags[owner]
    end
    card_tags[owner] = {}
    local path = require("sgmod.core.paths").mods_directory .. "/" .. mod_name .. "/content.json"
    local document = require("sgmod.core.json").decode(util.read_file(path) or "")
    for _, entry in ipairs(type(document) == "table" and type(document.unlocks) == "table" and document.unlocks or {}) do
        if type(entry) == "table" and type(entry.id) == "string" and CARD_FAMILIES[entry.card] then
            card_tags[owner][entry.id] = card_tag(owner, entry.id, entry.card)
        end
    end
    return card_tags[owner]
end

--- The tag of a mod's unlock: Progression.Mod.<Mod>.<id>, or under a card's family when declared with one.
---@param mod_name string
---@param id string
---@return string
function Unlocks.tag(mod_name, id)
    local owner = tags.owner(mod_name)
    return cards_of(mod_name)[id] or (PARENT .. "." .. owner .. "." .. id)
end

-- A bare id is the calling mod's. A full tag is used as given.
--- The tag an item's unlock option names for a mod: none for false, a full tag as given, else the mod's unlock.
---@param owner string
---@param unlock string|false
---@return string tag
function Unlocks.item_tag(owner, unlock)
    if unlock == false then
        return "None"
    end
    return unlock:find(".", 1, true) and unlock or Unlocks.tag(owner, unlock)
end

--- Whether a value is a valid unlock option for an item: false, or a non-empty string.
---@param unlock any
---@return boolean
function Unlocks.is_item_option(unlock)
    return unlock == false or (type(unlock) == "string" and unlock ~= "")
end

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

--- The cards the game's unlock screen has for an unlock, sorted.
---@return string[]
function Unlocks.cards()
    local cards = {}
    for card in pairs(CARD_FAMILIES) do
        cards[#cards + 1] = card
    end
    table.sort(cards)
    return cards
end

--- Declares the named mod's unlock and returns its tag. The game knows a new tag from its next start.
---@param mod_name string
---@param id string Letters, digits and underscores.
---@param card string? One of Unlocks.cards().
---@param caption string? The line under the card on the game's unlock screen.
---@return string tag
function Unlocks.declare_for(mod_name, id, card, caption)
    local owner = tags.owner(mod_name)
    if card then
        cards_of(mod_name)[id] = card_tag(owner, id, card)
    end
    local tag = Unlocks.tag(mod_name, id)
    if caption then
        require("sgmod.unlock_captions").set(tag, caption)
    end
    if not tags.registered(tag, tag) then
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

---@class SG.UnlockOptions
---@field card string? The card the game's unlock screen shows it with: "seed", "relic", "calling", "weapon" or "class". The card shows the item that needs the unlock.
---@field caption string? The line the unlock screen shows under the card, in place of the card's own. Needs card.

--- Declares one of the mod's unlocks and returns its tag. The game knows a new tag from its next start.
---@param id string Letters, digits and underscores.
---@param options SG.UnlockOptions?
---@return string tag
function Unlocks.declare(id, options)
    arguments.check("sg.unlocks.declare", "id", id, "string")
    arguments.check("sg.unlocks.declare", "options", options, "table", true)
    if not id:match("^[%w_]+$") then
        error(string.format("sg.unlocks.declare: %q must be letters, digits and underscores", id), 2)
    end
    local card = options and options.card
    if card ~= nil and not CARD_FAMILIES[card] then
        error(
            string.format(
                "sg.unlocks.declare: card %q is not one of %s",
                tostring(card),
                table.concat(Unlocks.cards(), ", ")
            ),
            2
        )
    end
    local caption = options and options.caption
    arguments.check("sg.unlocks.declare", "options.caption", caption, "string", true)
    if caption ~= nil and (caption == "" or card == nil) then
        error("sg.unlocks.declare: caption must be text, on an unlock with a card", 2)
    end
    return Unlocks.declare_for(calling_mod("sg.unlocks.declare"), id, card, caption)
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

local function ledger_path()
    local directory = require("sgmod.core.paths").cloud_saves_directory()
    return directory and (directory .. "/" .. LEDGER_FILE)
end

local function read_ledger(path)
    local ledger = util.load_table(path)
    if type(ledger) ~= "table" or type(ledger.unlocks) ~= "table" then
        return { unlocks = {} }
    end
    return ledger
end

-- Reads the ledger again before each write, which keeps other mods' records.
local function update_ledger(change)
    local path = ledger_path()
    if not path then
        return
    end
    local ledger = read_ledger(path)
    change(ledger.unlocks)
    local ok, err = util.save_table(path, ledger)
    if not ok then
        log.core:warn("could not write %s: %s", LEDGER_FILE, tostring(err))
    end
end

local function is_local(player)
    local local_state = require("sgmod.player").state()
    return local_state ~= nil and util.address(local_state) == util.address(player)
end

-- Grants through the game's own reward, which also shows its reward toast.
local function give_reward(player, tag, message)
    local class = require("sgmod.assets").load(game_paths.assets.add_progression_tags_reward)
    if not class then
        error("the game's progression reward class did not load")
    end
    rewards_made = rewards_made + 1
    local reward = StaticConstructObject(class, player, FName("SGModUnlockReward_" .. rewards_made))
    reward.Tag = tags.struct(tag)
    reward.Count = 1
    reward.Limit = 1
    player:ServerGiveReward({
        {
            Reward = reward,
            Conditions = {},
            Tags = { GameplayTags = { tags.struct(tag) } },
            Text = FText(message),
            OrderedTextFormatArguments = {},
        },
    }, true)
end

---@class SG.GrantOptions
---@field message string? Shown in the game's reward toast. Without it the unlock is silent.

--- Gives the player the unlock and saves it with the game, unless they have it. Host only.
--- SGMod also records the local player's unlocks and grants them again if the game drops them.
---@param unlock string A bare id is the calling mod's, a full tag any unlock.
---@param player any? A PlayerState; defaults to the local player.
---@param options SG.GrantOptions?
---@return boolean granted
---@return string? reason Why it was not granted.
function Unlocks.grant(unlock, player, options)
    local tag = resolve("sg.unlocks.grant", unlock)
    arguments.check("sg.unlocks.grant", "options", options, "table", true)
    local message = options and options.message
    arguments.check("sg.unlocks.grant", "options.message", message, "string", true)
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
        if message then
            give_reward(player, tag, message)
        else
            player:ServerAddProgressionTag(tags.struct(tag), 1, 1, true)
        end
    end)
    if not ok then
        return false, tostring(err)
    end
    if is_local(player) then
        update_ledger(function(unlocks)
            unlocks[tag] = true
        end)
    end
    log.core:info("unlocked %s", tag)
    return true
end

--- The unlocks SGMod has recorded for the local player, sorted.
---@return string[]
function Unlocks.recorded()
    local path = ledger_path()
    local names = {}
    for tag in pairs(path and read_ledger(path).unlocks or {}) do
        names[#names + 1] = tag
    end
    table.sort(names)
    return names
end

--- Grants the local player each recorded unlock they lack whose tag is registered. Host only.
---@return integer restored
function Unlocks.restore()
    local player = require("sgmod.player").state()
    if not util.valid(player) or not require("sgmod.player").is_host() then
        return 0
    end
    local restored = 0
    for _, tag in ipairs(Unlocks.recorded()) do
        if tags.registered(tag, tag) and not Unlocks.has(tag, player) then
            local ok, err = pcall(function()
                player:ServerAddProgressionTag(tags.struct(tag), 1, 1, true)
            end)
            if ok then
                restored = restored + 1
                log.core:info("restored %s, which the game had dropped", tag)
            else
                log.core:warn("could not restore %s: %s", tag, tostring(err))
            end
        end
    end
    return restored
end

--- Forgets every recorded unlock, as the game's progression reset does.
function Unlocks.forget()
    update_ledger(function(unlocks)
        for tag in pairs(unlocks) do
            unlocks[tag] = nil
        end
    end)
end

-- Keeps the ledger in step with the game: restores on the first map, forgets on a reset of the local player.
function Unlocks.keep_ledger()
    local restored_once = false
    require("sgmod.events").on("map_loaded", function()
        if not restored_once and util.valid(require("sgmod.player").state()) then
            restored_once = true
            Unlocks.restore()
        end
    end)
    require("sgmod.hooks").native(game_paths.functions.reset_progression, {
        before = function(state)
            if is_local(util.unwrap(state)) then
                Unlocks.forget()
                log.core:info("progression reset; forgot SGMod's recorded unlocks")
            end
        end,
    })
end

return Unlocks
