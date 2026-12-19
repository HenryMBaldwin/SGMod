--- Gameplay tags: the game's tag struct, whether a tag is registered, and the tag files the game reads at startup.

local game_paths = require("sgmod.game.paths")
local paths = require("sgmod.core.paths")
local util = require("sgmod.core.util")

local Tags = {}

local TAGS_HEADER = "[/Script/GameplayTags.GameplayTagsList]\n"

--- The game's FGameplayTag for a tag name.
---@param name string
---@return table
function Tags.struct(name)
    return { TagName = FName(name) }
end

--- The names of the tags in a TArray of FGameplayTag.
---@param tags any
---@return string[]
function Tags.names(tags)
    local names = {}
    for _, tag in ipairs(util.list(tags)) do
        names[#names + 1] = tag.TagName:ToString()
    end
    return names
end

--- Whether the game knows the tag, as itself or under parent.
---@param tag string
---@param parent string
---@return boolean
function Tags.registered(tag, parent)
    return util.safe(function()
        ---@diagnostic disable-next-line: undefined-field
        return StaticFindObject(game_paths.objects.tag_library):MatchesTag(Tags.struct(tag), Tags.struct(parent), false)
    end) == true
end

--- The part of a mod name that can go in a tag: letters, digits and underscores.
---@param mod_name string
---@return string
function Tags.owner(mod_name)
    return (mod_name:gsub("[^%w_]", "_"))
end

--- Lists the tag in the mod's tag file, which the game reads at its next startup.
---@param mod_name string
---@param tag string
---@return boolean ok
---@return string? err
function Tags.declare(mod_name, tag)
    local file = paths.tags_directory .. "/SGMod_" .. mod_name .. ".ini"
    local contents = util.read_file(file) or TAGS_HEADER
    local line = string.format('GameplayTagList=(Tag="%s",DevComment="SGMod %s")', tag, mod_name)
    if contents:find(line, 1, true) then
        return true
    end
    return util.write_file(file, contents .. line .. "\n")
end

return Tags
