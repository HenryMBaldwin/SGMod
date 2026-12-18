--- Game-thread timers on UE4SS delayed actions. Errors in callbacks are reported and the timer keeps running.

local log = require("sgmod.log")
local report = require("sgmod.report")

---@class SG.TimerHandle
---@field action_id integer? The UE4SS delayed-action id.
---@field cancelled boolean
local TimerHandle = {}
TimerHandle.__index = TimerHandle

--- Stops the timer. Safe to call more than once and from inside its own callback.
function TimerHandle:cancel()
    if self.cancelled then
        return
    end
    self.cancelled = true
    if self.action_id then
        pcall(CancelDelayedAction, self.action_id)
    end
end

--- True until the timer is cancelled or, for a one-shot timer, has fired.
---@return boolean
function TimerHandle:is_active()
    return not self.cancelled
end

local Timer = {}

local function check_count(value, minimum, name, function_name)
    if math.type(value) ~= "integer" or value < minimum then
        error(string.format("sg.timer.%s: %s must be an integer of at least %d", function_name, name, minimum), 3)
    end
end

local function start(schedule, amount, fn, repeats, label)
    local timer = setmetatable({ cancelled = false }, TimerHandle)
    local protected = report.protect(fn, label)
    timer.action_id = schedule(amount, function()
        if timer.cancelled then
            return
        end
        if not repeats then
            timer.cancelled = true
        end
        protected()
    end)
    return timer
end

local function inactive_timer()
    return setmetatable({ cancelled = true }, TimerHandle)
end

local function frames_available(label)
    if EngineTickAvailable then
        return true
    end
    log.core:warn("%s: frame timers need the EngineTick hook, which is unavailable; timer not started", label)
    return false
end

--- Calls fn once on the game thread after delay_ms milliseconds.
---@param delay_ms integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.after(delay_ms, fn)
    check_count(delay_ms, 0, "delay_ms", "after")
    return start(ExecuteInGameThreadWithDelay, delay_ms, fn, false, report.label("timer.after", 2))
end

--- Calls fn on the game thread every period_ms milliseconds.
---@param period_ms integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.every(period_ms, fn)
    check_count(period_ms, 1, "period_ms", "every")
    return start(LoopInGameThreadWithDelay, period_ms, fn, true, report.label("timer.every", 2))
end

--- Calls fn once on the game thread after the given number of frames. Inactive without the EngineTick hook.
---@param frames integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.after_frames(frames, fn)
    check_count(frames, 1, "frames", "after_frames")
    local label = report.label("timer.after_frames", 2)
    if not frames_available(label) then
        return inactive_timer()
    end
    return start(ExecuteInGameThreadAfterFrames, frames, fn, false, label)
end

--- Calls fn on the game thread every given number of frames. Inactive without the EngineTick hook.
---@param frames integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.every_frames(frames, fn)
    check_count(frames, 1, "frames", "every_frames")
    local label = report.label("timer.every_frames", 2)
    if not frames_available(label) then
        return inactive_timer()
    end
    return start(LoopInGameThreadAfterFrames, frames, fn, true, label)
end

return Timer
