--- The HUD and on-screen text panels built from UMG widgets. Panels never take mouse input.

local arguments = require("sgmod.core.arguments")
local find = require("sgmod.find")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Ui = {}

-- UMG's EHorizontalAlignment and EVerticalAlignment: 0 is Fill, not Left or Top.
local ALIGN_LEFT_TOP, ALIGN_CENTER, ALIGN_RIGHT_BOTTOM = 1, 2, 3
local VISIBILITY_COLLAPSED, VISIBILITY_HIT_TEST_INVISIBLE = 1, 3

local ANCHORS = {
    top_left = { ALIGN_LEFT_TOP, ALIGN_LEFT_TOP },
    top = { ALIGN_CENTER, ALIGN_LEFT_TOP },
    top_right = { ALIGN_RIGHT_BOTTOM, ALIGN_LEFT_TOP },
    left = { ALIGN_LEFT_TOP, ALIGN_CENTER },
    center = { ALIGN_CENTER, ALIGN_CENTER },
    right = { ALIGN_RIGHT_BOTTOM, ALIGN_CENTER },
    bottom_left = { ALIGN_LEFT_TOP, ALIGN_RIGHT_BOTTOM },
    bottom = { ALIGN_CENTER, ALIGN_RIGHT_BOTTOM },
    bottom_right = { ALIGN_RIGHT_BOTTOM, ALIGN_RIGHT_BOTTOM },
}

---@alias SG.Anchor "top_left"|"top"|"top_right"|"left"|"center"|"right"|"bottom_left"|"bottom"|"bottom_right"

---@class SG.PanelOptions
---@field anchor SG.Anchor? Default "top_left".
---@field padding number? Distance from the screen edge in pixels. Default 24.
---@field color { R: number, G: number, B: number, A: number }? Text color, 0 to 1 per channel. Default white.
---@field visible boolean? Default true.

---@class SG.Panel
---@field active boolean False once removed.
---@field attached boolean True while the panel's widget is on the HUD.
---@field visible boolean
---@field lines string[]
---@field anchor SG.Anchor
---@field padding number
---@field color { R: number, G: number, B: number, A: number }
---@field widget any? The TextBlock while attached.
---@field hud_handle SG.EventHandle
local Panel = {}
Panel.__index = Panel

local widget_count = 0

--- The live HUD root widget (W_PrimaryUILayout_C in the viewport), or nil.
---@return any?
function Ui.root()
    for _, widget in ipairs(find.all(game_paths.short_name(game_paths.classes.hud_root))) do
        if util.safe(function()
            return widget:IsInViewport()
        end) then
            return widget
        end
    end
    return nil
end

function Panel:refresh()
    if not self.attached or not util.valid(self.widget) then
        return
    end
    local widget, text = self.widget, table.concat(self.lines, "\n")
    local ok, err = pcall(function()
        widget:SetText(FText(text))
        widget:SetColorAndOpacity({ SpecifiedColor = self.color, ColorUseRule = 0 })
        widget:SetVisibility(self.visible and VISIBILITY_HIT_TEST_INVISIBLE or VISIBILITY_COLLAPSED)
    end)
    if not ok then
        log.core:warn("sg.ui panel: could not update its widget: %s", tostring(err))
    end
end

function Panel:attach(root)
    if not self.active then
        return
    end
    if self.attached and util.valid(self.widget) then
        pcall(function()
            self.widget:RemoveFromParent()
        end)
    end
    self.attached = false
    local ok, err = pcall(function()
        local overlay = root.WidgetTree.RootWidget
        widget_count = widget_count + 1
        local widget = StaticConstructObject(
            StaticFindObject(game_paths.classes.text_block),
            root,
            FName("SGModPanel" .. widget_count)
        )
        local slot = overlay:AddChildToOverlay(widget)
        local horizontal, vertical = table.unpack(ANCHORS[self.anchor])
        slot:SetHorizontalAlignment(horizontal)
        slot:SetVerticalAlignment(vertical)
        slot:SetPadding({ Left = self.padding, Top = self.padding, Right = self.padding, Bottom = self.padding })
        self.widget = widget
    end)
    if not ok then
        log.core:warn("sg.ui panel: could not attach to the HUD: %s", tostring(err))
        return
    end
    self.attached = true
    self:refresh()
