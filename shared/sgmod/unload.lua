--- Runs cleanup when UE4SS unloads the mod, through ModRef.OnUnload.

local arguments = require("sgmod.core.arguments")
local log = require("sgmod.log")
local report = require("sgmod.core.report")
local timer = require("sgmod.timer")

local Unload = {}

--- Milliseconds between checks that ModRef.OnUnload still runs the SDK's callbacks.
Unload.WATCH_MS = 2000

local callbacks = {}
local installed_runner

local function run_all()
    for i = #callbacks, 1, -1 do
        callbacks[i]()
    end
end

-- Installs a runner that calls the SDK's callbacks, then whatever ModRef.OnUnload held before.
local function install()
    local previous = ModRef.OnUnload
    installed_runner = function()
        run_all()
        if type(previous) == "function" then
            previous()
        end
    end
    ModRef.OnUnload = installed_runner
end

local function watch()
    if ModRef.OnUnload ~= installed_runner then
        log.core:warn("ModRef.OnUnload was replaced; use sg.on_unload instead. SGMod's cleanup still runs before it")
        install()
    end
end

--- Calls fn when the mod unloads, in reverse order of registration.
--- Assigning ModRef.OnUnload directly is unsupported: SGMod re-wraps it within WATCH_MS, best effort.
---@param fn fun()
function Unload.add(fn)
    arguments.check("sg.on_unload", "fn", fn, "function")
    callbacks[#callbacks + 1] = report.protect(fn, report.label("on_unload", 2))
    if not rawget(_G, "ModRef") then
        return
    end
    if not installed_runner then
        install()
        timer.every(Unload.WATCH_MS, watch)
    end
end

return Unload
