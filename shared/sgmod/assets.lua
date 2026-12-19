--- Loads assets and other objects by full path, caching the result.

local arguments = require("sgmod.core.arguments")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Assets = {}

local cache = {}
local reported_missing = {}

--- The object at path if it is already in memory, or nil. Never loads.
---@param path string Full object path, such as "/Game/UI/T_Icon.T_Icon".
---@return any?
function Assets.find(path)
    arguments.check("sg.assets.find", "path", path, "string")
    local cached = cache[path]
    if cached and util.valid(cached) then
        return cached
    end
    local object = StaticFindObject(path)
    if util.valid(object) then
        cache[path] = object
        return object
    end
    cache[path] = nil
    return nil
end

-- Loads through the engine's soft object paths, which also reach assets in mod paks: UE4SS LoadAsset looks only in
-- the asset registry, and mod paks are not in it.
local function load_blocking(path)
    local library = StaticFindObject(game_paths.objects.system_library)
    if not util.valid(library) then
        return
    end
    ---@cast library UKismetSystemLibrary
    local ok, err = pcall(function()
        -- The generated types leave out return values, so the soft path reads as nil.
        ---@diagnostic disable-next-line: param-type-mismatch
        library:LoadAsset_Blocking(library:Conv_SoftObjPathToSoftObjRef(library:MakeSoftObjectPath(path)))
    end)
    if not ok then
        log.core:warn("could not load %s: %s", path, tostring(err))
    end
end

--- The object at path, loading it first if needed, or nil if it does not exist.
--- Finds assets in mod paks as well as the game's.
--- Call from the game thread: a hook, a timer or a key bind.
---@param path string Full object path, such as "/Game/UI/T_Icon.T_Icon".
---@return any?
function Assets.load(path)
    arguments.check("sg.assets.load", "path", path, "string")
    local object = Assets.find(path)
    if object then
        return object
    end
    local ok, err = pcall(LoadAsset, path)
    if not ok then
        log.core:warn("could not load %s: %s", path, tostring(err))
    end
    object = Assets.find(path)
    if not object then
        load_blocking(path)
        object = Assets.find(path)
    end
    if not object and not reported_missing[path] then
        reported_missing[path] = true
        log.core:warn("asset not found: %s", path)
    end
    return object
end

return Assets
