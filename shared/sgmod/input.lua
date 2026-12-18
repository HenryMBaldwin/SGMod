--- Key binds by name, such as sg.input.bind("F7", fn, { "ctrl" }).

local arguments = require("sgmod.core.arguments")
local report = require("sgmod.core.report")

local Input = {}

local MODIFIER_NAMES = {
    ctrl = "CONTROL",
    control = "CONTROL",
    shift = "SHIFT",
    alt = "ALT",
}

---@class SG.KeyBindHandle
---@field key_name string
---@field active boolean
---@field reason string? Always nil: key binds are never refused.
local KeyBindHandle = {}
KeyBindHandle.__index = KeyBindHandle

--- Stops the callback from running. UE4SS keeps the bind registered until the mod unloads.
function KeyBindHandle:remove()
    self.active = false
end

local function resolve_key(key_name)
    local key = type(key_name) == "string" and Key[key_name:upper()]
    if not key then
        error(
            string.format(
                'sg.input.bind: unknown key %q; use a name from UE4SS\'s Key table, such as "F7"',
                tostring(key_name)
            ),
            3
        )
    end
    return key
end

local function resolve_modifiers(modifier_names)
    local modifiers = {}
    for _, modifier_name in ipairs(modifier_names) do
        local field = MODIFIER_NAMES[tostring(modifier_name):lower()]
        if not field then
            error(
                string.format("sg.input.bind: unknown modifier %q; use ctrl, shift or alt", tostring(modifier_name)),
                3
            )
        end
        modifiers[#modifiers + 1] = ModifierKey[field]
    end
    return modifiers
end

--- Calls fn on the game thread when the key is pressed while the game or the UE4SS console has focus.
--- UE4SS runs key binds on its own thread, so fn runs up to a frame after the press.
---@param key_name string A name from UE4SS's Key table, such as "F7" or "A". Case does not matter.
---@param fn fun()
---@param modifier_names string[]? Any of "ctrl", "shift", "alt".
---@return SG.KeyBindHandle
function Input.bind(key_name, fn, modifier_names)
    local key = resolve_key(key_name)
    arguments.check("sg.input.bind", "fn", fn, "function")
    arguments.check("sg.input.bind", "modifier_names", modifier_names, "table", true)
    local bind = setmetatable({ key_name = key_name, active = true }, KeyBindHandle)
    local protected = report.protect(fn, report.label("input.bind " .. key_name, 2))
    local callback = function()
        if not bind.active then
            return
        end
        if IsInGameThread() then
            protected()
        else
            ExecuteInGameThread(protected)
        end
    end
    if modifier_names and #modifier_names > 0 then
        RegisterKeyBind(key, resolve_modifiers(modifier_names), callback)
    else
        RegisterKeyBind(key, callback)
    end
    return bind
end

return Input
