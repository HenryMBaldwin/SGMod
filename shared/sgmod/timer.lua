--- Game-thread timers on UE4SS delayed actions. Errors in callbacks are reported and the timer keeps running.

local arguments = require("sgmod.core.arguments")
local log = require("sgmod.log")
local report = require("sgmod.core.report")

---@class SG.TimerHandle
---@field active boolean True until removed or, for a one-shot timer, fired.
---@field reason string? Why the timer never started.
---@field action_id integer? The UE4SS delayed-action id.
local TimerHandle = {}
TimerHandle.__index = TimerHandle

--- Stops the timer. Safe to call more than once and from inside its own callback.
function TimerHandle:remove()
    if not self.active then
        return
    end
    self.active = false
    if self.action_id then
        pcall(CancelDelayedAction, self.action_id)
    end
end

local Timer = {}

local function check_count(function_name, name, value, minimum)
    if math.type(value) ~= "integer" or value < minimum then
        error(string.format("%s: %s must be an integer of at least %d", function_name, name, minimum), 3)
    end
end

local function start(schedule, amount, fn, repeats, label)
    local timer = setmetatable({ active = true }, TimerHandle)
    local protected = report.protect(fn, label)
    timer.action_id = schedule(amount, function()
        if not timer.active then
            return
        end
        if not repeats then
            timer.active = false
        end
        protected()
    end)
    return timer
end

-- Frame timers need UE4SS's EngineTick hook; without it they return an inactive handle with a reason.
local function refuse_without_engine_tick(label)
    if EngineTickAvailable then
        return nil
    end
    local reason = "frame timers need the EngineTick hook, which is unavailable"
    log.core:warn("%s: %s; timer not started", label, reason)
    return setmetatable({ active = false, reason = reason }, TimerHandle)
end

--- Calls fn once on the game thread after delay_ms milliseconds.
---@param delay_ms integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.after(delay_ms, fn)
    check_count("sg.timer.after", "delay_ms", delay_ms, 0)
    arguments.check("sg.timer.after", "fn", fn, "function")
    return start(ExecuteInGameThreadWithDelay, delay_ms, fn, false, report.label("timer.after", 2))
end

--- Calls fn on the game thread every period_ms milliseconds.
---@param period_ms integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.every(period_ms, fn)
    check_count("sg.timer.every", "period_ms", period_ms, 1)
    arguments.check("sg.timer.every", "fn", fn, "function")
    return start(LoopInGameThreadWithDelay, period_ms, fn, true, report.label("timer.every", 2))
end

--- Calls fn once on the game thread after the given number of frames. Inactive without the EngineTick hook.
---@param frames integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.after_frames(frames, fn)
    check_count("sg.timer.after_frames", "frames", frames, 1)
    arguments.check("sg.timer.after_frames", "fn", fn, "function")
    local label = report.label("timer.after_frames", 2)
    return refuse_without_engine_tick(label) or start(ExecuteInGameThreadAfterFrames, frames, fn, false, label)
end

--- Calls fn on the game thread every given number of frames. Inactive without the EngineTick hook.
---@param frames integer
---@param fn fun()
---@return SG.TimerHandle
function Timer.every_frames(frames, fn)
    check_count("sg.timer.every_frames", "frames", frames, 1)
    arguments.check("sg.timer.every_frames", "fn", fn, "function")
    local label = report.label("timer.every_frames", 2)
    return refuse_without_engine_tick(label) or start(LoopInGameThreadAfterFrames, frames, fn, true, label)
end

return Timer
