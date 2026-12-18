-- SGConstraintCheck: re-verifies the engine constraints SGMod relies on and logs PASS/FAIL for each.
-- Start in the hub, then play into a run: open a seed chest, pick a seed, enter a room with prayer statues.
-- Press F8 for a report.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        report_key = "F8",
        report_interval_ms = 30000,
        -- Writes OverrideTag_Statue1 at construction, pinning one statue per pair to this deity.
        construct_write = true,
        construct_write_tag = "Gameplay.Prayer.Matriarch",
    },
})
local config = mod.config

local game_paths = sg.game.paths
local GET_RANDOM_ITEM = game_paths.functions.get_random_item
local GENERATE_LOOT_LIST = game_paths.functions.generate_loot_list
local STATUE_GROUP_CLASS = game_paths.classes.statue_group
local SETUP_STATUE = game_paths.functions.setup_statue
local UNLOADED_ASSET = "/Game/Textures/UI/Deities/UI_HousesSymbol_Keeper_01.UI_HousesSymbol_Keeper_01"
local PRINT_MARKER = "[SGConstraintCheck] print() from inside the GetRandomItem hook"
local EQUIP_ITEM = game_paths.functions.equip_item
local HUB_MAP = game_paths.maps.hub
local NON_RUN_MAPS = {
    [game_paths.maps.hub] = true,
    [game_paths.maps.startup] = true,
    [game_paths.maps.transition] = true,
    [game_paths.maps.tutorial] = true,
}
local PLAYER_POLL_MS = 2000

local ORDER = {
    "native_hook",
    "blueprint_hook",
    "on_construct",
    "construct_write",
    "find_then_load",
    "print_in_hook",
    "call_on_blueprint",
    "raw_key_bind_thread",
    "input_bind_thread",
    "timer_thread",
    "cursor",
    "item_registry",
    "item_fields",
    "local_player",
    "loot_list",
    "item_equipped",
    "game_paths",
    "deities",
}

local checks = {
    native_hook = { status = "WAITING", hint = "open or reroll a seed chest" },
    blueprint_hook = { status = "WAITING", hint = "open or reroll a seed chest" },
    on_construct = { status = "WAITING", hint = "enter a room with prayer statues" },
    construct_write = { status = "WAITING", hint = "enter a room with prayer statues" },
    find_then_load = { status = "WAITING", hint = "runs a few seconds after loading" },
    print_in_hook = { status = "MANUAL", hint = "after a seed chest, look for the marker in the UE4SS console" },
    call_on_blueprint = { status = "WAITING", hint = "enter a room with prayer statues" },
    raw_key_bind_thread = { status = "WAITING", hint = "press " .. config.report_key },
    input_bind_thread = { status = "WAITING", hint = "press " .. config.report_key },
    timer_thread = { status = "WAITING", hint = "runs a few seconds after loading" },
    cursor = { status = "MANUAL", hint = "mid-run, confirm the mouse cursor is hidden" },
    item_registry = { status = "WAITING", hint = "runs once the local player exists" },
    item_fields = { status = "WAITING", hint = "runs once the local player exists" },
    local_player = { status = "WAITING", hint = "be in the hub, then start a run" },
    loot_list = { status = "WAITING", hint = "open or reroll a seed chest" },
    item_equipped = { status = "WAITING", hint = "pick a seed or blessing" },
    game_paths = { status = "WAITING", hint = "Blueprint classes resolve once their level loads" },
    deities = { status = "WAITING", hint = "runs once the item catalog is built" },
}

local check_loot_list
local check_deities

local counts = { native = 0, blueprint = 0, constructed = 0, setups = 0 }
local written_groups = {}

local function set(check_name, status, detail)
    local check = checks[check_name]
    local status_changed = check.status ~= status
    check.status, check.detail = status, detail
    if status_changed and (status == "PASS" or status == "FAIL") then
        mod.log:info("%s: %s%s", status, check_name, detail and (" (" .. detail .. ")") or "")
    end
end

local function tag_name(tag)
    local ok, name = pcall(function()
        return tag.TagName:ToString()
    end)
    return ok and name or nil
end

-- Statue1 is the ChildActorComponent; SetupStatue calls Init on its child actor, which sets PrayerTag.
local function statue1_tag(group)
    local ok, tag = pcall(function()
        return group.Statue1.ChildActor.PrayerTag
    end)
    return ok and tag_name(tag) or nil
end

local function thread_detail()
    return IsInGameThread() and "on the game thread" or "off the game thread"
end

