-- Fake UE4SS globals for running the SDK under plain Lua 5.4.
local S = { printed = {}, loops = {} }

function S.install()
    S.printed = {}
    S.loops = {}
    EngineTickAvailable = true
    print = function(s) S.printed[#S.printed + 1] = s end
    LoopInGameThreadWithDelay = function(ms, fn)
        S.loops[#S.loops + 1] = { ms = ms, fn = fn }
        return #S.loops
    end
end

-- Minimal UObject: IsValid, GetFName, GetAddress, GetClass, plus given fields.
local next_addr = 0x1000
function S.object(name, class, fields)
    next_addr = next_addr + 0x10
    local o = fields or {}
    local addr, alive = next_addr, true
    local fname = { ToString = function() return name end }
    local cls = { GetFName = function() return { ToString = function() return class or "Object" end } end }
    function o:IsValid() return alive end
    function o:GetFName() return fname end
    function o:GetAddress() return addr end
    function o:GetClass() return cls end
    function o:Destroy() alive = false end
    return o
end

function S.run_loops(times)
    for _ = 1, times or 1 do
        for _, l in ipairs(S.loops) do l.fn() end
    end
end

return S
