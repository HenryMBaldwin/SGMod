local guard = require("sgmod.guard")
local log = require("sgmod.log")

local Tick = {}
Tick.BASE_MS = 50
Tick.now_ms = 0
Tick.frame = 0

local subscriptions = {}
local started = false

local function subscribe(delay_ms, fn, owner, run_once)
    local subscription = {
        period_ms = math.max(delay_ms or 0, Tick.BASE_MS),
        fn = fn,
        owner = owner,
        run_once = run_once,
    }
    if run_once then
        subscription.due_ms = Tick.now_ms + (delay_ms or 0)
    else
        subscription.due_ms = Tick.now_ms
    end
    subscriptions[#subscriptions + 1] = subscription
    return subscription
end

-- Period is rounded up to BASE_MS; fn(now_ms) runs on the game thread.
function Tick.every(period_ms, fn, owner)
    return subscribe(period_ms, fn, owner, false)
end

function Tick.after(delay_ms, fn, owner)
    return subscribe(delay_ms, fn, owner, true)
end

function Tick.cancel(subscription)
    if subscription then
        subscription.cancelled = true
    end
end

function Tick.step()
    Tick.now_ms = Tick.now_ms + Tick.BASE_MS
    Tick.frame = Tick.frame + 1

    local count_before_step = #subscriptions
    for i = 1, count_before_step do
        local subscription = subscriptions[i]
        local is_due = Tick.now_ms >= subscription.due_ms
        if not subscription.cancelled and is_due then
            if subscription.run_once then
                subscription.cancelled = true
            else
                subscription.due_ms = Tick.now_ms + subscription.period_ms
            end
            guard.call(subscription.owner, "tick", subscription.fn, Tick.now_ms)
        end
    end

    local still_active = {}
    for _, subscription in ipairs(subscriptions) do
        if not subscription.cancelled then
            still_active[#still_active + 1] = subscription
        end
    end
    subscriptions = still_active
end

function Tick.count()
    return #subscriptions
end

function Tick.start()
    if started then
        return true
    end
    if not EngineTickAvailable then
        log.core:error("EngineTick unavailable; shared tick not started")
        return false
    end
    LoopInGameThreadWithDelay(Tick.BASE_MS, Tick.step)
    started = true
    return true
end

guard.on_release(function(owner)
    for _, subscription in ipairs(subscriptions) do
        if subscription.owner == owner then
            subscription.cancelled = true
        end
    end
end)

return Tick
