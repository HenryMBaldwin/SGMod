--- New prayer deities: a statue that players pray at, and the blessings it offers.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local catalog = require("sgmod.content.deities")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Deities = {}

local PARENT = "Gameplay.Prayer"
-- The game counts a player's boss kills "while blessed by this god" under this tag, and opens a deity's fifth
-- blessing at 1 and its sixth at 3.
local KILLS_PARENT = "Progression.KillsFor"
local BLESSING_FAMILY = "Item." .. game_paths.item_families.blessing .. "."
-- SGMod's edited copy of the prayer statue reads a new deity's statue from this table by the deity's tag.
local STATUE_PAK = "SGModPrayerStatue_P"
local STATUE_TABLE = "/Game/Mods/SGMod/DeityStatues.DeityStatues"
-- The edited statue reads a deity's own mesh from this table, ahead of the statue the other table names.
local MODEL_TABLE = "/Game/Mods/SGMod/DeityModels.DeityModels"
-- SGMod's edited copy of the blessing choice screen reads a deity's icon from this table by the deity's tag.
local ICON_PAK = "SGModBlessingChoice_P"
local ICON_TABLE = "/Game/Mods/SGMod/DeityIcons.DeityIcons"
local STATUES = { dream = true, heretic = true, keeper = true, matriarch = true, reflection = true, tree = true }
local PROMPT = 'Press <input name="IA_Interact"/> to profess your devotion to %s'

---@class SG.DeityOptions
---@field id string A letter, then letters, digits and underscores, unique within your mod.
---@field name string Shown in the statue's prompt.
---@field statue "dream"|"heretic"|"keeper"|"matriarch"|"reflection"|"tree" The game deity whose statue it has.
---@field blessings string[] What its statue offers: your blessings' ids, or "<kind>:<id>" for any item. The statue shows the first four.
---@field prompt string? The statue's whole prompt, in place of the usual line with name.
---@field icon string? The texture the blessing choice screen shows, by full path. Default: that of the statue's deity.
---@field symbol string? The deity's symbol texture in sg.content.deities, by full path. Default: that of the statue's deity.
---@field model string? A static mesh for the statue, by full path, in place of the mesh of the statue's deity.

---@class SG.AddedDeity
---@field active boolean False once removed.
---@field id string The deity's id in sg.content.deities, <Mod>_<id>.
---@field tag string Its prayer tag, Gameplay.Prayer.<Mod>_<id>.
---@field owner string
local AddedDeity = {}
AddedDeity.__index = AddedDeity

-- registered[tag] holds the deity and what its statue and prayer need.
local registered = {}
local watching = false

local function settings()
    return assets.find(game_paths.objects.gameplay_settings)
end

-- The game's entry for a deity in its settings, or nil.
local function blessings_entry(tag)
    local found
    settings().AvailableBlessings:ForEach(function(key, value)
        if key:get().TagName:ToString() == tag then
            found = value:get()
        end
    end)
    return found
end

local function statue_rows()
    local rows = {}
    for tag, deity in pairs(registered) do
        rows[tag] = deity.statue_name
    end
    return rows
end

local function icon_rows()
    local rows = {}
    for tag, deity in pairs(registered) do
        rows[tag] = deity.icon
    end
    return rows
end

local function model_rows()
    local rows = {}
    for tag, deity in pairs(registered) do
        rows[tag] = deity.model
    end
    return rows
end

