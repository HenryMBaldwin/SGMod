-- SGCheckRegistration: checks the seed SGCheckRegistrationItem registers: in this mod's catalog, in real seed chest
-- offers, through item_equipped, and when equipped; then the item mod's claim, restart and uninstall.
-- Run by just game-update.
-- Usage: just probe SGCheckRegistration --with SGCheckRegistrationItem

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
local SEED_TAG = "Item.Seed.SGCheckRegistrationItem_TestSeed"
local SOURCE_ID = "HealStatBuff"
-- Frames to wait for SGCheckRegistrationItem to register its seed.
local REGISTER_WAIT_FRAMES = 600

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
    local function chest_player_state()
        return util.safe(function()
            return chest.PlayerStateRef
        end)
    end
    if util.valid(chest_player_state()) then
        report.chest_player_state = "set by the game"
    else
        chest.PlayerStateRef = sg.player.state()
        local assigned = chest_player_state()
        report.chest_player_state = util.valid(assigned)
                and util.address(assigned) == util.address(sg.player.state())
                and "assigned"
            or "assignment failed"
    end
    return chest
end

local function count_offers(chest, seed, source)
    local counts = { seed = 0, source = 0, offers = 0, sizes = {} }
    for _ = 1, OFFERS do
        chest:GenerateLootList()
        local offer = util.list(chest.LootList)
        counts.offers = counts.offers + 1
        counts.sizes[#offer] = (counts.sizes[#offer] or 0) + 1
        for _, item in ipairs(offer) do
            local address = util.address(util.unwrap(item))
            if address == util.address(seed) then
                counts.seed = counts.seed + 1
            elseif address == util.address(source) then
                counts.source = counts.source + 1
            end
        end
    end
    return counts
end

local function equip(object)
    sg.player.state():EquipItem(object, 1, false)
end

local function unequip(object)
    sg.player.state():UnEquipItem(object, 1)
end

local function swiftness()
    return util.safe(function()
        return sg.player.state().PlayerAttributeSet.Swiftness.CurrentValue
    end)
end

local ITEM_MOD = "SGCheckRegistrationItem"
local LOADER_MOD = "SGModLoader"

-- The object in the game's item pool under the seed's tag, or nil.
local function pooled()
    local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
    local found = util.safe(function()
        return manager.ItemMap:Find({ TagName = FName(SEED_TAG) })
    end)
    found = found and util.unwrap(found)
    return util.valid(found) and found or nil
end

local function try_claim()
    local handle = sg.hooks.native(sg.game.paths.functions.get_random_item, { after = function() end, mutates = true })
    local result = { active = handle.active, reason = handle.reason }
    handle:remove()
    return result
end

-- Calls fn once per frame until it returns true or the frames run out, then calls done with whether it did.
local function wait_until(fn, done)
    local waited = 0
    local wait
    wait = sg.timer.every_frames(1, function()
        waited = waited + 1
        local ok = fn()
        if not ok and waited < REGISTER_WAIT_FRAMES then
            return
        end
        wait:remove()
        done(ok == true, waited)
    end)
end

-- Restarts the loader, which owns the seed, then uninstalls the loader and the item mod, checking the seed and claim.
local function check_lifecycle(seed, done)
    local address = util.address(seed.object)
    report.claim_while_held = try_claim()
    RestartMod(LOADER_MOD)
    wait_until(function()
        return pooled() == nil
    end, function(removed, frames)
        report.restart_removed = removed
        report.restart_removed_frames = frames
        wait_until(function()
            local object = pooled()
            return object ~= nil and util.address(object) == address
        end, function(returned, returned_frames)
            report.restart_returned_same_object = returned
            report.restart_returned_frames = returned_frames
            report.catalog_after_restart = sg.content.items.by_tag(SEED_TAG) ~= nil
            UninstallMod(LOADER_MOD)
            UninstallMod(ITEM_MOD)
            wait_until(function()
                return pooled() == nil
            end, function(uninstalled)
                report.uninstall_removed = uninstalled
                report.catalog_after_uninstall = sg.content.items.by_tag(SEED_TAG) ~= nil
                report.claim_after_uninstall = try_claim()
                done()
            end)
        end)
    end)
end

local function verify(seed)
    local source = sg.content.items.get("seed", SOURCE_ID)
    report.seed = { id = seed.id, name = seed.name, rarity = seed.rarity, price = seed.price, deity = seed.deity }
    report.catalog_from_object = sg.content.items.from_object(seed.object) == seed
    report.in_all = false
    for _, entry in ipairs(sg.content.items.of_kind("seed")) do
        report.in_all = report.in_all or entry == seed
    end
    report.tag_registered = util.safe(function()
        return StaticFindObject(sg.game.paths.objects.tag_library):MatchesTag(
            { TagName = FName(SEED_TAG) },
            { TagName = FName("Item.Seed") },
            false
        )
    end)
    save()

    local chest = spawn_chest()
    report.none_owned = count_offers(chest, seed.object, source.object)
    save()

    report.swiftness_before = swiftness()
    local equipped_event = sg.events.on("item_equipped", function(fields)
        if fields.object and util.address(fields.object) == util.address(seed.object) then
            report.item_equipped_event = true
        end
    end)
    equip(seed.object)
    sg.timer.after_frames(2, function()
        report.swiftness_equipped = swiftness()
        report.seed_owned = count_offers(chest, seed.object, source.object)
        unequip(seed.object)
        sg.timer.after_frames(2, function()
            report.swiftness_after = swiftness()
            pcall(function()
                chest:K2_DestroyActor()
            end)
            equipped_event:remove()
            local before = report.swiftness_before
            report.failures = {}
            local function expect(ok, name)
                if not ok then
                    table.insert(report.failures, name)
                end
            end
            expect(report.in_all and report.catalog_from_object, "seed missing from this mod's catalog")
            expect(report.none_owned.seed > 0, "seed never offered")
            expect(report.item_equipped_event, "item_equipped did not fire for the seed")
            expect(before and report.swiftness_equipped == before + 1, "equipping did not raise Dexterity by 1")
            expect(report.swiftness_after == before, "unequipping did not restore Dexterity")
            expect(report.tag_registered, "the seed's tag was not registered when the game started")
            expect(report.seed_owned.seed == 0, "owned seed still offered")
            save()
            check_lifecycle(seed, function()
                local held = report.claim_while_held
                expect(
                    not held.active and tostring(held.reason):find(ITEM_MOD, 1, true),
                    "the item mod's claim was not enforced"
                )
                expect(report.restart_removed, "restarting the loader did not remove the seed")
                expect(report.restart_returned_same_object, "the restarted loader did not register the same object")
                expect(report.catalog_after_restart, "the seed is missing from this mod's catalog after the restart")
                expect(report.uninstall_removed, "uninstalling the loader did not remove the seed")
                expect(not report.catalog_after_uninstall, "the seed stayed in this mod's catalog after uninstall")
                expect(report.claim_after_uninstall.active, "the item mod's claim outlived it")
                finish(#report.failures == 0 and "complete" or "fail")
            end)
        end)
    end)
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local waited = 0
    local wait
    wait = sg.timer.every_frames(1, function()
        waited = waited + 1
        local seed = sg.content.items.by_tag(SEED_TAG)
        if not seed and waited < REGISTER_WAIT_FRAMES then
            return
        end
        wait:remove()
        report.frames_until_found = waited
        if not seed then
            finish("SGCheckRegistrationItem's seed was not found")
            return
        end
        verify(seed)
    end)
end

sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
