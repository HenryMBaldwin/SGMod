-- SGGameUpdate: captures game data for tools/game_update.sh without player input.

---@diagnostic disable: undefined-global

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        quit_when_complete = true,
        -- Spawns a statue group and a seed chest in the hub and checks the events they fire.
        fixtures = true,
    },
})

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"
local started_path = capture_directory .. "/started"
local catalog_path = capture_directory .. "/item_catalog.tsv"
local blessings_path = capture_directory .. "/available_blessings.tsv"
local bones_path = capture_directory .. "/player_bones.tsv"
local stances_path = capture_directory .. "/weapon_stances.tsv"
local settings_path = "/Script/NinjaGarden.Default__NG_GameplaySettings"

local finished = false

-- Frames the spawned fixtures have to fire every expected event.
local FIXTURE_WAIT_FRAMES = 300
local FIXTURE_EVENTS = { "statue_group_constructed", "statue_setup", "loot_list_generated" }
local FIXTURE_CLASSES = { "statue_group", "seed_chest" }

local fired = {}
local function count_event(name)
    return function(fields)
        local entry = fired[name] or { count = 0 }
        entry.count = entry.count + 1
        if fields.deity_tag then
            entry.detail = fields.deity_tag
        elseif fields.items then
            entry.detail = #fields.items .. " catalog items of " .. #fields.objects
        end
        fired[name] = entry
    end
end
for _, name in ipairs(FIXTURE_EVENTS) do
    sg.events.on(name, count_event(name))
end

-- Engine and library constraints checked unattended; each entry is { pass = boolean, detail = string }.
local checks = {}
local function check(name, pass, detail)
    checks[name] = { pass = pass == true, detail = detail }
end

-- Written at construction into the spawned statue group, read back after its setup.
local CONSTRUCT_WRITE_TAG = "Gameplay.Prayer.Matriarch"
local UNLOADED_ASSET = "/Game/Textures/UI/Deities/UI_HousesSymbol_Keeper_01.UI_HousesSymbol_Keeper_01"

local native_calls = 0
sg.hooks.native(sg.game.paths.functions.get_random_item, {
    after = function()
        native_calls = native_calls + 1
    end,
})

local fixtures_running = false
sg.events.on("statue_group_constructed", function(fields)
    if not fixtures_running then
        return
    end
    local ok, err = pcall(function()
        fields.group.OverrideTag_Statue1.TagName = FName(CONSTRUCT_WRITE_TAG)
    end)
    if not ok then
        check("construct_write", false, "write at construction raised: " .. tostring(err))
    end
end)

local panel = mod.config.fixtures and sg.ui.panel({ anchor = "top_right" }) or nil
if panel then
    panel:set_lines({ "SGGameUpdate", "fixture panel" })
end

local function check_panel()
    if not panel then
        return nil
    end
    local text = util.safe(function()
        return panel.widget:GetText():ToString()
    end)
    return panel.attached and text == "SGGameUpdate\nfixture panel" or (text or "not attached")
end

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

