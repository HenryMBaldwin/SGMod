-- SGGameUpdate: captures game data for tools/game_update.sh without player input.

---@diagnostic disable: undefined-global

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        poll_ms = 500,
        quit_delay_ms = 1000,
        quit_when_complete = true,
    },
})

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"
local started_path = capture_directory .. "/started"
local catalog_path = capture_directory .. "/item_catalog.tsv"
local blessings_path = capture_directory .. "/available_blessings.tsv"
local settings_path = "/Script/NinjaGarden.Default__NG_GameplaySettings"

local finished = false

local function write_marker(path, text)
    local ok, err = util.write_file(path, text .. "\n")
    if not ok then
        mod.log:error("could not write %s: %s", path, tostring(err))
    end
    return ok
end

local function field(object, name)
    object = util.unwrap(object)
    return util.safe(function()
        return object[name]
    end)
end

local function name_text(name)
    return util.safe(function()
        return name:ToString()
    end) or ""
end

local function object_path(object)
    object = util.unwrap(object)
    local asset_type = name_text(field(field(object, "PrimaryAssetType"), "Name"))
    local asset_name = name_text(field(object, "PrimaryAssetName"))
    if asset_type ~= "" and asset_name ~= "" then
        return asset_type .. ":" .. asset_name
    end
    local full_name = util.safe(function()
        return object:GetFullName()
    end)
    return full_name and full_name:gsub("^[^%s]+%s+", "") or tostring(object)
end

local function tag_name(tag)
    tag = util.unwrap(tag)
    return util.safe(function()
        return tag.TagName:ToString()
    end) or ""
end

local function cell(value)
    local text = tostring(value or ""):gsub("[\t\r\n]", " ")
    return text
end

local function capture_blessings()
    local settings = sg.assets.find(settings_path)
    if not settings then
        return nil, "NG_GameplaySettings is not loaded"
    end

    local rows = { "prayer_tag\tenabled\tlist\tindex\tvalue" }
    local available = field(settings, "AvailableBlessings")
    if available == nil then
        return nil, "NG_GameplaySettings.AvailableBlessings is unavailable"
    end

    local entry_count = 0
    local ok, err = pcall(function()
        available:ForEach(function(prayer_tag, entry)
            entry_count = entry_count + 1
            local tag = tag_name(prayer_tag)
            entry = util.unwrap(entry)
            local enabled = field(entry, "Enabled") and "true" or "false"
            for _, list_name in ipairs({ "Blessings", "StrongerCursesBlessings" }) do
                for index, value in ipairs(util.list(field(entry, list_name))) do
                    value = util.unwrap(value)
                    rows[#rows + 1] = table.concat({
                        cell(tag),
                        enabled,
                        list_name,
                        index,
                        cell(object_path(value)),
                    }, "\t")
                end
            end
        end)
    end)
    if not ok then
        return nil, "could not iterate AvailableBlessings: " .. tostring(err)
    end
    if entry_count == 0 then
        return nil, "AvailableBlessings had no entries"
    end
    local written, write_error = util.write_file(blessings_path, table.concat(rows, "\n") .. "\n")
    if not written then
        return nil, tostring(write_error)
    end
    return entry_count
end

local function load_blueprint_classes(report)
    for name, path in pairs(sg.game.paths.classes) do
        if path:sub(1, 6) == "/Game/" then
            report.loaded_classes[name] = sg.assets.load(path) ~= nil
        end
    end
end

local function quit_game()
    local system_library = sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
    local controller = sg.player.controller()
    if not system_library or not controller then
        return false, "KismetSystemLibrary or local controller is unavailable"
    end
    local ok, err = pcall(function()
        system_library:QuitGame(controller, controller, 0, true)
    end)
    return ok, err and tostring(err) or nil
end

local function capture()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.player.state() then
        return
    end
    finished = true
    local report = {
        status = "started",
        map = sg.player.map(),
        loaded_classes = {},
    }

    load_blueprint_classes(report)
    local catalog, catalog_error = sg.content.items.dump(catalog_path)
    report.catalog = catalog ~= nil
    report.catalog_error = catalog_error
    local blessing_count, blessings_error = capture_blessings()
    report.blessing_entries = blessing_count
    report.blessings_error = blessings_error

    local dump_ok, dump_error = pcall(DumpAllObjects)
    report.object_dump = dump_ok
    report.object_dump_error = dump_error and tostring(dump_error) or nil
    local types_ok, types_error = pcall(GenerateLuaTypes)
    report.lua_types = types_ok
    report.lua_types_error = types_error and tostring(types_error) or nil
    report.status = report.catalog and report.blessing_entries and dump_ok and types_ok and "complete" or "partial"

    local saved, save_error = util.save_table(report_path, report)
    if not saved then
        mod.log:error("could not write capture report: %s", tostring(save_error))
        return
    end
    write_marker(complete_path, report.status)
    mod.log:info("capture %s", report.status)

    if mod.config.quit_when_complete then
        sg.timer.after(mod.config.quit_delay_ms, function()
            local quit_ok, quit_error = quit_game()
            if not quit_ok then
                mod.log:error("QuitGame probe failed: %s", tostring(quit_error))
            end
        end)
    end
end

write_marker(started_path, "waiting for hub")
sg.timer.every(mod.config.poll_ms, capture)
