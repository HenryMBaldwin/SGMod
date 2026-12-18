local log = require("sgmod.log")

local M = {}
M.MAX_ERRORS = 10

local releasers = {}

-- fn(owner) drops every subscription the owner holds in a module.
function M.on_release(fn)
    releasers[#releasers + 1] = fn
end

function M.release(owner)
    for _, fn in ipairs(releasers) do pcall(fn, owner) end
end

local function logger(owner)
    return (owner and owner.log) or log.core
end

function M.call(owner, what, fn, ...)
    if owner and owner.disabled then return nil end
    local ok, r = pcall(fn, ...)
    if ok then return r end
    logger(owner):error("%s: %s", what, tostring(r))
    if owner then
        owner.errors = (owner.errors or 0) + 1
        if owner.errors >= M.MAX_ERRORS then M.disable(owner, "too many errors") end
    end
    return nil
end

function M.disable(owner, reason)
    if owner.disabled then return end
    owner.disabled = true
    logger(owner):error("disabled: %s", reason)
    M.release(owner)
end

return M
