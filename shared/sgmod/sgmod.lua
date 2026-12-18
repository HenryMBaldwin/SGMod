--- Entry point for SG mods: require("sgmod") resolves here through UE4SS's shared/?/?.lua search path.

local Sgmod = {}

--- SDK version. Mods state the version they were written for in their definition.
Sgmod.VERSION = 1

--- Starts a mod from its definition. Not implemented yet.
function Sgmod.run()
    error("sgmod.run is not implemented yet", 2)
end

return Sgmod
