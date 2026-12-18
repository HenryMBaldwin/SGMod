-- SGProbeRegister: registers a clone with sg.register.item and counts it in real seed chest offers, unowned and owned.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch, need-check-nil

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"

local NEW_SEED_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_NewSeed.BP_SeedChoice_NewSeed_C"
-- Chest offers generated per condition.
local OFFERS = 300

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

local function spawn_chest()
    local controller = sg.player.controller()
    local location = controller.Pawn:K2_GetActorLocation()
    local chest = controller:GetWorld():SpawnActor(
        sg.assets.load(NEW_SEED_CHEST),
        { X = location.X, Y = location.Y, Z = location.Z - 5000 },
        { Pitch = 0, Yaw = 0, Roll = 0 }
    )
    if not util.valid(util.safe(function()
        return chest.PlayerStateRef
    end)) then
        chest.PlayerStateRef = sg.player.state()
    end
    return chest
end

local function count_offers(chest, clone, source)
    local counts = { clone = 0, source = 0, offers = 0, sizes = {} }
    for _ = 1, OFFERS do
        chest:GenerateLootList()
        local offer = util.list(chest.LootList)
        counts.offers = counts.offers + 1
        counts.sizes[#offer] = (counts.sizes[#offer] or 0) + 1
        for _, item in ipairs(offer) do
            local address = util.address(util.unwrap(item))
            if address == util.address(clone) then
                counts.clone = counts.clone + 1
            elseif address == util.address(source) then
                counts.source = counts.source + 1
            end
        end
    end
    return counts
end

local function most_offered(chest)
    local counts, objects = {}, {}
    for _ = 1, OFFERS do
        chest:GenerateLootList()
        for _, item in ipairs(util.list(chest.LootList)) do
            local object = util.unwrap(item)
            local address = util.address(object)
            counts[address] = (counts[address] or 0) + 1
            objects[address] = object
        end
    end
    local best, best_count, distinct = nil, 0, 0
    for address, count in pairs(counts) do
        distinct = distinct + 1
        if count > best_count then
            best, best_count = address, count
        end
    end
    return best and objects[best], best_count, distinct
end

local function equip(object)
    sg.player.state():EquipItem(object, 1, false)
end

local function unequip(object)
    sg.player.state():UnEquipItem(object, 1)
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local chest = spawn_chest()
    report.chest_player_state = util.valid(chest.PlayerStateRef)
    local source_object, source_count, distinct = most_offered(chest)
    local source = source_object and sg.content.items.from_object(source_object)
    report.baseline = { source = source and source.id, count = source_count, distinct_items = distinct }
    if not source then
        finish("no offered seed")
        return
    end
    local cloned, err = sg.register.clone(source, { id = "ProbeRegister", name = "SGMod Registered Seed" })
    if not cloned then
        report.clone_error = err
        finish("clone failed")
        return
    end
    local registered, register_error = sg.register.item(cloned)
    report.registered = registered
    report.register_error = register_error
    report.tag = cloned.tag
    report.id = cloned.id
    report.catalog_finds_it = sg.content.items.get("seed", cloned.id) == cloned
    report.catalog_from_object = sg.content.items.from_object(cloned.object) == cloned
    report.tag_registered = util.safe(function()
        return StaticFindObject(sg.game.paths.objects.tag_library):MatchesTag(
            { TagName = FName(cloned.tag) },
            { TagName = FName("Item.Seed") },
            false
        )
    end)
    save()
    if not registered then
        finish("register failed")
        return
    end

    report.none_owned = count_offers(chest, cloned.object, source.object)
    save()

    equip(cloned.object)
    report.clone_owned = count_offers(chest, cloned.object, source.object)
    unequip(cloned.object)
    save()

    equip(source.object)
    report.source_owned = count_offers(chest, cloned.object, source.object)
    unequip(source.object)
    save()

    pcall(function()
        chest:K2_DestroyActor()
    end)
    finish("complete")
end

sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
