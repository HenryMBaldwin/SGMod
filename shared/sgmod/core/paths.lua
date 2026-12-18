--- File locations for a mod, relative to Binaries/Win64, which is UE4SS's working directory.

local Paths = {}

-- Tests set SGMOD_ROOT to a temporary directory.
--- The UE4SS Mods folder.
Paths.mods_directory = rawget(_G, "SGMOD_ROOT") or "ue4ss/Mods"

--- The ue4ss folder that holds Mods, UE4SS-settings.ini and UE4SS_Signatures.
Paths.ue4ss_directory = Paths.mods_directory:match("^(.*)/[^/]+$") or "ue4ss"

--- The game's Config/Tags folder, where the game reads extra gameplay tag files at startup.
Paths.tags_directory = Paths.ue4ss_directory .. "/../../../Config/Tags"

---@class SG.ModPaths
---@field root string The mod's folder.
---@field log string The mod's log file.
---@field config string The mod's user config file.
---@field state string The mod's saved state file.

--- Paths for the mod in the folder named mod_id.
---@param mod_id string The mod's folder name under Mods.
---@return SG.ModPaths
function Paths.for_mod(mod_id)
    local root = Paths.mods_directory .. "/" .. mod_id
    return {
        root = root,
        log = root .. "/" .. mod_id .. ".log",
        config = root .. "/config.lua",
        state = root .. "/state.lua",
    }
end

return Paths
