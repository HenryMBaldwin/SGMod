--- File locations used by SGMod, relative to Binaries/Win64, which is UE4SS's working directory.

-- Tests set SGMOD_ROOT to a temporary directory.
local root = rawget(_G, "SGMOD_ROOT") or "ue4ss/Mods/SGMod"

local Paths = {
    --- The SGMod folder.
    root = root,
    --- Folder holding one subfolder per SG mod.
    mods = root .. "/mods",
    --- Folder for log files.
    logs = root .. "/logs",
    --- File that enables or disables SG mods.
    load_order = root .. "/mods.txt",
}

return Paths
