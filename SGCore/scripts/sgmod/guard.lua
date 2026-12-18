local log = require("sgmod.log")

local Guard = {}
Guard.MAX_ERRORS = 10

local release_handlers = {}

-- fn(owner) drops every subscription the owner holds in a module.
function Guard.on_release(fn)
    release_handlers[#release_handlers + 1] = fn
end

function Guard.release(owner)
    for _, handler in ipairs(release_handlers) do
        pcall(handler, owner)
    end
end

local function logger_for(owner)
    return (owner and owner.log) or log.core
end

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

function Guard.disable(owner, reason)
    if owner.disabled then
        return
    end
    owner.disabled = true
    logger_for(owner):error("disabled: %s", reason)
    Guard.release(owner)
end

return Guard
