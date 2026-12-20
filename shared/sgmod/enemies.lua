--- The stats the game gives each kind of enemy when it spawns, and changes to them.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Enemies = {}

local KISMET = "/Script/Engine.Default__KismetSystemLibrary"

---@class SG.EnemyEdit
---@field active boolean False once removed.
---@field enemy string The enemy's class, without _C.
---@field fields table<string, number>
---@field owner string
local EnemyEdit = {}
EnemyEdit.__index = EnemyEdit

-- originals holds the game's value of each edited stat. applied lists each stat's edits, newest last.
local originals, applied = {}, {}
local unload_registered = false

local function class_name(enemy)
    return (enemy:gsub("_C$", ""))
end

-- Calls fn with the stats struct of the enemy class named enemy. Returns false and why if the game has none.
local function with_stats(enemy, fn)
    local manager = require("sgmod.find").first(game_paths.short_name(game_paths.classes.asset_manager))
    if not util.valid(manager) then
        return false, "NG_AssetManager not found"
    end
    local kismet = require("sgmod.assets").find(KISMET)
    local suffix = "." .. enemy .. "_C"
    local found = false
    manager.NPCStatsMap:ForEach(function(key, value)
        local path = kismet:Conv_SoftClassReferenceToString(key:get()):ToString()
        if path:sub(-#suffix) == suffix then
            found = true
            fn(value:get())
            return true
        end
    end)
    if not found then
        return false, "the game has no stats for an enemy class named " .. enemy
    end
    return true
end

local function write(enemy, field)
    local edits = applied[enemy][field]
    local value = #edits > 0 and edits[#edits].fields[field] or originals[enemy][field]
    local ok, err = with_stats(enemy, function(stats)
        stats[field] = value
    end)
    if not ok then
        log.core:warn("could not set %s of %s: %s", field, enemy, tostring(err))
    end
end

--- Undoes the change. Other mods' changes to the same stats stay. Safe to call more than once.
function EnemyEdit:remove()
    if not self.active then
        return
    end
    self.active = false
    for field in pairs(self.fields) do
        local edits = applied[self.enemy][field]
        for index = #edits, 1, -1 do
            if edits[index] == self then
                table.remove(edits, index)
            end
        end
        write(self.enemy, field)
    end
end

--- The named stats of an enemy class as the game holds them now, or nil and why.
---@param enemy string The enemy's class, such as "BP_Commoner".
---@param fields string[] Fields of the game's EnemyData, such as "MaxHealth".
---@return table<string, number>? stats
---@return string? err
function Enemies.stats(enemy, fields)
    arguments.check("sg.enemies.stats", "enemy", enemy, "string")
    arguments.check("sg.enemies.stats", "fields", fields, "table")
    local read = {}
    local ok, err = with_stats(class_name(enemy), function(stats)
        for _, field in ipairs(fields) do
            read[field] = stats[field]
        end
    end)
    if not ok then
        return nil, err
    end
    return read
end

--- Changes stats of an enemy class, such as MaxHealth; enemies spawned afterwards have them. Runs on the host.
--- The names are the fields of the game's EnemyData. When two mods change one stat, the later one wins.
---@param enemy string The enemy's class, such as "BP_Commoner".
---@param fields table<string, number>
---@return SG.EnemyEdit? edit
---@return string? err
function Enemies.edit(enemy, fields)
    arguments.check("sg.enemies.edit", "enemy", enemy, "string")
    arguments.check("sg.enemies.edit", "fields", fields, "table")
    for field, value in pairs(fields) do
        if type(field) ~= "string" or type(value) ~= "number" then
            error("sg.enemies.edit: fields must map stat names to numbers", 2)
        end
    end
    return Enemies.add(require("sgmod.mod").find_name() or "unknown", enemy, fields)
end

--- Enemies.edit for the named mod, with arguments already checked.
---@param owner string
---@param enemy string
---@param fields table<string, number>
---@return SG.EnemyEdit? edit
---@return string? err
function Enemies.add(owner, enemy, fields)
    enemy = class_name(enemy)
    local current, unknown = {}, nil
    local ok, err = with_stats(enemy, function(stats)
        for field in pairs(fields) do
            local value = util.safe(function()
                return stats[field]
            end)
            if type(value) ~= "number" then
                unknown = unknown or field
            end
            current[field] = value
        end
    end)
    if not ok then
        return nil, err
    end
    if unknown then
        return nil, string.format("%s has no numeric stat named %s", enemy, unknown)
    end
    local edit =
        setmetatable({ active = true, enemy = enemy, fields = util.merge(fields, {}), owner = owner }, EnemyEdit)
    originals[enemy] = originals[enemy] or {}
    applied[enemy] = applied[enemy] or {}
    for field in pairs(fields) do
        if originals[enemy][field] == nil then
            originals[enemy][field] = current[field]
        end
        local edits = applied[enemy][field] or {}
        applied[enemy][field] = edits
        if #edits > 0 and edits[#edits].owner ~= owner then
            log.core:warn("%s and %s both change %s of %s; %s wins", edits[#edits].owner, owner, field, enemy, owner)
        end
        edits[#edits + 1] = edit
        write(enemy, field)
    end
    if not unload_registered then
        unload_registered = true
        require("sgmod.unload").add(function()
            for _, by_field in pairs(applied) do
                for _, edits in pairs(by_field) do
                    for index = #edits, 1, -1 do
                        edits[index]:remove()
                    end
                end
            end
        end)
    end
    return edit
end

return Enemies