end

--- Replaces the panel's text, one string per line.
---@param lines any[] Values are converted with tostring, one per line.
function Panel:set_lines(lines)
    arguments.check("panel:set_lines", "lines", lines, "table")
    local copied = {}
    for i, line in ipairs(lines) do
        copied[i] = tostring(line)
    end
    self.lines = copied
    self:refresh()
end

--- Shows or hides the panel.
---@param visible boolean
function Panel:set_visible(visible)
    arguments.check("panel:set_visible", "visible", visible, "boolean")
    self.visible = visible
    self:refresh()
end

--- Flips the panel between shown and hidden.
function Panel:toggle()
    self:set_visible(not self.visible)
end

--- Takes the panel off the HUD for good. Safe to call more than once.
function Panel:remove()
    if not self.active then
        return
    end
    self.active = false
    self.hud_handle:remove()
    if self.attached and util.valid(self.widget) then
        pcall(function()
            self.widget:RemoveFromParent()
        end)
    end
    self.attached = false
end

--- A text panel on the HUD. It attaches when the HUD appears and again each time the HUD is recreated.
---@param options SG.PanelOptions?
---@return SG.Panel
function Ui.panel(options)
    arguments.check("sg.ui.panel", "options", options, "table", true)
    options = options or {}
    local anchor = options.anchor or "top_left"
    if not ANCHORS[anchor] then
        error("sg.ui.panel: unknown anchor " .. tostring(anchor), 2)
    end
    arguments.check("sg.ui.panel", "options.padding", options.padding, "number", true)
    arguments.check("sg.ui.panel", "options.color", options.color, "table", true)
    arguments.check("sg.ui.panel", "options.visible", options.visible, "boolean", true)
    local panel = setmetatable({
        active = true,
        attached = false,
        anchor = anchor,
        padding = options.padding or 24,
        color = options.color or { R = 1, G = 1, B = 1, A = 1 },
        visible = options.visible ~= false,
        lines = {},
    }, Panel)
    panel.hud_handle = require("sgmod.events").on("hud_ready", function(fields)
        panel:attach(fields.root)
    end)
    return panel
end

local UI_LIBRARY = "/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"
local MENU_LAYER = "UI.Layer.GameMenu"
local WIDGET_LIBRARY = "/Script/UMG.Default__WidgetBlueprintLibrary"

--- Opens a screen of a widget class, such as one from your pak, on the local player's menu layer, as the game opens
--- its own menus. Returns the screen's widget, or nil and why not.
---@param class_path string A widget class's full path, such as "/Game/Mods/MyMod/W_Picker.W_Picker_C".
---@return any? screen
---@return string? err
function Ui.push(class_path)
    require("sgmod.core.arguments").check("sg.ui.push", "class_path", class_path, "string")
    local class = require("sgmod.assets").load(class_path)
    local controller = require("sgmod.player").controller() --[[@as any]]
    if not util.valid(class) then
        return nil, "no widget class at " .. class_path
    end
    if not controller then
        return nil, "no local player yet"
    end
    local library = require("sgmod.assets").find(UI_LIBRARY) --[[@as any]]
    local ok, screen = pcall(function()
        return library:PushContentToLayer_ForPlayer(
            controller.Player,
            require("sgmod.core.tags").struct(MENU_LAYER),
            class
        )
    end)
    if not ok or not util.valid(screen) then
        return nil, "the game did not open " .. class_path .. (ok and "" or (": " .. tostring(screen)))
    end
    return screen
end

--- Makes a widget of a class, such as a row from your pak, to add to a panel of a screen with the panel's AddChild.
--- Returns the widget, or nil and why not.
---@param class_path string A widget class's full path, such as "/Game/Mods/MyMod/W_Row.W_Row_C".
---@return any? widget
---@return string? err
function Ui.create(class_path)
    require("sgmod.core.arguments").check("sg.ui.create", "class_path", class_path, "string")
    local class = require("sgmod.assets").load(class_path)
    local controller = require("sgmod.player").controller()
    if not util.valid(class) then
        return nil, "no widget class at " .. class_path
    end
    if not controller then
        return nil, "no local player yet"
    end
    local library = require("sgmod.assets").find(WIDGET_LIBRARY) --[[@as any]]
    local ok, widget = pcall(function()
        return library:Create(controller, class, controller)
    end)
    if not ok or not util.valid(widget) then
        return nil, "the game did not make " .. class_path .. (ok and "" or (": " .. tostring(widget)))
    end
    return widget
