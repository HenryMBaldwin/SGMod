--- Runs mod code with errors logged as tracebacks and identical repeats collapsed.

local log = require("sgmod.log")

local Report = {}

--- Seconds between summary lines for an error that keeps repeating.
Report.SUMMARY_INTERVAL_S = 10

--- Wall-clock time in seconds. Tests replace it.
Report.clock = os.time

local repeats = {}

local function first_line(text)
    return (tostring(text):match("^[^\n]*"))
end

local function log_summary(label, message, entry, now)
    log.core:error(
        "%s: same error repeated %d times in the last %d s: %s",
        label,
        entry.suppressed,
        math.floor(now - entry.window_start + 0.5),
        message
    )
end

--- Logs an error for label. Repeats of the same message are counted and summarized once per interval.
---@param label string Where the error happened, such as "timer (main.lua:12)".
---@param traceback string The error message followed by its traceback.
function Report.error(label, traceback)
    local now = Report.clock()
    local message = first_line(traceback)
    local key = label .. "\0" .. message
    local entry = repeats[key]

    if entry and now - entry.last_seen >= Report.SUMMARY_INTERVAL_S then
        if entry.suppressed > 0 then
            log_summary(label, message, entry, entry.last_seen)
        end
        entry = nil
    end

    if not entry then
        repeats[key] = { suppressed = 0, window_start = now, last_seen = now }
        log.core:error("%s: %s", label, traceback)
        return
    end

    entry.suppressed = entry.suppressed + 1
    entry.last_seen = now
    if now - entry.window_start >= Report.SUMMARY_INTERVAL_S then
        log_summary(label, message, entry, now)
        entry.suppressed = 0
        entry.window_start = now
    end
end

local function finish(label, ok, ...)
    if ok then
        return ...
    end
    Report.error(label, (...))
end

--- Wraps fn so that calling the wrapper returns all of fn's results, or nothing if fn raised an error.
---@param fn function
---@param label string Where the error happened, used in the log line.
---@return function
function Report.protect(fn, label)
    return function(...)
        return finish(label, xpcall(fn, debug.traceback, ...))
    end
end

--- A label naming the mod code that called into the SDK, such as "timer (main.lua:12)".
---@param kind string What is being registered.
---@param level integer Stack level of the mod code, counted from the caller of this function.
---@return string
function Report.label(kind, level)
    local info = debug.getinfo(level + 1, "Sl")
    if not info or not info.short_src then
        return kind
    end
    local file = info.short_src:match("[^/\\]+$") or info.short_src
    return string.format("%s (%s:%d)", kind, file, info.currentline or 0)
end

return Report
