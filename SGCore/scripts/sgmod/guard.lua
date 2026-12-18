--- Per-mod error isolation. A mod that keeps failing is disabled without affecting the others.

local log = require("sgmod.log")

---@class SG.Owner
---@field log SG.Logger?
---@field errors integer?
---@field disabled boolean?

local Guard = {}

--- Errors an owner may raise before it is disabled.
Guard.MAX_ERRORS = 10

local release_handlers = {}

--- Registers a handler that drops every subscription an owner holds in a module.
---@param fn fun(owner: SG.Owner)
function Guard.on_release(fn)
    release_handlers[#release_handlers + 1] = fn
end

--- Drops every subscription the owner holds, in every module.
---@param owner SG.Owner
function Guard.release(owner)
    for _, handler in ipairs(release_handlers) do
        pcall(handler, owner)
    end
end

local function logger_for(owner)
    return (owner and owner.log) or log.core
end

--- Calls fn and returns its result. On error, logs it, counts it against the owner and returns nil.
---@param owner SG.Owner? The mod to charge errors to. Nil logs to SGCore.
---@param label string Context for the error message, such as "tick".
---@param fn function
---@param ... any Arguments passed to fn.
---@return any
function Guard.call(owner, label, fn, ...)
    if owner and owner.disabled then
        return nil
    end
    local ok, result = pcall(fn, ...)
    if ok then
        return result
    end
    logger_for(owner):error("%s: %s", label, tostring(result))
    if owner then
        owner.errors = (owner.errors or 0) + 1
        if owner.errors >= Guard.MAX_ERRORS then
            Guard.disable(owner, "too many errors")
        end
    end
    return nil
end

--- Disables an owner and releases all of its subscriptions.
---@param owner SG.Owner
---@param reason string Written to the owner's log.
function Guard.disable(owner, reason)
    if owner.disabled then
        return
    end
    owner.disabled = true
    logger_for(owner):error("disabled: %s", reason)
    Guard.release(owner)
end

return Guard
