--- Hooks on native and Blueprint UFunctions. A hook on an unloaded function registers when its class's first object is constructed.

local arguments = require("sgmod.core.arguments")
local capabilities = require("sgmod.capabilities")
local claims = require("sgmod.claims")
local log = require("sgmod.log")
local report = require("sgmod.core.report")

local Hooks = {}

-- Hooking these crashes the game: KismetArrayLibrary functions are CustomThunks.
local DENIED_PATTERNS = {
    "KismetArrayLibrary",
}

---@class SG.HookHandle
---@field path string
---@field active boolean False once removed or refused.
---@field registered boolean True while UE4SS holds the hook.
---@field reason string? Why the hook was refused.
---@field mutates boolean?
---@field pre_id integer?
---@field post_id integer?
---@field register_arguments function[]? The callbacks passed to RegisterHook after the path.
---@field last_error string?
local HookHandle = {}
HookHandle.__index = HookHandle

---@class SG.NativeHookOptions
---@field before (fun(self: any, ...): any)? Runs before the function; a non-nil return overrides its result.
---@field after (fun(self: any, ...): any)? Runs after the function; a non-nil return overrides its result.
---@field mutates boolean? Set when a callback returns values or writes game state the function produced.

---@class SG.BlueprintHookOptions
---@field after fun(self: any, ...): any Runs after the function; a non-nil return overrides its result.
---@field mutates boolean? Set when the callback returns values or writes game state the function produced.

-- Owning class path to { hooks = set of pending hooks, watcher = construction handle }.
local pending_by_class = {}

local function short_name(path)
    return path:match(":([^:]+)$") or path
end

local function try_register(hook)
    local ok, pre_id, post_id = pcall(RegisterHook, hook.path, table.unpack(hook.register_arguments, 1, 2))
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

local function owning_class(path)
    return path:match("^(.*):[^:]+$")
end

local function retry_class(class_path)
    local entry = pending_by_class[class_path]
    for hook in pairs(entry.hooks) do
        if not hook.active or try_register(hook) then
            entry.hooks[hook] = nil
        end
    end
    if next(entry.hooks) == nil then
        entry.watcher:remove()
        pending_by_class[class_path] = nil
    end
end

local function queue(hook)
    local class_path = owning_class(hook.path)
    local entry = pending_by_class[class_path]
    if not entry then
        entry = { hooks = {} }
        pending_by_class[class_path] = entry
        entry.watcher = require("sgmod.construct").on_construct(class_path, function()
            retry_class(class_path)
        end)
    end
    entry.hooks[hook] = true
end

local function refuse(path, reason)
    log.core:error("hook on %s refused: %s", path, reason)
    return setmetatable({ path = path, active = false, registered = false, reason = reason }, HookHandle)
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

-- The full path for a short or full function name, or an error at the caller's call.
local function check_path(path, function_name)
    if type(path) ~= "string" or not path:find(":", 1, true) then
        error(
            string.format(
                'sg.hooks.%s: path must be a function such as "NG_PlayerState:EquipItem", or a full path',
                function_name
            ),
            3
        )
    end
    local full_path, err = require("sgmod.game.paths").function_path(path)
    if not full_path then
        error(string.format("sg.hooks.%s: %s", function_name, err), 3)
    end
    path = full_path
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
    return path
end

-- Claims the function when the hook mutates. Returns a refused handle if another mod holds the claim.
local function new_hook(path, options)
    if options.mutates then
        local ok, holder = claims.claim(path)
        if not ok then
            return refuse(path, holder .. " already changes this function's results")
        end
    end
    return setmetatable({ path = path, active = true, registered = false, mutates = options.mutates }, HookHandle)
end

local function start(hook, register_arguments)
    hook.register_arguments = register_arguments
    if not try_register(hook) then
        queue(hook)
    end
    return hook
end

--- Hooks a native /Script/ function. Runs before, after, or both around each call.
---@param path SG.FunctionName|string Such as "NG_PlayerState:EquipItem", or a full path for any other function.
---@param options SG.NativeHookOptions
---@return SG.HookHandle
function Hooks.native(path, options)
    path = check_path(path, "native")
    if path:sub(1, 8) ~= "/Script/" then
        error("sg.hooks.native: " .. path .. " is not a native /Script/ function; use sg.hooks.blueprint", 2)
    end
    arguments.check("sg.hooks.native", "options", options, "table")
    arguments.check("sg.hooks.native", "options.before", options.before, "function", true)
    arguments.check("sg.hooks.native", "options.after", options.after, "function", true)
    if options.before == nil and options.after == nil then
        error("sg.hooks.native: pass { before = fn } and/or { after = fn }", 2)
    end
    local label = report.label("hook " .. short_name(path), 2)
    local hook = new_hook(path, options)
    if not hook.active then
        return hook
    end
    return start(hook, {
        guard_callback(hook, options.before, label .. " before"),
        guard_callback(hook, options.after, label .. " after"),
    })
end

--- Hooks a Blueprint /Game/ function. Runs after each call that goes through the Blueprint interpreter.
--- Refused, with the reason logged, when this install cannot hook Blueprint functions.
---@param path SG.FunctionName|string Such as "BP_SeedChoice_Base_C:GenerateLootList", or a full path.
---@param options SG.BlueprintHookOptions
---@return SG.HookHandle
function Hooks.blueprint(path, options)
    path = check_path(path, "blueprint")
    if path:sub(1, 8) == "/Script/" then
        error("sg.hooks.blueprint: " .. path .. " is a native function; use sg.hooks.native", 2)
    end
    arguments.check("sg.hooks.blueprint", "options", options, "table")
    if rawget(options, "before") ~= nil then
        error("sg.hooks.blueprint: Blueprint hooks cannot run before the function; pass { after = fn }", 2)
    end
    arguments.check("sg.hooks.blueprint", "options.after", options.after, "function")
    local available, reason = capabilities.blueprint_hooks()
    if not available then
        return refuse(path, reason or "Blueprint hooks are unavailable")
    end
    local label = report.label("hook " .. short_name(path), 2)
    local hook = new_hook(path, options)
    if not hook.active then
        return hook
    end
    return start(hook, { guard_callback(hook, options.after, label .. " after") })
end

--- Removes the hook and releases its claim. Safe to call more than once.
function HookHandle:remove()
    if not self.active then
        return
    end
    self.active = false
    local entry = pending_by_class[owning_class(self.path)]
    if entry and entry.hooks[self] then
        entry.hooks[self] = nil
        if next(entry.hooks) == nil then
            entry.watcher:remove()
            pending_by_class[owning_class(self.path)] = nil
        end
    end
    if self.registered then
        pcall(UnregisterHook, self.path, self.pre_id, self.post_id)
        self.registered = false
    end
    if self.mutates then
        claims.release(self.path)
    end
end

return Hooks
