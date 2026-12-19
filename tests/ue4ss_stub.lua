-- Fake UE4SS globals for running the SDK under plain Lua 5.4.
local Stub = { printed = {}, actions = {}, shared_variables = {} }

local next_handle = 0

local function check_integer(value, function_name)
    if math.type(value) ~= "integer" then
        error("No overload found for function '" .. function_name .. "'")
    end
end

local function add_action(kind, amount, fn, repeats, function_name)
    check_integer(amount, function_name)
    next_handle = next_handle + 1
    Stub.actions[next_handle] = {
        kind = kind,
        amount = amount,
        elapsed = 0,
        fn = fn,
        repeats = repeats,
        active = true,
    }
    return next_handle
end

function Stub.install()
    Stub.printed = {}
    Stub.actions = {}
    next_handle = 0
    EngineTickAvailable = true
    print = function(text)
        Stub.printed[#Stub.printed + 1] = text
    end
    ExecuteInGameThreadWithDelay = function(delay_ms, fn)
        return add_action("ms", delay_ms, fn, false, "ExecuteInGameThreadWithDelay")
    end
    LoopInGameThreadWithDelay = function(delay_ms, fn)
        return add_action("ms", delay_ms, fn, true, "LoopInGameThreadWithDelay")
    end
    ExecuteInGameThreadAfterFrames = function(frames, fn)
        return add_action("frames", frames, fn, false, "ExecuteInGameThreadAfterFrames")
    end
    LoopInGameThreadAfterFrames = function(frames, fn)
        return add_action("frames", frames, fn, true, "LoopInGameThreadAfterFrames")
    end
    Stub.uninstalled = false
    UninstallCurrentMod = function()
        Stub.uninstalled = true
    end
    Stub.hooks = {}
    Stub.loaded_functions = {}
    Stub.key_binds = {}
    Stub.instances = {}
    Stub.objects = {}
    Stub.loadable = {}
    Stub.load_calls = 0
    Stub.construct_listeners = {}
    Stub.shared_variables = {}
    local next_hook_id = 0
    RegisterHook = function(path, first, second)
        if not Stub.loaded_functions[path] then
            error(
                "Tried to register a hook with Lua function '" .. path .. "' but no UFunction with that name was found."
            )
        end
        if Stub.register_returns_nil then
            return nil
        end
        next_hook_id = next_hook_id + 1
        local pre_id, post_id = next_hook_id, next_hook_id + 1000
        local is_native = path:sub(1, 8) == "/Script/"
        Stub.hooks[#Stub.hooks + 1] = {
            path = path,
            pre_id = pre_id,
            post_id = post_id,
            before = is_native and first or nil,
            after = is_native and second or first,
            active = true,
        }
        return pre_id, post_id
    end
    UnregisterHook = function(path, pre_id, post_id)
        for _, hook in ipairs(Stub.hooks) do
            if hook.path == path and hook.pre_id == pre_id and hook.post_id == post_id then
                hook.active = false
            end
        end
    end
    Key = { F5 = 0x74, F6 = 0x75, F7 = 0x76, F8 = 0x77, A = 0x41 }
    ModifierKey = { SHIFT = 0x10, CONTROL = 0x11, ALT = 0x12 }
    RegisterKeyBind = function(key, modifiers_or_fn, fn)
        local modifiers = {}
        if type(modifiers_or_fn) == "function" then
            fn = modifiers_or_fn
        else
            modifiers = modifiers_or_fn
        end
        Stub.key_binds[#Stub.key_binds + 1] = { key = key, modifiers = modifiers, fn = fn }
    end
    FindFirstOf = function(class_name)
        local found = Stub.instances[class_name]
        return found and found[1] or Stub.invalid_object()
    end
    FindAllOf = function(class_name)
        local found = Stub.instances[class_name]
        if not found or #found == 0 then
            return nil
        end
        return found
    end
    StaticFindObject = function(path)
        return Stub.objects[path] or Stub.invalid_object()
    end
    LoadAsset = function(path)
        Stub.load_calls = Stub.load_calls + 1
        if Stub.loadable[path] then
            Stub.objects[path] = Stub.loadable[path]
        end
    end
    NotifyOnNewObject = function(class_path, fn)
        Stub.construct_listeners[#Stub.construct_listeners + 1] = { class_path = class_path, fn = fn, active = true }
    end
    Stub.current_thread = 1
    Stub.key_bind_thread = 2
    GetCurrentThreadId = function()
        return Stub.current_thread
    end
    GetGameThreadId = function()
        return 1
    end
    IsInGameThread = function()
        return Stub.current_thread == 1
    end
    Stub.game_thread_calls = 0
    ExecuteInGameThread = function(fn)
        Stub.game_thread_calls = Stub.game_thread_calls + 1
        local previous = Stub.current_thread
        Stub.current_thread = 1
        fn()
        Stub.current_thread = previous
    end
    FName = function(text)
        return {
            ToString = function()
                return text
            end,
        }
    end
    FText = function(text)
        return {
            ToString = function()
                return text
            end,
        }
    end
    -- Native UMG classes are present in a running game without an explicit LoadAsset call.
    Stub.objects["/Script/UMG.TextBlock"] = Stub.object("TextBlock", "Class")
    Stub.constructed_widgets = {}
    StaticConstructObject = function(class, outer, name)
        assert(class and class:IsValid(), "StaticConstructObject needs a valid class")
        local widget = Stub.widget(name:ToString(), outer)
        Stub.constructed_widgets[#Stub.constructed_widgets + 1] = widget
        return widget
    end
    Stub.register_returns_nil = false
    ModRef = Stub.new_mod_ref()
    CancelDelayedAction = function(handle)
        local action = Stub.actions[handle]
        if action and action.active then
            action.active = false
            return true
        end
        return false
    end
end

-- Advances fake time one unit at a time, firing due actions in creation order.
local function advance(kind, amount)
    for _ = 1, amount do
        local handles = {}
        for handle in pairs(Stub.actions) do
            handles[#handles + 1] = handle
        end
        table.sort(handles)
        for _, handle in ipairs(handles) do
            local action = Stub.actions[handle]
            if action.active and action.kind == kind then
                action.elapsed = action.elapsed + 1
                if action.elapsed >= action.amount then
                    action.elapsed = 0
                    if not action.repeats then
                        action.active = false
                    end
                    action.fn()
                end
            end
        end
    end
end

function Stub.advance_ms(milliseconds)
    advance("ms", milliseconds)
end

function Stub.advance_frames(frames)
    advance("frames", frames)
end

function Stub.active_actions()
    local count = 0
    for _, action in pairs(Stub.actions) do
        if action.active then
            count = count + 1
        end
    end
    return count
end

-- A ModRef for one mod's Lua state. Every ModRef shares the process-wide shared variables.
-- Like UE4SS, it keeps an assigned OnUnload but reads it back as nil.
function Stub.new_mod_ref()
    local on_unload
    local mod_ref = {
        SetSharedVariable = function(_, name, value)
            Stub.shared_variables[name] = value
        end,
        GetSharedVariable = function(_, name)
            return Stub.shared_variables[name]
        end,
        unload = function()
            if on_unload then
                on_unload()
            end
        end,
    }
    return setmetatable(mod_ref, {
        __newindex = function(_, key, value)
            if key == "OnUnload" then
                on_unload = value
            end
        end,
    })
end

-- Wraps a value the way UE4SS passes hook arguments.
function Stub.param(value)
    return {
        get = function()
            return value
        end,
        set = function(_, new_value)
            value = new_value
        end,
    }
end

-- Calls a hooked function: before callbacks, then the original result, then after callbacks.
-- Returns the result after any overrides, as UE4SS would hand it back to the game.
function Stub.call_hook(path, original_result, ...)
    local result = original_result
    for _, hook in ipairs(Stub.hooks) do
        if hook.active and hook.path == path and hook.before then
            local override = hook.before(...)
            if override ~= nil then
                result = override
            end
        end
    end
    for _, hook in ipairs(Stub.hooks) do
        if hook.active and hook.path == path and hook.after then
            local override = hook.after(...)
            if override ~= nil then
                result = override
            end
        end
    end
    return result
end

function Stub.active_hooks(path)
    local count = 0
    for _, hook in ipairs(Stub.hooks) do
        if hook.active and (path == nil or hook.path == path) then
            count = count + 1
        end
    end
    return count
end

function Stub.press(key, modifiers)
    modifiers = modifiers or {}
    for _, bind in ipairs(Stub.key_binds) do
        if bind.key == key and #bind.modifiers == #modifiers then
            local matches = true
            for i, modifier in ipairs(modifiers) do
                matches = matches and bind.modifiers[i] == modifier
            end
            if matches then
                local previous = Stub.current_thread
                Stub.current_thread = Stub.key_bind_thread
                bind.fn()
                Stub.current_thread = previous
            end
        end
    end
end

function Stub.construct(class_path, object)
    for _, listener in ipairs(Stub.construct_listeners) do
        if listener.active and listener.class_path == class_path then
            if listener.fn(object) == true then
                listener.active = false
            end
        end
    end
end

function Stub.unload()
    ModRef.unload()
end

function Stub.invalid_object()
    return {
        IsValid = function()
            return false
        end,
    }
end

local next_address = 0x1000

-- Minimal UObject: IsValid, GetFName, GetAddress, GetClass, plus given fields.
function Stub.object(name, class_name, fields)
    next_address = next_address + 0x10
    local object = fields or {}
    local address, alive = next_address, true
    local fname = {
        ToString = function()
            return name
        end,
    }
    local class = {
        GetFName = function()
            return {
                ToString = function()
                    return class_name or "Object"
                end,
            }
        end,
    }
    function object:IsValid()
        return alive
    end
    function object:GetFName()
        return fname
    end
    function object:GetAddress()
        return address
    end
    function object:GetClass()
        return class
    end
    function object:Destroy()
        alive = false
    end
    return object
end

-- A TextBlock that records what the SDK sets on it.
function Stub.widget(name, outer)
    local widget = Stub.object(name, "TextBlock", { outer = outer, removed = false })
    function widget:SetText(text)
        self.text = text:ToString()
    end
    function widget:SetColorAndOpacity(color)
        assert(type(color) == "table", "struct parameters must be plain tables")
        self.color = color
    end
    function widget:SetVisibility(visibility)
        self.visibility = visibility
    end
    function widget:RemoveFromParent()
        self.removed = true
    end
    return widget
end

-- A W_PrimaryUILayout_C in the viewport whose overlay records added children and slot settings.
function Stub.hud()
    local overlay = Stub.object("RootOverlay", "Overlay", { children = {} })
    function overlay:AddChildToOverlay(child)
        local slot = { child = child }
        function slot:SetHorizontalAlignment(value)
            self.horizontal = value
        end
        function slot:SetVerticalAlignment(value)
            self.vertical = value
        end
        function slot:SetPadding(margin)
            assert(type(margin) == "table", "struct parameters must be plain tables")
            self.padding = margin
        end
        self.children[#self.children + 1] = slot
        return slot
    end
    local root = Stub.object("W_PrimaryUILayout_C_0", "W_PrimaryUILayout_C", { WidgetTree = { RootWidget = overlay } })
    function root:IsInViewport()
        return true
    end
    return root, overlay
end

-- Constructs a HUD the way the game does, then runs the frame in which it reaches the viewport.
function Stub.show_hud()
    local root, overlay = Stub.hud()
    Stub.instances.W_PrimaryUILayout_C = { root }
    Stub.construct(require("sgmod.game.paths").classes.hud_root, root)
    Stub.advance_frames(1)
    return root, overlay
end

return Stub
