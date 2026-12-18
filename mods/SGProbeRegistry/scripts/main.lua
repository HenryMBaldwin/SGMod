-- SGProbeRegistry: checks whether adding a clone to NG_AssetManager.ItemMap under a new tag puts it in the item pool.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch, need-check-nil

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"

-- Unfiltered random rolls made before and after registering the clone.
local ROLLS = 3000
local NEW_TAG = "Item.Seed.SGMod_ProbeRegistry"

---@type table<string, any>
local report = {}
local finished = false

local function save()
    util.save_table(report_path, report)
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

local function attempt(key, fn)
    local ok, result = pcall(fn)
    report[key .. "_error"] = not ok and tostring(result) or nil
    return ok and result or nil
end

local function contains(list, object)
    local address = util.address(object)
    for _, value in ipairs(list) do
        if util.address(util.unwrap(value)) == address then
            return true
        end
    end
    return false
end

local function tag_names(container)
    local names = {}
    for _, tag in ipairs(util.list(container.GameplayTags)) do
        names[#names + 1] = tag.TagName:ToString()
    end
    return names
end

local function roll_counts(library, clone, source, require_tags)
    local counts = { clone = 0, source = 0, total = 0 }
    for _ = 1, ROLLS do
        local rolled = util.unwrap(library:GetRandomItem(sg.player.state(), require_tags or {}, {}, false, true))
        local address = util.address(rolled)
        counts.total = counts.total + 1
        if address == util.address(clone) then
            counts.clone = counts.clone + 1
        elseif address == util.address(source) then
            counts.source = counts.source + 1
        end
    end
    return counts
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local library = StaticFindObject(sg.game.paths.objects.item_library)
    local manager = attempt("manager", function()
        return FindFirstOf("NG_AssetManager")
    end)
    report.manager_found = util.valid(manager)
    if not util.valid(manager) then
        finish("no asset manager")
        return
    end
    report.manager_items = attempt("manager_items", function()
        return #util.list(manager.Items)
    end)
    report.manager_item_map = attempt("manager_item_map", function()
        local count = 0
        manager.ItemMap:ForEach(function()
            count = count + 1
        end)
        return count
    end)
    report.get_items_before = #util.list(library:GetItems(sg.player.state(), {}, {}, false, true))
    save()

    local source = sg.content.items.get("seed", "TemporaryHeals")
    local cloned, err = sg.register.clone(source, { id = "ProbeRegistry", name = "SGMod Registry Seed" })
    if not cloned then
        report.clone_error = err
        finish("clone failed")
        return
    end
    report.rolls_before = roll_counts(library, cloned.object, source.object)
    save()

    report.source_tag_container = attempt("source_tag_container", function()
        return tag_names(source.object.ItemTagContainer)
    end)
    report.set_tag = attempt("set_tag", function()
        cloned.object.ItemTag = { TagName = FName(NEW_TAG) }
        return cloned.object.ItemTag.TagName:ToString()
    end)
    report.clone_tag_container = attempt("clone_tag_container", function()
        return tag_names(cloned.object.ItemTagContainer)
    end)
    report.map_add = attempt("map_add", function()
        manager.ItemMap:Add({ TagName = FName(NEW_TAG) }, cloned.object)
        local count = 0
        manager.ItemMap:ForEach(function()
            count = count + 1
        end)
        return count
    end)
    save()
    local after = util.list(library:GetItems(sg.player.state(), {}, {}, false, true))
    report.get_items_after = #after
    report.get_items_includes_clone = contains(after, cloned.object)
    report.rolls_after = roll_counts(library, cloned.object, source.object)
    save()
    report.seed_rolls_after = attempt("seed_rolls_after", function()
        return roll_counts(library, cloned.object, source.object, {
            GameplayTags = { { TagName = FName("Item.Seed") } },
            ParentTags = {},
        })
    end)
    report.catalog_entries = #sg.content.items.all()
    finish("complete")
end

sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
