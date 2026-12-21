--- Adds what every enabled mod's content.json declares, in the order their manifests' dependencies set.

local from_file = require("sgmod.register.from_file")
local json = require("sgmod.core.json")
local log = require("sgmod.log")
local paths = require("sgmod.core.paths")
local util = require("sgmod.core.util")

local Loader = {}

---@class SG.ModFolder
---@field folder string
---@field files table<string, true> Lowercase names of the files directly in the folder.
---@field has_scripts boolean Whether it has scripts/main.lua, which makes it a Lua mod.

---@class SG.ContentMod
---@field folder string
---@field name string The manifest's name, or the folder's when it has no manifest.
---@field dependencies string[] Names of the mods it depends on.
---@field data_only boolean
---@field position integer? Its line in mods.txt, which orders mods that don't depend on each other.

---@class SG.ModsTxtEntry
---@field enabled boolean
---@field position integer

-- UE4SS's listing of the Mods folder: entries keyed by name, with __files lists.
local function mods_listing()
    local directories = IterateGameDirectories()
    for key, root in pairs(directories or {}) do
        if type(root) == "table" and not tostring(key):match("^__") then
            local node = root.Binaries and root.Binaries.Win64
            for segment in paths.mods_directory:gmatch("[^/]+") do
                node = node and node[segment]
            end
            if node then
                return node
            end
        end
    end
    return nil
end

local function file_names(directory)
    local names = {}
    for _, file in pairs(directory.__files or {}) do
        if type(file) == "table" and file.__name then
            names[tostring(file.__name):lower()] = true
        end
    end
    return names
end

--- The folders in a UE4SS directory listing of the Mods folder.
---@param listing table? Defaults to the real Mods folder.
---@return SG.ModFolder[]
function Loader.mod_folders(listing)
    listing = listing or mods_listing()
    local folders = {}
    for name, directory in pairs(listing or {}) do
        name = tostring(name)
        if type(directory) == "table" and not name:match("^__") and name:lower() ~= "shared" then
            local scripts = directory.scripts or directory.Scripts
            folders[#folders + 1] = {
                folder = name,
                files = file_names(directory),
                has_scripts = scripts ~= nil and file_names(scripts)["main.lua"] == true,
            }
        end
    end
    table.sort(folders, function(a, b)
        return a.folder < b.folder
    end)
    return folders
end

--- The mods mods.txt lists, by folder name: whether it switches each on, and its position, as UE4SS reads it.
---@return table<string, SG.ModsTxtEntry>
function Loader.mods_txt()
    local states = {}
    local position = 0
    local text = util.read_file(paths.mods_directory .. "/mods.txt") or ""
    for line in text:gmatch("[^\r\n]+") do
        local stripped = line:gsub(" ", "")
        if not line:find(";", 1, true) and #line > 4 then
            local name, value = stripped:match("^([^:]*)"), stripped:match(":([^:]*)$")
            if name and value and not states[name] then
                position = position + 1
                states[name] = { enabled = value:sub(1, 1) == "1", position = position }
            end
        end
    end
    return states
end

-- The mod name in a Thunderstore dependency string, Owner-Name-1.2.3.
local function dependency_name(dependency)
    return type(dependency) == "string" and dependency:match("^[^-]+%-([^-]+)%-") or nil
end

local function read_manifest(folder)
    local path = paths.mods_directory .. "/" .. folder .. "/manifest.json"
    local text = util.read_file(path)
    if not text then
        return {}
    end
    local manifest, err = json.decode(text)
    if err or type(manifest) ~= "table" then
        return nil, path .. ": " .. (err or "expected an object")
    end
    return manifest
end

