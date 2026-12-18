-- SGConstraintCheck: re-verifies the engine constraints SGMod relies on and logs PASS/FAIL for each.
-- Start in the hub, then play into a run: open a seed chest, pick a seed, enter a room with prayer statues.
-- Press F8 for a report.

local sg = require("sgmod")
local util = require("sgmod.util")

local mod = sg.mod({
    config = {
        report_key = "F8",
        report_interval_ms = 30000,
        -- Writes OverrideTag_Statue1 at construction, pinning one statue per pair to this deity.
        construct_write = true,
        construct_write_tag = "Gameplay.Prayer.Matriarch",
        -- Loads every listed item asset and writes the catalog to item_catalog_probe.tsv.
        item_registry_load_all = true,
    },
})
local config = mod.config

local GET_RANDOM_ITEM = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"
local GENERATE_LOOT_LIST = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList"
local STATUE_GROUP_CLASS = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"
local SETUP_STATUE = STATUE_GROUP_CLASS .. ":SetupStatue"
local UNLOADED_ASSET = "/Game/Textures/UI/Deities/UI_HousesSymbol_Keeper_01.UI_HousesSymbol_Keeper_01"
local PRINT_MARKER = "[SGConstraintCheck] print() from inside the GetRandomItem hook"
local EQUIP_ITEM = "/Script/NinjaGarden.NG_PlayerState:EquipItem"
local KISMET_SYSTEM_LIBRARY = "/Script/Engine.Default__KismetSystemLibrary"
local ASSET_REGISTRY_HELPERS = "/Script/AssetRegistry.Default__AssetRegistryHelpers"
local ITEM_ROOT_PATH = "/Game/GameplayAbilitySystem"
local HUB_MAP = "Hub_Garden"
local NON_RUN_MAPS = { [HUB_MAP] = true, L_Startup = true, L_Transition = true, L_Tutorial = true }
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
    item_registry = { status = "WAITING", hint = "runs a few seconds after loading" },
    item_fields = { status = "WAITING", hint = "runs a few seconds after loading" },
    local_player = { status = "WAITING", hint = "be in the hub, then start a run" },
    loot_list = { status = "WAITING", hint = "open or reroll a seed chest" },
    item_equipped = { status = "WAITING", hint = "pick a seed or blessing" },
}

local check_loot_list

local counts = { native = 0, blueprint = 0, constructed = 0, setups = 0 }
local written_groups = {}

local function set(check_name, status, detail)
    local check = checks[check_name]
    if check.status == status and check.detail == detail then
        return
    end
    check.status, check.detail = status, detail
    if status == "PASS" or status == "FAIL" then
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

sg.timer.after(5000, function()
    local found_before = sg.assets.find(UNLOADED_ASSET) ~= nil
    local loaded = sg.assets.load(UNLOADED_ASSET) ~= nil
    if not loaded then
        set("find_then_load", "FAIL", "LoadAsset did not make the asset findable")
    elseif found_before then
        set("find_then_load", "INCONCLUSIVE", "asset was already loaded; LoadAsset path not exercised")
    else
        set("find_then_load", "PASS", "not found before LoadAsset, found after")
    end

    set("timer_thread", IsInGameThread() and "PASS" or "FAIL", thread_detail())
end)

-- Step 5 probes: item catalog, local player, loot list, EquipItem.

local function text_of(value)
    if type(value) == "string" then
        return value
    end
    return util.safe(function()
        return value:ToString()
    end)
end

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

local function kind_of(tag)
    return tag and tag:match("^Item%.([^.]+)") or "(no tag)"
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

