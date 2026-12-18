--- File locations used by SGCore, relative to Binaries/Win64, which is UE4SS's working directory.

-- Tests set SGCORE_ROOT to a temporary directory.
local root = rawget(_G, "SGCORE_ROOT") or "ue4ss/Mods/SGCore"

local Paths = {
    --- The SGCore mod folder.
    root = root,
    --- Folder holding one subfolder per SG mod.
    mods = root .. "/mods",
    --- Folder for log files.
    logs = root .. "/logs",
    --- File that enables or disables SG mods.
    load_order = root .. "/mods.txt",
}

return Paths
