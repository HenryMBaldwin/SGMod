-- SGBuildOverlay: a read-only HUD view of the local player's current build.

local sg = require("sgmod")

local mod = sg.mod({
    config = {
        key = "F7",
    },
})

local panel = sg.ui.panel({
    anchor = "top_right",
    visible = mod.state.visible ~= false,
})

local function deity_name(item)
    local deity = item.deity and sg.content.deities.by_id(item.deity)
    return deity and deity.name or nil
end

local function item_line(item)
    local details = {}
    if item.rarity then
        details[#details + 1] = item.rarity
    end
    local deity = deity_name(item)
    if deity then
        details[#details + 1] = deity
    end
    return item.name .. (#details > 0 and " (" .. table.concat(details, ", ") .. ")" or "")
end

local function refresh()
    local lines = { "Build" }
    local items = sg.player.equipped_items()
    if #items == 0 then
        lines[#lines + 1] = "No equipped items"
    else
        for _, item in ipairs(items) do
            lines[#lines + 1] = item_line(item)
        end
    end
    panel:set_lines(lines)
end

sg.input.bind(mod.config.key, function()
    panel:toggle()
    mod.state.visible = panel.visible
    mod:save_state()
end)

sg.events.on("catalog_ready", refresh)
sg.events.on("item_equipped", refresh)
refresh()
