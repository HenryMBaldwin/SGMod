--- Hooks on native and Blueprint UFunctions, registered once the function is loaded.

local capabilities = require("sgmod.capabilities")
local claims = require("sgmod.claims")
local log = require("sgmod.log")
local report = require("sgmod.report")
local timer = require("sgmod.timer")

local Hooks = {}

--- Milliseconds between attempts to register hooks whose function is not loaded yet.
Hooks.RETRY_MS = 1000

-- Hooking these crashes the game: KismetArrayLibrary functions are CustomThunks.
local DENIED_PATTERNS = {
    "KismetArrayLibrary",
}

---@class SG.Hook
---@field path string
---@field active boolean False once removed or refused.
---@field registered boolean True while UE4SS holds the hook.
---@field reason string? Why the hook was refused.
---@field mutates boolean?
---@field pre_id integer?
---@field post_id integer?
---@field first_callback function?
---@field second_callback function?
---@field last_error string?
local Hook = {}
Hook.__index = Hook

---@class SG.NativeHookOptions
---@field before (fun(self: any, ...): any)? Runs before the function; a non-nil return overrides its result.
---@field after (fun(self: any, ...): any)? Runs after the function; a non-nil return overrides its result.
---@field mutates boolean? Set when a callback returns values or writes game state the function produced.

---@class SG.BlueprintHookOptions
---@field after fun(self: any, ...): any Runs after the function; a non-nil return overrides its result.
---@field mutates boolean? Set when the callback returns values or writes game state the function produced.

local pending = {}
local retry_timer

local function short_name(path)
    return path:match(":([^:]+)$") or path
end

local function try_register(hook)
    local ok, pre_id, post_id = pcall(RegisterHook, hook.path, hook.first_callback, hook.second_callback)
    if not ok or pre_id == nil then
        local message = tostring(pre_id)
        if hook.last_error ~= message then
            hook.last_error = message
            log.core:info("waiting for %s to load before hooking it", hook.path)
        end
        return false
    end
    hook.pre_id, hook.post_id, hook.registered = pre_id, post_id, true
    if hook.last_error then
        log.core:info("hooked %s", hook.path)
    end
    return true
end

local function retry_pending()
    for hook in pairs(pending) do
        if not hook.active or try_register(hook) then
            pending[hook] = nil
        end
    end
    if next(pending) == nil and retry_timer then
        retry_timer:cancel()
        retry_timer = nil
    end
end

local function queue(hook)
    pending[hook] = true
    if not retry_timer then
        retry_timer = timer.every(Hooks.RETRY_MS, retry_pending)
    end
end

local function refuse(path, reason)
    log.core:error("hook on %s refused: %s", path, reason)
    return setmetatable({ path = path, active = false, registered = false, reason = reason }, Hook)
end

local function guard_callback(hook, fn, label)
    if not fn then
        return function() end
    end
    local protected = report.protect(fn, label)
    return function(...)
        if hook.active then
            return protected(...)
        end
    end
end

local function check_path(path, function_name)
    if type(path) ~= "string" or not path:find(":", 1, true) then
        error(
            string.format(
                "sg.hooks.%s: path must be a full UFunction path, such as /Script/Module.Class:Function",
                function_name
            ),
            3
        )
    end
    for _, pattern in ipairs(DENIED_PATTERNS) do
        if path:find(pattern, 1, true) then
            error(
                string.format(
                    "sg.hooks.%s: %s cannot be hooked safely (%s functions crash the game)",
                    function_name,
                    path,
                    pattern
                ),
                3
            )
        end
    end
end

local function create(path, options, label, build_callbacks)
    if options.mutates then
        local ok, holder = claims.claim(path)
        if not ok then
            return refuse(path, holder .. " already changes this function's results")
        end
    end
    local hook = setmetatable({ path = path, active = true, registered = false, mutates = options.mutates }, Hook)
    hook.first_callback, hook.second_callback = build_callbacks(hook, label)
    if not try_register(hook) then
        queue(hook)
    end
    return hook
end

--- Hooks a native /Script/ function. Runs before, after, or both around each call.
---@param path string Full UFunction path, such as "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem".
---@param options SG.NativeHookOptions
---@return SG.Hook
function Hooks.native(path, options)
    check_path(path, "native")
    if path:sub(1, 8) ~= "/Script/" then
        error("sg.hooks.native: " .. path .. " is not a native /Script/ function; use sg.hooks.blueprint", 2)
    end
    if type(options) ~= "table" or (options.before == nil and options.after == nil) then
        error("sg.hooks.native: pass { before = fn } and/or { after = fn }", 2)
    end
    local label = report.label("hook " .. short_name(path), 2)
    return create(path, options, label, function(hook)
        return guard_callback(hook, options.before, label .. " before"),
            guard_callback(hook, options.after, label .. " after")
    end)
end

--- Hooks a Blueprint /Game/ function. Runs after each call that goes through the Blueprint interpreter.
--- Refused, with the reason logged, when this install cannot hook Blueprint functions.
---@param path string Full UFunction path, such as "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList".
---@param options SG.BlueprintHookOptions
---@return SG.Hook
function Hooks.blueprint(path, options)
    check_path(path, "blueprint")
    if path:sub(1, 8) == "/Script/" then
        error("sg.hooks.blueprint: " .. path .. " is a native function; use sg.hooks.native", 2)
    end
    if type(options) ~= "table" or type(options.after) ~= "function" or rawget(options, "before") ~= nil then
        error("sg.hooks.blueprint: pass { after = fn }; Blueprint hooks cannot run before the function", 2)
    end
    local available, reason = capabilities.blueprint_hooks()
    if not available then
        return refuse(path, reason or "Blueprint hooks are unavailable")
    end
    local label = report.label("hook " .. short_name(path), 2)
    return create(path, options, label, function(hook)
        return guard_callback(hook, options.after, label .. " after"), nil
    end)
end

--- Removes the hook and releases its claim. Safe to call more than once.
function Hook:remove()
    if not self.active then
        return
    end
    self.active = false
    pending[self] = nil
    if self.registered then
        pcall(UnregisterHook, self.path, self.pre_id, self.post_id)
        self.registered = false
    end
    if self.mutates then
        claims.release(self.path)
    end
end

return Hooks
