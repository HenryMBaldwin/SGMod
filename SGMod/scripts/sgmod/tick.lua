--- Shared game-thread scheduler. All SG mods run their periodic work through this one loop.

local guard = require("sgmod.guard")
local log = require("sgmod.log")

---@class SG.Subscription
---@field period_ms integer
---@field due_ms integer
---@field fn fun(now_ms: integer)
---@field owner SG.Owner?
---@field run_once boolean
---@field cancelled boolean?

local Tick = {}

--- Interval between steps, in milliseconds.
Tick.BASE_MS = 50

--- SDK time in milliseconds. Advances by BASE_MS each step and is not wall-clock time.
Tick.now_ms = 0

--- Number of steps run so far.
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

--- Calls fn on the game thread every period_ms milliseconds, starting on the next step.
--- The period is rounded up to a multiple of BASE_MS.
---@param period_ms integer
---@param fn fun(now_ms: integer)
---@param owner SG.Owner? The mod that owns this subscription. The loader sets it.
---@return SG.Subscription
function Tick.every(period_ms, fn, owner)
    return subscribe(period_ms, fn, owner, false)
end

--- Calls fn once on the game thread after delay_ms milliseconds.
---@param delay_ms integer
---@param fn fun(now_ms: integer)
---@param owner SG.Owner? The mod that owns this subscription. The loader sets it.
---@return SG.Subscription
function Tick.after(delay_ms, fn, owner)
    return subscribe(delay_ms, fn, owner, true)
end

--- Stops a subscription. It is removed at the end of the current step.
---@param subscription SG.Subscription?
function Tick.cancel(subscription)
    if subscription then
        subscription.cancelled = true
    end
end

--- Runs every subscription that is due. UE4SS calls this every BASE_MS.
function Tick.step()
    Tick.now_ms = Tick.now_ms + Tick.BASE_MS
    Tick.frame = Tick.frame + 1

    -- Subscriptions added during this step wait until the next one.
    local count_before_step = #subscriptions
    for i = 1, count_before_step do
        local subscription = subscriptions[i]
        local is_due = Tick.now_ms >= subscription.due_ms
        if not subscription.cancelled and is_due then
            -- Reschedule before calling, so an error or a self-cancel leaves the right state.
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

--- Number of active subscriptions.
---@return integer
function Tick.count()
    return #subscriptions
end

--- Starts the shared loop. Returns false if UE4SS could not hook the engine tick.
---@return boolean started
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