local function capture_bones()
    local controller = sg.player.controller()
    local mesh = util.safe(function()
        return controller.Pawn.Mesh
    end)
    if not util.valid(mesh) then
        return nil, "the player's pawn has no Mesh"
    end
    local rows = { "index\tbone\tparent" }
    local ok, err = pcall(function()
        for index = 0, mesh:GetNumBones() - 1 do
            local name = mesh:GetBoneName(index)
            rows[#rows + 1] = table.concat({ index, name:ToString(), mesh:GetParentBone(name):ToString() }, "\t")
        end
    end)
    if not ok then
        return nil, "could not read the bones: " .. tostring(err)
    end
    local written, write_error = util.write_file(bones_path, table.concat(rows, "\n") .. "\n")
    if not written then
        return nil, tostring(write_error)
    end
    return #rows - 1
end

-- An asset's path as "<package>.<name>", or "" for none.
local function asset_path(object)
    if not util.valid(object) then
        return ""
    end
    return (object:GetFullName():gsub("^%S+ ", ""))
end

-- Writes how each weapon is held: its first actor's socket and transform, its montages and its animation layers.
local function capture_stances()
    local rows = {
        "weapon\tsocket\trotation\ttranslation\tscale\tequip\tunequip\theavy_landing\tequipped_layer\tdefault_layer",
    }
    local function numbers(...)
        local parts = {}
        for index, number in ipairs({ ... }) do
            parts[index] = string.format("%.17g", number)
        end
        return table.concat(parts, " ")
    end
    local ok, err = pcall(function()
        for _, item in ipairs(sg.content.items.of_kind("weapon")) do
            ---@type any
            local instance = item.object.InstanceType
            if util.valid(instance) then
                local defaults = instance:GetCDO()
                local spawn = util.list(defaults.ActorsToSpawn)[1]
                if spawn then
                    local transform = spawn.AttachTransform
                    local rotation, translation, scale = transform.Rotation, transform.Translation, transform.Scale3D
                    rows[#rows + 1] = table.concat({
                        item.id,
                        spawn.AttachSocket:ToString(),
                        numbers(rotation.X, rotation.Y, rotation.Z, rotation.W),
                        numbers(translation.X, translation.Y, translation.Z),
                        numbers(scale.X, scale.Y, scale.Z),
                        asset_path(defaults.TreeEquipMontage),
                        asset_path(defaults.TreeUnequipMontage),
                        asset_path(defaults.HeavyLandingMontage),
                        asset_path(defaults.TreeEquippedAnimLayer),
                        asset_path(defaults.DefaultAnimLayer),
                    }, "\t")
                end
            end
        end
    end)
    if not ok then
        return nil, "could not read the weapons: " .. tostring(err)
    end
    table.sort(rows, function(a, b)
        if a:sub(1, 7) == "weapon\t" or b:sub(1, 7) == "weapon\t" then
            return a:sub(1, 7) == "weapon\t" and b:sub(1, 7) ~= "weapon\t"
        end
        return a < b
    end)
    local written, write_error = util.write_file(stances_path, table.concat(rows, "\n") .. "\n")
    if not written then
        return nil, tostring(write_error)
    end
    return #rows - 1
end

local function check_find_then_load()
    local found_before = sg.assets.find(UNLOADED_ASSET) ~= nil
    local loaded = sg.assets.load(UNLOADED_ASSET) ~= nil
    if not loaded then
        check("find_then_load", false, "LoadAsset did not make the asset findable")
    elseif found_before then
        check("find_then_load", false, "the asset was already loaded; LoadAsset path not exercised")
    else
        check("find_then_load", true, "not found before LoadAsset, found after")
    end
end

