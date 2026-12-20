--- Encounters between a run's stages: a room, an actor in the game's event room, or both.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local log = require("sgmod.log")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local Encounters = {}

local KISMET = "/Script/Engine.Default__KismetSystemLibrary"
local EVENT_TABLE = "/Game/Data/EventData.EventData"
local LEVEL_TABLE = "/Game/Data/LevelData.LevelData"
-- Game rows copied for a new row's other fields: an event with no requirements, and a neutral event room.
local EVENT_TEMPLATE = "Blacksmith"
local ROOM_TEMPLATE = "BlacksmithEventRoom"
local NO_NAME = "None"

---@class SG.EncounterOptions
---@field id string Unique within the mod: letters, digits and underscores.
---@field room string? A map in the mod's pak to load as the room, such as "/Game/Mods/MyMod/L_Shrine.L_Shrine".
---@field actor string? An actor Blueprint class the game spawns at the room's event spot.
---@field weight number? How often the game picks it; the game's own are mostly 1. Default 1.

---@class SG.Encounter
---@field active boolean False once removed.
---@field name string Its row name, <Mod>_<id>.
---@field options SG.EncounterOptions
---@field owner string
local Encounter = {}
Encounter.__index = Encounter

local registered = {}
local started = false

local function kismet()
    return assets.find(KISMET)
end

-- Writes the encounter's rows into the game's tables, which the game reloads for each run.
local function apply(encounter)
    local options = encounter.options
    local ok, err = pcall(function()
        local events = assets.load(EVENT_TABLE)
        events:AddRow(encounter.name, events:FindRow(EVENT_TEMPLATE))
        local row = events:FindRow(encounter.name)
        row.Weight = options.weight or 1.0
        row.LevelNameRef = FName(options.room and encounter.name or NO_NAME)
        if options.actor then
            row.SoftClassRef = kismet():Conv_SoftClassPathToSoftClassRef(kismet():MakeSoftClassPath(options.actor))
        end
        if options.room then
            local levels = assets.load(LEVEL_TABLE)
            levels:AddRow(encounter.name, levels:FindRow(ROOM_TEMPLATE))
            levels:FindRow(encounter.name).LevelSoftRef =
                kismet():Conv_SoftObjPathToSoftObjRef(kismet():MakeSoftObjectPath(options.room))
        end
    end)
    if not ok then
        log.core:warn("could not add the encounter %s: %s", encounter.name, tostring(err))
    end
end

local function apply_all()
    if not require("sgmod.player").is_host() then
        return
    end
    for _, encounter in pairs(registered) do
        apply(encounter)
    end
end

--- Takes the encounter out of the game's tables. Safe to call more than once.
function Encounter:remove()
    if not self.active then
        return
    end
    self.active = false
    registered[self.name] = nil
    pcall(function()
        assets.load(EVENT_TABLE):RemoveRow(self.name)
        if self.options.room then
            assets.load(LEVEL_TABLE):RemoveRow(self.name)
        end
    end)
end

--- Adds an encounter the game can pick for the room between a run's stages. Runs on the host.
--- With room, the game loads that map as the room. With actor, it spawns that actor at the room's event spot.
---@param options SG.EncounterOptions
---@return SG.Encounter
function Encounters.encounter(options)
    local api = "sg.register.encounter"
    arguments.check(api, "options", options, "table")
    if type(options.id) ~= "string" or not options.id:match("^[%w_]+$") then
        error(api .. ": options.id must be letters, digits and underscores", 2)
    end
    arguments.check(api, "options.room", options.room, "string", true)
    arguments.check(api, "options.actor", options.actor, "string", true)
    arguments.check(api, "options.weight", options.weight, "number", true)
    if not options.room and not options.actor then
        error(api .. ": pass room, actor or both", 2)
    end
    if options.weight and options.weight < 0 then
        error(api .. ": options.weight must not be negative", 2)
    end
    return Encounters.add(require("sgmod.mod").find_name() or "unknown", options)
end

--- Encounters.encounter for the named mod, with options already checked.
---@param owner string
---@param options SG.EncounterOptions
---@return SG.Encounter
function Encounters.add(owner, options)
    local name = tags.owner(owner) .. "_" .. options.id
    if registered[name] then
        registered[name]:remove()
    end
    local encounter =
        setmetatable({ active = true, name = name, options = util.merge(options, {}), owner = owner }, Encounter)
    registered[name] = encounter
    if not started then
        started = true
        require("sgmod.events").on("map_loaded", apply_all)
        require("sgmod.unload").add(function()
            for _, each in pairs(registered) do
                each:remove()
            end
        end)
    end
    apply_all()
    return encounter
end

return Encounters