--- The enabled folders with a content.json: switched on in mods.txt or holding an enabled.txt.
---@param folders SG.ModFolder[]
---@param switched table<string, SG.ModsTxtEntry> From Loader.mods_txt.
---@return SG.ContentMod[] mods
---@return string[] problems
function Loader.content_mods(folders, switched)
    local mods, problems, seen = {}, {}, {}
    for _, folder in ipairs(folders) do
        local listed = switched[folder.folder]
        local enabled = (listed and listed.enabled) or folder.files["enabled.txt"] == true
        if enabled and folder.files["content.json"] then
            local manifest, err = read_manifest(folder.folder)
            if not manifest then
                problems[#problems + 1] = err
            else
                local name = type(manifest.name) == "string" and manifest.name or folder.folder
                if seen[name] then
                    problems[#problems + 1] = string.format(
                        "%s and %s are both named %s; skipping %s",
                        seen[name],
                        folder.folder,
                        name,
                        folder.folder
                    )
                else
                    seen[name] = folder.folder
                    local dependencies = {}
                    for _, dependency in ipairs(type(manifest.dependencies) == "table" and manifest.dependencies or {}) do
                        dependencies[#dependencies + 1] = dependency_name(dependency)
                    end
                    mods[#mods + 1] = {
                        folder = folder.folder,
                        name = name,
                        dependencies = dependencies,
                        data_only = not folder.has_scripts,
                        position = listed and listed.position,
                    }
                end
            end
        end
    end
    return mods, problems
end

--- Sorts mods so each comes after the mods it depends on, breaking ties by mods.txt position, then name.
--- Dependencies on mods without content are ignored; mods in a dependency cycle go last, by name.
---@param mods SG.ContentMod[]
---@return SG.ContentMod[] ordered
---@return string? cycle Names of the mods in a cycle.
function Loader.order(mods)
    local by_name, waiting_on, dependents = {}, {}, {}
    for _, mod in ipairs(mods) do
        by_name[mod.name] = mod
    end
    for _, mod in ipairs(mods) do
        waiting_on[mod.name] = 0
        dependents[mod.name] = dependents[mod.name] or {}
        for _, dependency in ipairs(mod.dependencies) do
            if by_name[dependency] and dependency ~= mod.name then
                waiting_on[mod.name] = waiting_on[mod.name] + 1
                dependents[dependency] = dependents[dependency] or {}
                table.insert(dependents[dependency], mod.name)
            end
        end
    end
    local ready = {}
    for name, count in pairs(waiting_on) do
        if count == 0 then
            ready[#ready + 1] = name
        end
    end
    local ordered, placed = {}, {}
    -- Unlisted mods come after listed ones.
    local function before(a, b)
        local position_a = by_name[a].position or math.huge
        local position_b = by_name[b].position or math.huge
        if position_a ~= position_b then
            return position_a < position_b
        end
        return a < b
    end
    while #ready > 0 do
        table.sort(ready, function(a, b)
            return before(b, a)
        end)
        local name = table.remove(ready)
        ordered[#ordered + 1] = by_name[name]
        placed[name] = true
        for _, dependent in ipairs(dependents[name]) do
            waiting_on[dependent] = waiting_on[dependent] - 1
            if waiting_on[dependent] == 0 then
                ready[#ready + 1] = dependent
            end
        end
    end
    local cycle = {}
    for name in pairs(by_name) do
        if not placed[name] then
            cycle[#cycle + 1] = name
        end
    end
    table.sort(cycle)
    for _, name in ipairs(cycle) do
        ordered[#ordered + 1] = by_name[name]
    end
    return ordered, #cycle > 0 and table.concat(cycle, ", ") or nil
end

--- Reads every enabled mod's content.json now: declares its unlocks, adds its drops, and adds its items and edits
--- once the catalog is ready.
---@param listing table? A UE4SS listing of the Mods folder; defaults to the real one.
---@return SG.ContentMod[] loaded The mods whose files passed their checks, in load order.
function Loader.run(listing)
    local mods, problems = Loader.content_mods(Loader.mod_folders(listing), Loader.mods_txt())
    for _, problem in ipairs(problems) do
        log.core:error("%s", problem)
    end
    local ordered, cycle = Loader.order(mods)
    if cycle then
        log.core:warn("these mods depend on each other, so they load by name: %s", cycle)
    end
    local batches, loaded = {}, {}
    for _, mod in ipairs(ordered) do
        local path = paths.mods_directory .. "/" .. mod.folder .. "/content.json"
        local sections = {}
        for _, dependency in ipairs(mod.dependencies) do
            sections[dependency] = true
        end
        local content, err = from_file.read(path, sections)
        if content then
            from_file.register_unlocks_and_drops(mod.name, content)
            batches[#batches + 1] = {
                mod = mod,
                path = path,
                entries = content.items,
                edits = content.edits,
                enemies = content.enemies,
                curses = content.curses,
                encounters = content.encounters,
                deities = content.deities,
            }
            loaded[#loaded + 1] = mod
        else
            log.core:error("%s", err)
        end
    end
    if #loaded > 0 then
        local names = {}
        for i, mod in ipairs(loaded) do
            names[i] = mod.name
        end
        log.core:info("loading content from %s", table.concat(names, ", "))
    end
    require("sgmod.unlocks").keep_ledger()
    require("sgmod.defaults").keep()
    require("sgmod.events").on("catalog_ready", function()
        for _, batch in ipairs(batches) do
            from_file.register(batch.mod.name, batch.path, batch.entries)
            from_file.edit(batch.mod.name, batch.path, batch.edits)
            from_file.edit_enemies(batch.mod.name, batch.path, batch.enemies)
            from_file.add_curses(batch.mod.name, batch.path, batch.curses)
            from_file.add_encounters(batch.mod.name, batch.encounters)
            from_file.add_deities(batch.mod.name, batch.path, batch.deities)
        end
    end)
    return loaded
end

return Loader
