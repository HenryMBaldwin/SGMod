local guard = require("sgmod.guard")
local log = require("sgmod.log")

local M = {}
M.BASE_MS = 50
M.now = 0
M.frame = 0

local subs = {}
local started = false

local function add(ms, fn, owner, once)
    local s = { period = math.max(ms or 0, M.BASE_MS), fn = fn, owner = owner, once = once }
    s.due = once and (M.now + (ms or 0)) or M.now
    subs[#subs + 1] = s
    return s
end

-- Period is rounded up to BASE_MS; fn(now_ms) runs on the game thread.
function M.every(ms, fn, owner)
    return add(ms, fn, owner, false)
end

function M.after(ms, fn, owner)
    return add(ms, fn, owner, true)
end

function M.cancel(s)
    if s then s.dead = true end
end

function M.step()
    M.now = M.now + M.BASE_MS
    M.frame = M.frame + 1
    local n = #subs
    for i = 1, n do
        local s = subs[i]
        if not s.dead and M.now >= s.due then
            if s.once then s.dead = true else s.due = M.now + s.period end
            guard.call(s.owner, "tick", s.fn, M.now)
        end
    end
    local live = {}
    for _, s in ipairs(subs) do
        if not s.dead then live[#live + 1] = s end
    end
    subs = live
end

function M.count()
    return #subs
end

function M.start()
    if started then return true end
    if not EngineTickAvailable then
        log.core:error("EngineTick unavailable; shared tick not started")
        return false
    end
    LoopInGameThreadWithDelay(M.BASE_MS, M.step)
    started = true
    return true
end

guard.on_release(function(owner)
    for _, s in ipairs(subs) do
        if s.owner == owner then s.dead = true end
    end
end)

return M
