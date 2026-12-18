--- Per-frame scheduling with a fallback to UE4SS's millisecond delayed actions when the EngineTick hook is missing.

local timer = require("sgmod.timer")

local Frames = {}

--- Milliseconds standing in for one frame without the EngineTick hook.
Frames.FALLBACK_MS = 16

--- Calls fn once on the next frame.
---@param fn fun()
---@return SG.TimerHandle
function Frames.next(fn)
    if EngineTickAvailable then
        return timer.after_frames(1, fn)
    end
    return timer.after(Frames.FALLBACK_MS, fn)
end

--- Calls fn every frame until the returned handle is removed.
---@param fn fun()
---@return SG.TimerHandle
function Frames.each(fn)
    if EngineTickAvailable then
        return timer.every_frames(1, fn)
    end
    return timer.every(Frames.FALLBACK_MS, fn)
end

return Frames
