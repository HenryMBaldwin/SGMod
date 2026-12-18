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

return Ui
