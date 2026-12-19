--- Sections of other mods' content.json files that a mod reads for itself, keyed by its own name.

local arguments = require("sgmod.core.arguments")
local json = require("sgmod.core.json")
local log = require("sgmod.log")
local paths = require("sgmod.core.paths")
local util = require("sgmod.core.util")

local Sections = {}

---@class SG.ContentSection
---@field mod string The name of the mod whose content.json holds the section.
---@field folder string That mod's folder, under the Mods folder.
---@field value any The section, decoded from JSON.

--- The section called name in every enabled mod's content.json, in load order.
--- A mod lists its section for another mod under that mod's name, with that mod in its manifest's dependencies.
---@param name string Usually the reading mod's own name.
---@param listing table? A UE4SS listing of the Mods folder; defaults to the real one.
---@return SG.ContentSection[]
function Sections.read(name, listing)
    arguments.check("sg.content.section", "name", name, "string")
    local loader = require("sgmod.loader")
    local mods = loader.content_mods(loader.mod_folders(listing), loader.mods_txt())
    local ordered = loader.order(mods)
    local sections = {}
    for _, mod in ipairs(ordered) do
        local path = paths.mods_directory .. "/" .. mod.folder .. "/content.json"
        local document, err = json.decode(util.read_file(path) or "")
        if err or type(document) ~= "table" then
            log.core:warn("sg.content.section: skipped %s: %s", path, err or "expected an object")
        elseif document[name] ~= nil then
            sections[#sections + 1] = { mod = mod.name, folder = mod.folder, value = document[name] }
        end
    end
    return sections
end

return Sections
