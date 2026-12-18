-- Fake UE4SS globals for running the SDK under plain Lua 5.4.
local Stub = { printed = {}, actions = {} }

local next_handle = 0

local function check_integer(value, function_name)
    if math.type(value) ~= "integer" then
        error("No overload found for function '" .. function_name .. "'")
    end
end

local function add_action(kind, amount, fn, repeats, function_name)
    check_integer(amount, function_name)
    next_handle = next_handle + 1
    Stub.actions[next_handle] = {
        kind = kind,
        amount = amount,
        elapsed = 0,
        fn = fn,
        repeats = repeats,
        active = true,
    }
    return next_handle
end

function Stub.install()
    Stub.printed = {}
    Stub.actions = {}
    next_handle = 0
    EngineTickAvailable = true
    print = function(text)
        Stub.printed[#Stub.printed + 1] = text
    end
    ExecuteInGameThreadWithDelay = function(delay_ms, fn)
        return add_action("ms", delay_ms, fn, false, "ExecuteInGameThreadWithDelay")
    end
    LoopInGameThreadWithDelay = function(delay_ms, fn)
        return add_action("ms", delay_ms, fn, true, "LoopInGameThreadWithDelay")
    end
    ExecuteInGameThreadAfterFrames = function(frames, fn)
        return add_action("frames", frames, fn, false, "ExecuteInGameThreadAfterFrames")
    end
    LoopInGameThreadAfterFrames = function(frames, fn)
        return add_action("frames", frames, fn, true, "LoopInGameThreadAfterFrames")
    end
    Stub.uninstalled = false
    UninstallCurrentMod = function()
        Stub.uninstalled = true
    end
    CancelDelayedAction = function(handle)
        local action = Stub.actions[handle]
        if action and action.active then
            action.active = false
            return true
        end
        return false
    end
end

-- Advances fake time one unit at a time, firing due actions in creation order.
local function advance(kind, amount)
    for _ = 1, amount do
        local handles = {}
        for handle in pairs(Stub.actions) do
            handles[#handles + 1] = handle
        end
        table.sort(handles)
        for _, handle in ipairs(handles) do
            local action = Stub.actions[handle]
            if action.active and action.kind == kind then
                action.elapsed = action.elapsed + 1
                if action.elapsed >= action.amount then
                    action.elapsed = 0
                    if not action.repeats then
                        action.active = false
                    end
                    action.fn()
                end
            end
        end
    end
end

function Stub.advance_ms(milliseconds)
    advance("ms", milliseconds)
end

function Stub.advance_frames(frames)
    advance("frames", frames)
end

function Stub.active_actions()
    local count = 0
    for _, action in pairs(Stub.actions) do
        if action.active then
            count = count + 1
        end
    end
    return count
end

local next_address = 0x1000

-- Minimal UObject: IsValid, GetFName, GetAddress, GetClass, plus given fields.
function Stub.object(name, class_name, fields)
    next_address = next_address + 0x10
    local object = fields or {}
    local address, alive = next_address, true
    local fname = {
        ToString = function()
            return name
        end,
    }
    local class = {
        GetFName = function()
            return {
                ToString = function()
                    return class_name or "Object"
                end,
            }
        end,
    }
    function object:IsValid()
        return alive
    end
    function object:GetFName()
        return fname
    end
    function object:GetAddress()
        return address
    end
    function object:GetClass()
        return class
    end
    function object:Destroy()
        alive = false
    end
    return object
end

return Stub