-- Route A: the asset manager's "Item" primary asset type, resolved to paths and loaded.
local function probe_asset_manager()
    local library = StaticFindObject(KISMET_SYSTEM_LIBRARY)
    if not util.valid(library) then
        return nil, "KismetSystemLibrary default object not found"
    end
    local ids = {}
    local ok, err = pcall(function()
        library:GetPrimaryAssetIdList({ Name = FName("Item") }, ids)
    end)
    if not ok then
        return nil, "GetPrimaryAssetIdList raised: " .. tostring(err)
    end
    ids = util.list(ids)
    if #ids == 0 then
        return nil, "GetPrimaryAssetIdList returned no Item ids"
    end

    local rows, kinds, classes = {}, {}, {}
    local unresolved, unloaded, first_error = 0, 0, nil
    local limit = config.item_registry_load_all and #ids or math.min(#ids, 5)
    local started = os.clock()
    for i = 1, limit do
        local path_ok, path = pcall(function()
            local soft = library:GetSoftObjectReferenceFromPrimaryAssetId(ids[i])
            return text_of(library:Conv_SoftObjectReferenceToString(soft))
        end)
        if not path_ok or not path or path == "" then
            unresolved = unresolved + 1
            first_error = first_error or ("path for id " .. i .. ": " .. tostring(path))
        else
            local item = sg.assets.load(path)
            if not item then
                unloaded = unloaded + 1
            else
                note_item_fields(item, "asset manager")
                local fields = read_item(item)
                local kind = kind_of(fields.tag)
                local class_name = util.class_name(item) or "?"
                kinds[kind] = (kinds[kind] or 0) + 1
                classes[class_name] = (classes[class_name] or 0) + 1
                rows[#rows + 1] = table.concat({
                    path,
                    class_name,
                    tostring(fields.tag),
                    tostring(fields.name),
                    tostring(fields.deity),
                    tostring(fields.rarity),
                    tostring(fields.price),
                }, "\t")
            end
        end
    end
    local elapsed = os.clock() - started

    local catalog_path = mod.paths.root .. "/item_catalog_probe.tsv"
    util.write_file(catalog_path, "path\tclass\ttag\tname\tdeity\trarity\tprice\n" .. table.concat(rows, "\n") .. "\n")
    mod.log:info("item kinds: %s", summarize_counts(kinds))
    mod.log:info("item classes: %s", summarize_counts(classes))
    if first_error then
        mod.log:warn("first unresolved item: %s", first_error)
    end
    return string.format(
        "%d ids; loaded %d of %d tried in %.2f s cpu (%d unresolved, %d failed to load); wrote %s",
        #ids,
        #rows,
        limit,
        elapsed,
        unresolved,
        unloaded,
        catalog_path
    ),
        nil,
        #rows
end

-- Route B: the asset registry interface, counting assets under the item folder.
local function probe_asset_registry()
    local helpers = StaticFindObject(ASSET_REGISTRY_HELPERS)
    if not util.valid(helpers) then
        return "AssetRegistryHelpers default object not found"
    end
    local ok, result = pcall(function()
        local registry = helpers:GetAssetRegistry()
        local assets = {}
        registry:GetAssetsByPath(FName(ITEM_ROOT_PATH), assets, true, false)
        local first = assets[1] and text_of(assets[1].AssetName) or "none"
        return string.format("%d assets under %s, first %s", #assets, ITEM_ROOT_PATH, tostring(first))
    end)
    return ok and result or ("raised: " .. tostring(result))
end

local function check_item_registry()
    local summary, err, loaded = probe_asset_manager()
    local registry_summary = probe_asset_registry()
    mod.log:info("asset registry route: %s", registry_summary)
    if not summary then
        set("item_registry", "FAIL", err .. "; asset registry route: " .. registry_summary)
    elseif loaded == 0 then
        set("item_registry", "FAIL", summary)
    else
        set("item_registry", "PASS", summary)
    end
end

local function find_local_controller()
    for _, controller in ipairs(util.list(FindAllOf("PlayerController") or {})) do
        local is_local = util.valid(controller)
            and util.safe(function()
                return controller:IsLocalPlayerController()
            end)
        if is_local then
            return controller
        end
    end
    return nil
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
    local controller = find_local_controller()
    local map = controller and util.safe(function()
        return util.name(controller:GetWorld())
    end) or ("no local controller in " .. world_names())
    local state = controller and util.safe(function()
        return controller.PlayerState
    end)
    local has_state = util.valid(state)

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
        entry.host = util.safe(function()
            return controller:HasAuthority()
        end)
    end

    if map ~= last_player_map then
        last_player_map = map
        local equipped = has_state
                and util.length(util.safe(function()
                    return state:GetEquippedItems({}, {})
                end))
            or 0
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

sg.timer.after(5000, check_item_registry)
sg.timer.every(PLAYER_POLL_MS, poll_local_player)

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
