--- Runs cleanup when UE4SS unloads the mod, through ModRef.OnUnload.

local report = require("sgmod.report")

local Unload = {}

local callbacks = {}
local installed_runner

local function run_all()
    for i = #callbacks, 1, -1 do
        callbacks[i]()
    end
end

local function install()
    local ModRef = rawget(_G, "ModRef")
    if not ModRef or (installed_runner and ModRef.OnUnload == installed_runner) then
        return
    end
    local previous = ModRef.OnUnload
    installed_runner = function()
        run_all()
        if type(previous) == "function" then
            previous()
        end
    end
    ModRef.OnUnload = installed_runner
end

--- Calls fn when the mod unloads, in reverse order of registration.
--- A mod that assigns ModRef.OnUnload afterwards replaces every callback registered here.
---@param fn fun()
function Unload.add(fn)
    callbacks[#callbacks + 1] = report.protect(fn, report.label("on_unload", 2))
    install()
end

return Unload