sg.hooks.native(GET_RANDOM_ITEM, {
    after = function()
        counts.native = counts.native + 1
        if counts.native == 1 then
            print(PRINT_MARKER .. "\n")
            mod.log:info("file log from inside the GetRandomItem hook; compare with the console marker")
        end
        set("native_hook", "PASS", counts.native .. " calls")
    end,
})

local blueprint_hook = sg.hooks.blueprint(GENERATE_LOOT_LIST, {
    after = function(context)
        counts.blueprint = counts.blueprint + 1
        set("blueprint_hook", "PASS", counts.blueprint .. " calls")
        check_loot_list(context:get())
    end,
})
if not blueprint_hook.active then
    set("blueprint_hook", "FAIL", blueprint_hook.reason)
end

sg.on_construct(STATUE_GROUP_CLASS, function(group)
    counts.constructed = counts.constructed + 1
    set("on_construct", "PASS", counts.constructed .. " statue groups")
    if not config.construct_write then
        set("construct_write", "SKIP", "construct_write is off in config.lua")
        return
    end
    local ok, err = pcall(function()
        group.OverrideTag_Statue1.TagName = FName(config.construct_write_tag)
    end)
    if ok then
        written_groups[group:GetAddress()] = true
    else
        set("construct_write", "FAIL", "write at construction raised: " .. tostring(err))
    end
end)

local setup_hook = sg.hooks.blueprint(SETUP_STATUE, {
    after = function(context)
        counts.setups = counts.setups + 1
        local group = context:get()

        local ok, location = pcall(function()
            return group:K2_GetActorLocation()
        end)
        if ok and location then
            set("call_on_blueprint", "PASS", "K2_GetActorLocation on a statue group returned a vector")
        else
            set("call_on_blueprint", "FAIL", "K2_GetActorLocation raised: " .. tostring(location))
        end

        if not config.construct_write or not written_groups[group:GetAddress()] then
            return
        end
        local override = tag_name(group.OverrideTag_Statue1)
        local statue_tag = statue1_tag(group)
        if override ~= config.construct_write_tag then
            set("construct_write", "FAIL", "OverrideTag_Statue1 was " .. tostring(override) .. " at SetupStatue")
        elseif statue_tag == config.construct_write_tag then
            set("construct_write", "PASS", "override survived and Statue1 received " .. statue_tag)
        elseif checks.construct_write.status ~= "PASS" then
            set("construct_write", "WAITING", "override survived; Statue1 has " .. tostring(statue_tag) .. " so far")
        end
    end,
})
if not setup_hook.active then
    set("call_on_blueprint", "FAIL", setup_hook.reason)
    set("construct_write", "FAIL", setup_hook.reason)
end

-- Runs once, when the first HUD appears.
local settled = false
sg.events.on("hud_ready", function()
    if settled then
        return
    end
    settled = true
    sg.timer.after_frames(1, function()
        set("timer_thread", IsInGameThread() and "PASS" or "FAIL", thread_detail())
    end)
    local found_before = sg.assets.find(UNLOADED_ASSET) ~= nil
    local loaded = sg.assets.load(UNLOADED_ASSET) ~= nil
    if not loaded then
        set("find_then_load", "FAIL", "LoadAsset did not make the asset findable")
    elseif found_before then
        set("find_then_load", "INCONCLUSIVE", "asset was already loaded; LoadAsset path not exercised")
    else
        set("find_then_load", "PASS", "not found before LoadAsset, found after")
    end
end)

-- Step 5 probes: item catalog, local player, loot list, EquipItem.

local function read_item(item)
    return {
        name = util.safe(function()
            return item.ItemName:ToString()
        end),
        tag = util.safe(function()
            return item.ItemTag.TagName:ToString()
        end),
        deity = util.safe(function()
            return item.PrayerTag.TagName:ToString()
        end),
        rarity = util.safe(function()
            return item.ItemRarity
        end),
        price = util.safe(function()
            return item.Price
        end),
    }
end

local function describe_item(item)
    local fields = read_item(item)
    return string.format(
        "%s (name %s, tag %s, deity %s, rarity %s, price %s)",
        tostring(util.name(item)),
        tostring(fields.name),
        tostring(fields.tag),
        tostring(fields.deity),
        tostring(fields.rarity),
        tostring(fields.price)
    )
end

local function note_item_fields(item, source)
    if checks.item_fields.status == "PASS" then
        return
    end
    local fields = read_item(item)
    if fields.name and fields.tag then
        set("item_fields", "PASS", source .. ": " .. describe_item(item))
    else
        set("item_fields", "FAIL", source .. ": could not read ItemName or ItemTag on " .. describe_item(item))
    end
