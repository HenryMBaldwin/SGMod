-- SGConstraintCheck: the engine checks that need a player, after a game or UE4SS update. just game-update covers the rest.
-- Start in the hub, press F8, play into a run, open a seed chest and pick a seed, then press F8 again.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        report_key = "F8",
    },
})
local config = mod.config

local game_paths = sg.game.paths
local PRINT_MARKER = "[SGConstraintCheck] print() from inside the GetRandomItem hook"
local NON_RUN_MAPS = {
    [game_paths.maps.hub] = true,
    [game_paths.maps.startup] = true,
    [game_paths.maps.transition] = true,
    [game_paths.maps.tutorial] = true,
}

local ORDER = { "raw_key_bind_thread", "input_bind_thread", "print_in_hook", "cursor", "local_player", "item_equipped" }

local checks = {
    raw_key_bind_thread = { status = "WAITING", hint = "press " .. config.report_key },
    input_bind_thread = { status = "WAITING", hint = "press " .. config.report_key },
    print_in_hook = { status = "WAITING", hint = "open a seed chest" },
    cursor = {
        status = "MANUAL",
        hint = "check whether the mouse cursor shows mid-run; the 2026-12-17 result: only in the start and select menus",
    },
    local_player = { status = "WAITING", hint = "load the hub, then a run" },
    item_equipped = { status = "WAITING", hint = "pick a seed or blessing" },
}

local function set(check_name, status, detail)
    local check = checks[check_name]
    if check.status == status and check.detail == detail then
        return
    end
    check.status = status
    check.detail = detail
    mod.log:info("%-12s %-20s %s", status, check_name, detail or "")
end

local function thread_detail()
    return IsInGameThread() and "on the game thread" or "off the game thread"
end

local printed = false
sg.hooks.native(game_paths.functions.get_random_item, {
    after = function()
        if printed then
            return
        end
        printed = true
        print(PRINT_MARKER .. "\n")
        mod.log:info("file log from inside the GetRandomItem hook")
        set("print_in_hook", "MANUAL", "look for this line in UE4SS.log: " .. PRINT_MARKER)
    end,
})

local maps_with_player = {}
sg.events.on("map_loaded", function(fields)
    maps_with_player[fields.map] = sg.player.state() ~= nil
    local hub = maps_with_player[game_paths.maps.hub]
    local run = false
    local seen = {}
    for map, has_state in pairs(maps_with_player) do
        seen[#seen + 1] = map .. (has_state and "" or " (no player state)")
        run = run or (has_state and not NON_RUN_MAPS[map])
    end
    table.sort(seen)
    set("local_player", (hub and run) and "PASS" or "WAITING", "player state in: " .. table.concat(seen, ", "))
end)

sg.events.on("item_equipped", function(fields)
    if fields.item then
        set("item_equipped", "PASS", fields.item.name .. " at level " .. tostring(fields.level))
    else
        set(
            "item_equipped",
            "FAIL",
            "EquipItem fired for an item the catalog does not know: " .. tostring(util.name(fields.object))
        )
    end
end)

local function report(reason)
    mod.log:info("report (%s):", reason)
    for _, check_name in ipairs(ORDER) do
        local check = checks[check_name]
        mod.log:info("  %-12s %-20s %s", check.status, check_name, check.detail or check.hint)
    end
end

RegisterKeyBind(Key[config.report_key:upper()], function()
    set("raw_key_bind_thread", "INFO", "UE4SS runs key binds " .. thread_detail())
end)

sg.input.bind(config.report_key, function()
    set("input_bind_thread", IsInGameThread() and "PASS" or "FAIL", "sg.input.bind ran " .. thread_detail())
    report(config.report_key)
end)

mod.log:info("loaded; press %s for a report", config.report_key)