-- Whether the player has a blessing of the deity equipped.
local function blessed_by(player, deity_tag)
    local equipped = util.list(util.safe(function()
        return player:GetEquippedItems({}, {})
    end))
    for _, item in ipairs(equipped) do
        local is_deity_blessing = util.safe(function()
            return item.ItemTag.TagName:ToString():sub(1, #BLESSING_FAMILY) == BLESSING_FAMILY
                and item.PrayerTag.TagName:ToString() == deity_tag
        end)
        if is_deity_blessing then
            return true
        end
    end
    return false
end

-- Counts a boss's death for each player blessed by one of this Lua state's deities, as the game does for its own.
local function count_boss_kill()
    if not require("sgmod.player").is_host() then
        return
    end
    for _, player in ipairs(require("sgmod.unlocks").players()) do
        for tag, deity in pairs(registered) do
            if tags.registered(deity.kills_tag, KILLS_PARENT) and blessed_by(player, tag) then
                player:ServerAddProgressionTag(tags.struct(deity.kills_tag), 1, -1, true)
                log.core:info("counted a boss kill for %s", tag)
            end
        end
    end
end

-- Gives statues the looks and prompts of the deities this Lua state added, and has a prayer offer their blessings.
local function watch()
    if watching then
        return
    end
    watching = true
    require("sgmod.construct").on_construct(game_paths.classes.prayer_statue, function(statue)
        require("sgmod.string_tables").write(STATUE_TABLE, statue_rows())
        require("sgmod.string_tables").write(MODEL_TABLE, model_rows())
        -- A statue made from a level's template takes its saved maps after it is constructed.
        require("sgmod.timer").after_frames(1, function()
            if not util.valid(statue) then
                return
            end
            for tag, deity in pairs(registered) do
                statue.PrayerTagToText:Add(tags.struct(tag), FText(deity.prompt))
            end
        end)
    end)
    local shows_icons = require("sgmod.capabilities").edited_copy(ICON_PAK)
    require("sgmod.hooks").blueprint(game_paths.assets.blessing_choice_set_deity, {
        after = function(context)
            if shows_icons then
                require("sgmod.string_tables").write(ICON_TABLE, icon_rows())
            end
            local screen = context:get()
            for tag, deity in pairs(registered) do
                screen.PrayerToKillsForTag:Add(tags.struct(tag), tags.struct(deity.kills_tag))
            end
        end,
    })
    require("sgmod.events").on("enemy_died", function(event)
        if event.is_boss then
            count_boss_kill()
        end
    end)
    require("sgmod.offers").watch("blessing_choices")
    require("sgmod.unload").add(function()
        for _, deity in pairs(registered) do
            deity.handle:remove()
        end
    end)
end

--- Takes the deity out of the game's settings. Statues already standing keep it. Safe to call more than once.
function AddedDeity:remove()
    if not self.active then
        return
    end
    self.active = false
    registered[self.tag] = nil
    catalog.remove(self.tag)
    pcall(function()
        settings().AvailableBlessings:Remove(tags.struct(self.tag))
    end)
end

--- Every problem with a deity's options; empty when they are valid.
---@param options any
---@return string[]
function Deities.problems(options)
    local problems = {}
    if type(options) ~= "table" then
        return { "must be a table of options" }
    end
    local known = {
        id = true,
        name = true,
        statue = true,
        blessings = true,
        prompt = true,
        icon = true,
        symbol = true,
        model = true,
    }
    for key in pairs(options) do
        if not known[key] then
            problems[#problems + 1] = string.format("unknown field %q", tostring(key))
        end
    end
    if not require("sgmod.register.kinds").is_id(options.id) then
        problems[#problems + 1] = "id must be a letter, then letters, digits and underscores"
    end
    if type(options.name) ~= "string" or options.name == "" then
        problems[#problems + 1] = "name must be text"
    end
    if not STATUES[options.statue] then
        problems[#problems + 1] = "statue must be one of dream, heretic, keeper, matriarch, reflection, tree"
    end
    if options.prompt ~= nil and (type(options.prompt) ~= "string" or options.prompt == "") then
        problems[#problems + 1] = "prompt must be text"
    end
    for _, field in ipairs({ "icon", "symbol" }) do
        local path = options[field]
        if path ~= nil and (type(path) ~= "string" or not path:find("^/.+%.")) then
            problems[#problems + 1] = field
                .. ' must be a texture\'s full path, such as "/Game/Mods/MyMod/T_Icon.T_Icon"'
        end
    end
    if options.model ~= nil and (type(options.model) ~= "string" or not options.model:find("^/.+%.")) then
        problems[#problems + 1] =
            'model must be a static mesh\'s full path, such as "/Game/Mods/MyMod/SM_Statue.SM_Statue"'
    end
    local blessings = options.blessings
    if type(blessings) ~= "table" or #blessings == 0 then
        problems[#problems + 1] = "blessings must be a list with at least one item"
    else
        for _, reference in ipairs(blessings) do
            if type(reference) ~= "string" or reference == "" then
                problems[#problems + 1] = 'blessings must hold ids or "<kind>:<id>"'
                break
            end
        end
    end
    return problems
end

--- Deities.deity for the named mod, with options already checked by Deities.problems.
---@param owner string
---@param options SG.DeityOptions
---@return SG.AddedDeity? deity
---@return string? err
function Deities.add(owner, options)
    local id = tags.owner(owner) .. "_" .. options.id
    local tag = PARENT .. "." .. id
    if registered[tag] then
        return nil, string.format("%s already added the deity %s", owner, options.id)
    end
    if not require("sgmod.capabilities").edited_copy(STATUE_PAK) then
        return nil, "SGMod's edited prayer statue is not installed for this version of the game"
    end
    if not tags.registered(tag, PARENT) then
        local declared, err = tags.declare(owner, tag)
        if not declared then
            return nil, string.format("could not write the tag file for %s: %s", tag, tostring(err))
        end
        return nil, tag .. " is new; the game registers it when it next starts"
    end
    local kills_tag = KILLS_PARENT .. "." .. id
    if not tags.registered(kills_tag, KILLS_PARENT) then
        local declared, err = tags.declare(owner, kills_tag)
        if not declared then
            log.core:warn("could not write the tag file for %s: %s", kills_tag, tostring(err))
        end
    end
    local like = catalog.by_id(options.statue) --[[@as SG.Deity]]
    local ok, err = pcall(function()
        local source = blessings_entry(like.tag)
        if not source then
            error("the game's settings have no entry for " .. like.tag)
        end
        -- With an entry the game picks the deity for statues and starts its prayer. The entry lists no blessings:
        -- a mod's items have no asset ids, and sg.offers fills the prayer's empty list from the catalog.
        settings().AvailableBlessings:Add(tags.struct(tag), source)
        local entry = blessings_entry(tag)
        entry.Blessings:Empty()
        entry.StrongerCursesBlessings:Empty()
        entry.Enabled = true
    end)
    if not ok then
        return nil, string.format("could not add the deity %s: %s", options.id, tostring(err))
    end
    local offers = {}
    for index, reference in ipairs(options.blessings) do
        offers[index] = reference:find(":", 1, true) and reference
            or ("blessing:" .. tags.owner(owner) .. "_" .. reference)
    end
    local icon = options.icon or like.blessing_icon
    catalog.add({
        id = id,
        name = options.name,
        tag = tag,
        symbol = options.symbol or like.symbol,
        blessing_icon = icon,
        mod = owner,
    }, offers)
    local handle = setmetatable({ active = true, id = id, tag = tag, owner = owner }, AddedDeity)
    registered[tag] = {
        handle = handle,
        statue_name = like.tag:match("[^.]+$"),
        kills_tag = kills_tag,
        icon = icon,
        model = options.model,
        prompt = options.prompt or PROMPT:format(options.name),
    }
    watch()
    log.core:info("added the deity %s for %s", tag, owner)
    return handle
end

--- Adds a prayer deity. The game then picks it for statues like its own deities, and praying at its statue offers
--- its blessings. Its tag is Gameplay.Prayer.<Mod>_<id>, which the game knows from its next start.
--- Needs SGMod's edited copy of the game's prayer statue, which each SGMod release has for one version of the game.
---@param options SG.DeityOptions
---@return SG.AddedDeity? deity
---@return string? err
function Deities.deity(options)
    arguments.check("sg.register.deity", "options", options, "table")
    local problems = Deities.problems(options)
    if #problems > 0 then
        error("sg.register.deity: " .. table.concat(problems, "; "), 2)
    end
    return Deities.add(require("sgmod.mod").find_name() or "unknown", options)
end

return Deities
