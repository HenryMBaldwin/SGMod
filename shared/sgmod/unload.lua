--- Runs cleanup when UE4SS unloads the mod, through ModRef.OnUnload.

local arguments = require("sgmod.core.arguments")
local report = require("sgmod.core.report")

local Unload = {}

local callbacks = {}
local installed = false

local function run_all()
    for i = #callbacks, 1, -1 do
        callbacks[i]()
    end
end

--- Calls fn when the mod unloads, in reverse order of registration.
--- UE4SS keeps one ModRef.OnUnload per mod and SGMod sets it, so use this instead of assigning it.
---@param fn fun()
function Unload.add(fn)
    arguments.check("sg.on_unload", "fn", fn, "function")
    callbacks[#callbacks + 1] = report.protect(fn, report.label("on_unload", 2))
    if not installed and rawget(_G, "ModRef") then
        installed = true
        ModRef.OnUnload = run_all
    end
end

return Unload