local function check_game_paths()
    local missing, total = {}, 0
    for _, group in ipairs({ "classes", "functions", "objects" }) do
        for key, path in pairs(sg.game.paths[group]) do
            total = total + 1
            if not util.valid(StaticFindObject(path)) then
                missing[#missing + 1] = group .. "." .. key
            end
        end
    end
    table.sort(missing)
    check(
        "game_paths",
        #missing == 0,
        #missing == 0 and ("all " .. total .. " paths resolve") or ("unresolved: " .. table.concat(missing, ", "))
    )
end

local function check_catalog()
    local unknown, missing_icons = {}, {}
    for _, item in ipairs(sg.content.items.all()) do
        if item.deity_tag and not item.deity then
            unknown[#unknown + 1] = item.deity_tag
        end
    end
    for _, deity in ipairs(sg.content.deities.all()) do
        for _, icon in ipairs({ deity.symbol, deity.blessing_icon }) do
            if not sg.assets.load(icon) then
                missing_icons[#missing_icons + 1] = icon
            end
        end
    end
    check(
        "deities",
        #unknown == 0 and #missing_icons == 0,
        string.format(
            "unknown deity tags: %d; icons that did not load: %s",
            #unknown,
            #missing_icons > 0 and table.concat(missing_icons, ", ") or "none"
        )
    )
    local equipped = #sg.player.equipped_objects()
    local found = #sg.player.equipped_items()
    check(
        "equipped_in_catalog",
        found == equipped,
        string.format("%d of %d equipped items in the catalog", found, equipped)
    )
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

local function finish(report)
    local saved, save_error = util.save_table(report_path, report)
    if not saved then
        mod.log:error("could not write capture report: %s", tostring(save_error))
        return
    end
    write_marker(complete_path, report.status)
    mod.log:info("capture %s, fixtures %s", report.status, tostring(report.fixture_status))

    if mod.config.quit_when_complete then
        sg.timer.after_frames(1, function()
            local quit_ok, quit_error = quit_game()
            if not quit_ok then
                mod.log:error("QuitGame probe failed: %s", tostring(quit_error))
            end
        end)
    end
end

local function missing_events()
    local missing = {}
    for _, name in ipairs(FIXTURE_EVENTS) do
        if not fired[name] then
            missing[#missing + 1] = name
        end
    end
    return missing
end

local function spawn_fixtures(report)
    local controller = sg.player.controller()
    local pawn = util.safe(function()
        return controller.Pawn
    end)
    local world = util.safe(function()
        return controller:GetWorld()
    end)
    local origin = util.safe(function()
        local location = pawn:K2_GetActorLocation()
        return { X = location.X, Y = location.Y, Z = location.Z }
    end)
    if not util.valid(world) or not origin then
        report.fixtures = { error = "no world or pawn location" }
        return {}
    end
    local spawned, actors = {}, {}
    local chest
    for index, key in ipairs(FIXTURE_CLASSES) do
        local class = sg.assets.load(sg.game.paths.classes[key])
        local location = { X = origin.X + 400 * index, Y = origin.Y, Z = origin.Z }
        local ok, actor = pcall(function()
            return world:SpawnActor(class, location, { Pitch = 0, Yaw = 0, Roll = 0 })
        end)
        spawned[key] = ok and util.valid(actor) or (ok and "invalid actor" or tostring(actor))
        if ok and util.valid(actor) then
            actors[#actors + 1] = actor
            if key == "seed_chest" then
                chest = actor
            end
        end
    end
    report.fixtures = { spawned = spawned }
    -- The chest builds its offer on interaction; this calls the same function directly.
    if chest then
        local ok, err = pcall(function()
            chest:GenerateLootList()
        end)
        report.fixtures.generate_loot_list_call = ok or tostring(err)
    end
    return actors
end

local function check_construct_write(group)
    if checks.construct_write then
        return
    end
    local tag = util.safe(function()
        return group.Statue1.ChildActor.PrayerTag.TagName:ToString()
    end)
    check("construct_write", tag == CONSTRUCT_WRITE_TAG, "Statue1 received " .. tostring(tag))
end

local function run_fixtures(report)
    report.fixture_status = "spawning"
    util.save_table(report_path, report)
    fixtures_running = true
    local actors = spawn_fixtures(report)
    fixtures_running = false
    local waited = 0
    local wait
    wait = sg.timer.every_frames(1, function()
        waited = waited + 1
        local missing = missing_events()
        if #missing > 0 and waited < FIXTURE_WAIT_FRAMES then
            return
        end
        wait:remove()
        for _, actor in ipairs(actors) do
            if util.class_name(actor) == sg.game.paths.short_name(sg.game.paths.classes.statue_group) then
                check_construct_write(actor)
            end
        end
        check("native_hook", native_calls > 0, native_calls .. " GetRandomItem calls")
        for _, actor in ipairs(actors) do
            pcall(function()
                actor:K2_DestroyActor()
            end)
        end
        report.fixtures = report.fixtures or {}
        report.fixtures.events = fired
        report.fixtures.missing = missing
        report.fixtures.frames = waited
        report.fixtures.panel = check_panel()
        report.checks = checks
        local all_pass = true
        for _, result in pairs(checks) do
            all_pass = all_pass and result.pass
        end
        report.fixture_status = #missing == 0 and report.fixtures.panel == true and all_pass and "pass" or "fail"
        finish(report)
    end)
end

local function capture()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local report = {
        status = "started",
        map = sg.player.map(),
        loaded_classes = {},
    }

    sg.timer.after_frames(1, function()
        check("timer_thread", IsInGameThread(), IsInGameThread() and "on the game thread" or "off the game thread")
    end)
    check_find_then_load()
    load_blueprint_classes(report)
    check_game_paths()
    check_catalog()
    local catalog, catalog_error = sg.content.items.dump(catalog_path)
    report.catalog = catalog ~= nil
    report.catalog_error = catalog_error
    local blessing_count, blessings_error = capture_blessings()
    report.blessing_entries = blessing_count
    report.blessings_error = blessings_error
    local bone_count, bones_error = capture_bones()
    report.player_bones = bone_count
    report.player_bones_error = bones_error
    local stance_count, stances_error = capture_stances()
    report.weapon_stances = stance_count
    report.weapon_stances_error = stances_error

    local dump_ok, dump_error = pcall(DumpAllObjects)
    report.object_dump = dump_ok
    report.object_dump_error = dump_error and tostring(dump_error) or nil
    local types_ok, types_error = pcall(GenerateLuaTypes)
    report.lua_types = types_ok
    report.lua_types_error = types_error and tostring(types_error) or nil
    report.status = report.catalog
            and report.blessing_entries
            and report.player_bones
            and report.weapon_stances
            and dump_ok
            and types_ok
            and "complete"
        or "partial"

    if mod.config.fixtures then
        run_fixtures(report)
    else
        finish(report)
    end
end

write_marker(started_path, "waiting for hub")
sg.events.on("hud_ready", capture)
sg.events.on("catalog_ready", capture)
