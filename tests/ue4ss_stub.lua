-- Fake UE4SS globals for running the SDK under plain Lua 5.4.
local Stub = { printed = {}, loops = {} }

function Stub.install()
    Stub.printed = {}
    Stub.loops = {}
    EngineTickAvailable = true
    print = function(text)
        Stub.printed[#Stub.printed + 1] = text
    end
    LoopInGameThreadWithDelay = function(delay_ms, fn)
        Stub.loops[#Stub.loops + 1] = { delay_ms = delay_ms, fn = fn }
        return #Stub.loops
    end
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

function Stub.run_loops(times)
    for _ = 1, times or 1 do
        for _, loop in ipairs(Stub.loops) do
            loop.fn()
        end
    end
end

return Stub