end

local function summarize_counts(counts_by_key)
    local keys = {}
    for key in pairs(counts_by_key) do
        keys[#keys + 1] = key
    end
    table.sort(keys, function(a, b)
        return counts_by_key[a] > counts_by_key[b]
    end)
    local parts = {}
    for _, key in ipairs(keys) do
        parts[#parts + 1] = key .. " " .. counts_by_key[key]
    end
    return table.concat(parts, ", ")
end

-- Builds the catalog through sg.content.items and checks its entries.
local function check_item_registry()
    local started = os.clock()
    local items = sg.content.items.all()
    local elapsed = os.clock() - started
    if #items == 0 then
        set("item_registry", "FAIL", "sg.content.items returned no items; the log says why")
        return
    end
    local kinds, complete = {}, 0
    for _, item in ipairs(items) do
        kinds[item.kind] = (kinds[item.kind] or 0) + 1
        if item.name and item.tag then
            complete = complete + 1
        end
    end
    note_item_fields(items[1].object, "sg.content.items")
    local catalog_path, err = sg.content.items.dump(mod.paths.root .. "/item_catalog_probe.tsv")
    local equipped = #sg.player.equipped_objects()
    local equipped_found = #sg.player.equipped_items()
    mod.log:info("item kinds: %s", summarize_counts(kinds))
    check_deities(items)
    set(
        "item_registry",
        equipped_found == equipped and "PASS" or "FAIL",
        string.format(
            "%d items, %d with name and tag, in %.3f s; %d of %d equipped items found in the catalog; wrote %s",
            #items,
            complete,
            elapsed,
            equipped_found,
            equipped,
            tostring(catalog_path or err)
        )
    )
end

local function world_names()
    local names = {}
    for _, world in ipairs(util.list(FindAllOf("World") or {})) do
        names[#names + 1] = util.name(world) or "?"
    end
    return #names > 0 and table.concat(names, "+") or "no world"
end

local player_maps = {}
local player_map_order = {}
local last_player_map

local function summarize_player_maps()
    local parts = {}
    for _, map in ipairs(player_map_order) do
        local entry = player_maps[map]
        parts[#parts + 1] = string.format(
            "%s: controller %d/%d, state %d/%d, host %s",
            map,
            entry.with_controller,
            entry.polls,
            entry.with_state,
            entry.polls,
            tostring(entry.host)
        )
    end
    return table.concat(parts, "; ")
end

local function poll_local_player()
    local controller = sg.player.controller()
    local map = sg.player.map() or ("no local controller in " .. world_names())
    local state = sg.player.state()
    local has_state = state ~= nil

    local entry = player_maps[map]
    if not entry then
        entry = { polls = 0, with_controller = 0, with_state = 0 }
        player_maps[map] = entry
        player_map_order[#player_map_order + 1] = map
    end
    entry.polls = entry.polls + 1
    entry.with_controller = entry.with_controller + (controller and 1 or 0)
    entry.with_state = entry.with_state + (has_state and 1 or 0)
    if controller then
        entry.host = sg.player.is_host()
    end

    if map ~= last_player_map then
        last_player_map = map
        local equipped = #sg.player.equipped_objects()
        mod.log:info(
            "map %s: local controller %s, player state %s (%s), host %s, %d equipped items",
            map,
            controller and "found" or "missing",
            has_state and "found" or "missing",
            tostring(util.class_name(state)),
            tostring(entry.host),
            equipped
        )
    end

    if has_state and checks.item_registry.status == "WAITING" then
        check_item_registry()
    end

    local hub = player_maps[HUB_MAP]
    local hub_ok = hub and hub.with_state > 0
    local run_ok = false
    for name, seen in pairs(player_maps) do
        if not NON_RUN_MAPS[name] and seen.with_state > 0 and not name:match("^no local controller") then
            run_ok = true
        end
    end
    set("local_player", (hub_ok and run_ok) and "PASS" or "WAITING", summarize_player_maps())
end

check_loot_list = function(chest)
    local loot = util.list(util.safe(function()
        return chest.LootList
    end))
    local replicated = util.length(util.safe(function()
        return chest.ReplicatedItemAssets
    end))
    if #loot == 0 then
        set("loot_list", "FAIL", "LootList was empty or unreadable after GenerateLootList")
        return
    end
    local names = {}
    for _, item in ipairs(loot) do
        local fields = read_item(item)
        names[#names + 1] = tostring(fields.name or util.name(item))
    end
    note_item_fields(loot[1], "LootList")
    set(
        "loot_list",
        "PASS",
        string.format("%d items: %s; ReplicatedItemAssets has %d", #loot, table.concat(names, ", "), replicated)
    )
end

sg.hooks.native(EQUIP_ITEM, {
    before = function(context, item_param, level_param)
        local item = util.safe(function()
            return item_param:get()
        end)
        local level = util.safe(function()
            return level_param:get()
        end)
        local host = util.safe(function()
            return context:get():HasAuthority()
        end)
        if not util.valid(item) then
            set("item_equipped", "FAIL", "EquipItem fired but its item argument was unreadable")
            return
        end
        note_item_fields(item, "EquipItem")
        set(
            "item_equipped",
            "PASS",
            string.format("%s at level %s, host %s", describe_item(item), tostring(level), tostring(host))
        )
    end,
})

sg.timer.every(PLAYER_POLL_MS, poll_local_player)

-- Every path in game/paths.lua must resolve at least once; Blueprint ones only once their level is loaded.
local path_entries = {}
for _, group in ipairs({ "classes", "functions", "objects" }) do
    for key, path in pairs(game_paths[group]) do
        path_entries[#path_entries + 1] = { name = group .. "." .. key, path = path }
    end
end
table.sort(path_entries, function(a, b)
    return a.name < b.name
end)
local resolved_paths = {}

local function check_game_paths()
    local waiting = {}
    for _, entry in ipairs(path_entries) do
        if not resolved_paths[entry.name] then
            if util.valid(StaticFindObject(entry.path)) then
                resolved_paths[entry.name] = true
            else
                waiting[#waiting + 1] = entry.name
            end
        end
    end
    local resolved_count = #path_entries - #waiting
    if #waiting == 0 then
        set("game_paths", "PASS", string.format("all %d paths resolved", #path_entries))
    else
        set(
            "game_paths",
            "WAITING",
            string.format(
                "%d of %d resolved; waiting for %s",
                resolved_count,
                #path_entries,
                table.concat(waiting, ", ")
            )
        )
    end
end

sg.timer.every(PLAYER_POLL_MS, check_game_paths)

-- Every deity tag in the catalog is a known deity, and every deity icon loads.
check_deities = function(items)
    local unknown, missing_icons, blessing_counts = {}, {}, {}
    for _, item in ipairs(items) do
        if item.deity_tag and not item.deity then
            unknown[item.deity_tag] = true
        end
    end
    for _, deity in ipairs(sg.content.deities.all()) do
        for _, icon in ipairs({ deity.symbol, deity.blessing_icon }) do
            if not sg.assets.load(icon) then
                missing_icons[#missing_icons + 1] = icon
            end
        end
        blessing_counts[#blessing_counts + 1] = deity.id .. " " .. #sg.content.deities.blessings(deity.id)
    end
    local unknown_tags = {}
    for tag in pairs(unknown) do
        unknown_tags[#unknown_tags + 1] = tag
    end
    table.sort(unknown_tags)
    local detail = "blessings: " .. table.concat(blessing_counts, ", ")
    if #unknown_tags > 0 or #missing_icons > 0 then
        set(
            "deities",
            "FAIL",
            string.format(
                "unknown deity tags: %s; icons that did not load: %s; %s",
                #unknown_tags > 0 and table.concat(unknown_tags, ", ") or "none",
                #missing_icons > 0 and table.concat(missing_icons, ", ") or "none",
                detail
            )
        )
    else
        set("deities", "PASS", "all tags known, all icons load; " .. detail)
    end
end

local function report(reason)
    mod.log:info(
        "report (%s): native %d, blueprint %d, constructed %d, SetupStatue %d",
        reason,
        counts.native,
        counts.blueprint,
        counts.constructed,
        counts.setups
    )
    for _, check_name in ipairs(ORDER) do
        local check = checks[check_name]
        local suffix = check.detail or check.hint
        mod.log:info("  %-12s %-18s %s", check.status, check_name, suffix)
    end
end

RegisterKeyBind(Key[config.report_key:upper()], function()
    set("raw_key_bind_thread", "INFO", "UE4SS runs key binds " .. thread_detail())
end)

sg.input.bind(config.report_key, function()
    set("input_bind_thread", IsInGameThread() and "PASS" or "FAIL", "sg.input.bind ran " .. thread_detail())
    report(config.report_key)
end)

sg.timer.every(config.report_interval_ms, function()
    report("every " .. config.report_interval_ms // 1000 .. " s")
end)

mod.log:info("loaded; press %s for a report", config.report_key)
