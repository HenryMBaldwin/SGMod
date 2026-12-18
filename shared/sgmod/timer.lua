--- Game-thread timers on UE4SS delayed actions. Errors in callbacks are reported and the timer keeps running.

local log = require("sgmod.log")
local report = require("sgmod.report")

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

local Timers = {}

local function check_count(value, minimum, name, function_name)
    if math.type(value) ~= "integer" or value < minimum then
        error(string.format("sg.timer.%s: %s must be an integer of at least %d", function_name, name, minimum), 3)
    end
end

local function start(schedule, amount, fn, repeats, label)
    local timer = setmetatable({ cancelled = false }, Timer)
    local protected = report.protect(fn, label)
    timer.handle = schedule(amount, function()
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
---@return SG.Timer
function Timers.after(delay_ms, fn)
    check_count(delay_ms, 0, "delay_ms", "after")
    return start(ExecuteInGameThreadWithDelay, delay_ms, fn, false, report.label("timer.after", 2))
end

--- Calls fn on the game thread every period_ms milliseconds.
---@param period_ms integer
---@param fn fun()
---@return SG.Timer
function Timers.every(period_ms, fn)
    check_count(period_ms, 1, "period_ms", "every")
    return start(LoopInGameThreadWithDelay, period_ms, fn, true, report.label("timer.every", 2))
end

--- Calls fn once on the game thread after the given number of frames. Inactive without the EngineTick hook.
---@param frames integer
---@param fn fun()
---@return SG.Timer
function Timers.after_frames(frames, fn)
    check_count(frames, 1, "frames", "after_frames")
    local label = report.label("timer.after_frames", 2)
    if not frames_available(label) then
        return setmetatable({ cancelled = true }, Timer)
    end
    return start(ExecuteInGameThreadAfterFrames, frames, fn, false, label)
end

--- Calls fn on the game thread every given number of frames. Inactive without the EngineTick hook.
---@param frames integer
---@param fn fun()
---@return SG.Timer
function Timers.every_frames(frames, fn)
    check_count(frames, 1, "frames", "every_frames")
    local label = report.label("timer.every_frames", 2)
    if not frames_available(label) then
        return setmetatable({ cancelled = true }, Timer)
    end
    return start(LoopInGameThreadAfterFrames, frames, fn, true, label)
end

return Timers
