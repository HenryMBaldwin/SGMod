-- SGConstraintCheck: re-verifies the engine constraints SGMod relies on and logs PASS/FAIL for each.
-- Play into a run: open a seed chest and enter a room with prayer statues, then press F8 for a report.

local sg = require("sgmod")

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

local GET_RANDOM_ITEM = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"
local GENERATE_LOOT_LIST = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C:GenerateLootList"
local STATUE_GROUP_CLASS = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"
local SETUP_STATUE = STATUE_GROUP_CLASS .. ":SetupStatue"
local UNLOADED_ASSET = "/Game/Textures/UI/Deities/UI_HousesSymbol_Keeper_01.UI_HousesSymbol_Keeper_01"
local PRINT_MARKER = "[SGConstraintCheck] print() from inside the GetRandomItem hook"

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
}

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
    after = function()
        counts.blueprint = counts.blueprint + 1
        set("blueprint_hook", "PASS", counts.blueprint .. " calls")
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
