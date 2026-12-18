-- Relative to Binaries/Win64, UE4SS's working directory.
local root = rawget(_G, "SGCORE_ROOT") or "ue4ss/Mods/SGCore"

local Paths = {
    root = root,
    mods = root .. "/mods",
    logs = root .. "/logs",
    load_order = root .. "/mods.txt",
}

return Paths