end

--- Closes a screen opened with Ui.push.
---@param screen any
function Ui.close(screen)
    if util.valid(screen) then
        screen:DeactivateWidget()
    end
end

local CLICK_EVENT = "BP_OnClicked"
-- Each watched widget's functions by its event and address, and the hook on each widget class's event.
local event_handlers = {}
local event_hooks = {}

-- The path of the widget's class, or the nearest Blueprint above it, whose graph handles the event.
local function event_class(widget, event)
    local class = widget:GetClass()
    while util.valid(class) do
        local path = class:GetFullName():gsub("^%S+ ", "")
        if path:sub(1, 8) == "/Script/" then
            return nil
        end
        if util.valid(StaticFindObject(path .. ":" .. event)) then
            return path
        end
        class = util.safe(function()
            return class:GetSuperStruct()
        end)
    end
    return nil
end

---@class SG.WidgetEventHandle
---@field active boolean False once removed.
---@field key string
---@field fn fun(widget: any)
local WidgetEventHandle = {}
WidgetEventHandle.__index = WidgetEventHandle

--- Stops the function being called. Safe to call more than once.
function WidgetEventHandle:remove()
    if not self.active then
        return
    end
    self.active = false
    local list = event_handlers[self.key] or {}
    for index, handler in ipairs(list) do
        if handler == self then
            table.remove(list, index)
            break
        end
    end
end

--- Calls fn each time one of a widget's Blueprint events runs, such as "BP_OnHovered" on a button of a screen opened
--- with Ui.push. The widget's Blueprint must have the event in its graph: UE4SS sees an event only where a Blueprint
--- handles it.
---@param widget any A widget whose class is a Blueprint.
---@param event string The event's function name, such as "BP_OnClicked".
---@param fn fun(widget: any)
---@return SG.WidgetEventHandle? handle
---@return string? err
function Ui.on(widget, event, fn)
    arguments.check("sg.ui.on", "event", event, "string")
    arguments.check("sg.ui.on", "fn", fn, "function")
    if not util.valid(widget) then
        error("sg.ui.on: widget must be a live widget", 2)
    end
    local class_path = event_class(widget, event)
    if not class_path then
        return nil,
            string.format(
                "%s has no %s event in its graph or its parents', so it can't be watched",
                tostring(util.name(widget:GetClass())),
                event
            )
    end
    local hook_path = class_path .. ":" .. event
    if not event_hooks[hook_path] then
        event_hooks[hook_path] = require("sgmod.hooks").blueprint(hook_path, {
            after = function(context)
                local source = context:get()
                for _, handler in ipairs(event_handlers[event .. "@" .. tostring(util.address(source))] or {}) do
                    handler.fn(source)
                end
            end,
        })
    end
    local key = event .. "@" .. tostring(util.address(widget) or "none")
    local handle = setmetatable({ active = true, key = key, fn = fn }, WidgetEventHandle)
    local list = event_handlers[key] or {}
    event_handlers[key] = list
    list[#list + 1] = handle
    return handle
end

--- Calls fn each time the player clicks a button on a screen, such as one opened with Ui.push.
--- The button's Blueprint must have the event On Clicked (BP_OnClicked) in its graph, which the game's own button
--- Blueprints lack.
---@param button any A button widget whose class is a Blueprint.
---@param fn fun(button: any)
---@return SG.WidgetEventHandle? handle
---@return string? err
function Ui.on_click(button, fn)
    arguments.check("sg.ui.on_click", "fn", fn, "function")
    if not util.valid(button) then
        error("sg.ui.on_click: button must be a live widget", 2)
    end
    return Ui.on(button, CLICK_EVENT, fn)
end

return Ui
