--- Game-thread timers on UE4SS delayed actions, owned by one mod and run under its guard.

local guard = require("sgmod.guard")
local log = require("sgmod.log")

---@class SG.Timer
---@field handle integer? The UE4SS delayed-action handle.
---@field cancelled boolean
local Timer = {}
Timer.__index = Timer

--- Stops the timer. Safe to call more than once and from inside its own callback.
function Timer:cancel()
    if self.cancelled then
        return
    end
    self.cancelled = true
    if self.handle then
        pcall(CancelDelayedAction, self.handle)
    end
end

--- True until the timer is cancelled or, for a one-shot timer, has fired.
---@return boolean
function Timer:is_active()
    return not self.cancelled
end

---@class SG.Scheduler
---@field owner SG.Owner
---@field timers table<SG.Timer, true>
local Scheduler = {}
Scheduler.__index = Scheduler

local Timers = {}

--- Creates a scheduler whose timers are owned by owner and cancelled when it is disabled.
---@param owner SG.Owner
---@return SG.Scheduler
function Timers.new(owner)
    local scheduler = setmetatable({ owner = owner, timers = {} }, Scheduler)
    guard.on_release(function(released_owner)
        if released_owner == owner then
            scheduler:cancel_all()
        end
    end)
    return scheduler
end

local function logger_for(owner)
    return (owner and owner.log) or log.core
end

local function start(scheduler, schedule, amount, fn, repeats, label)
    local timer = setmetatable({ cancelled = false }, Timer)

    local function fire()
        if timer.cancelled then
            return
        end
        if not repeats then
            timer.cancelled = true
            scheduler.timers[timer] = nil
        end
        guard.call(scheduler.owner, label, fn)
    end

    local ok, handle = pcall(schedule, amount, fire)
    if not ok then
        timer.cancelled = true
        logger_for(scheduler.owner):error("%s: could not schedule: %s", label, tostring(handle))
        return timer
    end
    timer.handle = handle
    scheduler.timers[timer] = true
    return timer
end

local function frames_available(scheduler, label)
    if EngineTickAvailable then
        return true
    end
    logger_for(scheduler.owner):error("%s: frame timers need the EngineTick hook, which is unavailable", label)
    return false
end

local function inactive_timer()
    return setmetatable({ cancelled = true }, Timer)
end

--- Calls fn on the game thread every period_ms milliseconds.
---@param period_ms integer
---@param fn fun()
---@return SG.Timer
function Scheduler:every(period_ms, fn)
    return start(self, LoopInGameThreadWithDelay, period_ms, fn, true, "every")
end

--- Calls fn once on the game thread after delay_ms milliseconds.
---@param delay_ms integer
---@param fn fun()
---@return SG.Timer
function Scheduler:after(delay_ms, fn)
    return start(self, ExecuteInGameThreadWithDelay, delay_ms, fn, false, "after")
end

--- Calls fn on the game thread every frames frames. Inactive if the EngineTick hook is unavailable.
---@param frames integer
---@param fn fun()
---@return SG.Timer
function Scheduler:every_frames(frames, fn)
    if not frames_available(self, "every_frames") then
        return inactive_timer()
    end
    return start(self, LoopInGameThreadAfterFrames, frames, fn, true, "every_frames")
end

--- Calls fn once on the game thread after frames frames. Inactive if the EngineTick hook is unavailable.
---@param frames integer
---@param fn fun()
---@return SG.Timer
function Scheduler:after_frames(frames, fn)
    if not frames_available(self, "after_frames") then
        return inactive_timer()
    end
    return start(self, ExecuteInGameThreadAfterFrames, frames, fn, false, "after_frames")
end

--- Cancels every active timer this scheduler created.
function Scheduler:cancel_all()
    for timer in pairs(self.timers) do
        timer:cancel()
    end
    self.timers = {}
end

--- Number of active timers this scheduler created.
---@return integer
function Scheduler:count()
    local active = 0
    for timer in pairs(self.timers) do
        if not timer.cancelled then
            active = active + 1
        end
    end
    return active
end

return Timers
