--- Advisory claims on hooks that change a function's result, shared between mods through UE4SS.

local mod = require("sgmod.mod")
local unload = require("sgmod.unload")

local Claims = {}

local KEY_PREFIX = "sgmod.claim:"

local held = {}
local unload_registered = false
local own_name

-- The calling mod's name, cached on first use.
local function mod_name()
    own_name = own_name or mod.find_name() or "an unnamed mod"
    return own_name
end

local function release_all()
    for path in pairs(held) do
        Claims.release(path)
    end
end

--- The name of the mod holding the claim on path, or nil.
---@param path string
---@return string?
function Claims.holder(path)
    -- UE4SS's Types.lua omits GetSharedVariable's name parameter.
    ---@diagnostic disable-next-line: redundant-parameter
    local value = ModRef:GetSharedVariable(KEY_PREFIX .. path)
    if type(value) == "string" then
        return value
    end
    return nil
end

--- Claims path for the calling mod. Fails if another mod holds it; reclaiming your own claim succeeds.
---@param path string
---@return boolean ok
---@return string? holder The mod holding the claim, when it is not the caller.
function Claims.claim(path)
    local name = mod_name()
    local holder = Claims.holder(path)
    if holder and holder ~= name then
        return false, holder
    end
    ModRef:SetSharedVariable(KEY_PREFIX .. path, name)
    held[path] = (held[path] or 0) + 1
    if not unload_registered then
        unload_registered = true
        unload.add(release_all)
    end
    return true
end

--- Releases one claim on path held by the calling mod. The shared claim clears when the last one is released.
---@param path string
function Claims.release(path)
    local count = held[path]
    if not count then
        return
    end
    if count > 1 then
        held[path] = count - 1
        return
    end
    held[path] = nil
    if Claims.holder(path) == mod_name() then
        ModRef:SetSharedVariable(KEY_PREFIX .. path, nil)
    end
end

return Claims
