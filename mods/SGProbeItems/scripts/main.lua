-- SGProbeItems: step 7 research. Clones a seed at runtime and records what the game makes of it, then quits.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"

---@type table<string, any>
local report = { status = "started" }
local finished = false

local function save()
    util.save_table(report_path, report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    if not ok then
        report[name] = "error: " .. tostring(result)
    elseif type(result) == "userdata" then
        report[name] = true
    elseif type(result) == "table" then
        report[name] = #result
    else
        report[name] = result
    end
    save()
    return ok and result or nil
end

local function text_of(value)
    return util.safe(function()
        return value:ToString()
    end)
end

local function describe(object)
    return {
        full_name = util.safe(function()
            return object:GetFullName()
        end),
        item_name = text_of(util.safe(function()
            return object.ItemName
        end)),
        item_tag = text_of(util.safe(function()
            return object.ItemTag.TagName
        end)),
        prayer_tag = text_of(util.safe(function()
            return object.PrayerTag.TagName
        end)),
        rarity = util.safe(function()
            return object.ItemRarity
        end),
        price = util.safe(function()
            return object.Price
        end),
    }
end

local function primary_asset_id(object)
    local library = StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    local id = library:GetPrimaryAssetIdFromObject(object)
    return (text_of(id.PrimaryAssetType.Name) or "?") .. ":" .. (text_of(id.PrimaryAssetName) or "?")
end

local function get_items()
    local library = StaticFindObject(sg.game.paths.objects.item_library)
    return util.list(library:GetItems(sg.player.state(), {}, {}, false, true))
end

local function contains(objects, target)
    local address = util.address(target)
    for _, object in ipairs(objects) do
        if util.address(object) == address then
            return true
        end
    end
    return false
end

local function finish(status)
    report.status = status
    save()
    util.write_file(complete_path, status .. "\n")
    sg.timer.after_frames(1, function()
        local controller = sg.player.controller()
        pcall(function()
            StaticFindObject("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
        end)
    end)
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true

    local source = sg.content.items.of_kind("seed")[1]
    report.source = describe(source.object)
    report.source_id = attempt("source_id", function()
        return primary_asset_id(source.object)
    end)
    local before = get_items()
    report.get_items_before = #before

    local clone = attempt("clone_created", function()
        local transient = StaticFindObject("/Engine/Transient")
        local made = StaticConstructObject(
            source.object:GetClass(),
            transient,
            FName("SGModProbeSeed"),
            0,
            0,
            false,
            false,
            source.object
        )
        return util.valid(made) and made or nil
    end)
    if not clone then
        finish("clone failed")
        return
    end
    report.clone = describe(clone)
    attempt("clone_id", function()
        return primary_asset_id(clone)
    end)
    local after = get_items()
    report.get_items_after = #after
    report.get_items_includes_clone = contains(after, clone)
    save()

    local hook_args = {}
    local hook = sg.hooks.native(sg.game.paths.functions.get_items, {
        after = function(...)
            for index = 1, select("#", ...) do
                local value = util.unwrap((select(index, ...)))
                local count = util.safe(function()
                    return value:GetArrayNum()
                end)
                if count and count > 0 then
                    hook_args[#hook_args + 1] = index .. ":" .. count
                    value[count + 1] = clone
                end
            end
        end,
    })
    report.hook_registered = hook.registered
    save()
    local hooked = attempt("hooked_call", function()
        return get_items()
    end)
    report.hook_array_args = hook_args

    local get_items_calls_before = #hook_args
    local library = StaticFindObject(sg.game.paths.objects.item_library)
    local rolls = {}
    for _ = 1, 5 do
        local rolled = attempt("random_roll", function()
            return library:GetRandomItem(sg.player.state(), {}, {}, false, true)
        end)
        rolls[#rolls + 1] = rolled and describe(util.unwrap(rolled)).item_name or tostring(report.random_roll)
    end
    report.random_rolls = rolls
    report.get_random_item_calls_get_items_hook = #hook_args - get_items_calls_before
    hook:remove()

    local override = sg.hooks.native(sg.game.paths.functions.get_random_item, {
        after = function(_, return_param)
            return_param:set(clone)
        end,
    })
    local overridden = attempt("override_roll", function()
        return library:GetRandomItem(sg.player.state(), {}, {}, false, true)
    end)
    override:remove()
    report.override_roll_is_clone = overridden ~= nil and util.address(util.unwrap(overridden)) == util.address(clone)
    if hooked then
        report.hooked_count = #hooked
        report.hooked_includes_clone = contains(hooked, clone)
        report.hooked_clone_in_catalog_shape = describe(hooked[#hooked])
    end
    finish("complete")
end

util.write_file(capture_directory .. "/started", "waiting for hub\n")
sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
