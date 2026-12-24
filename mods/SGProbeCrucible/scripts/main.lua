-- Checks the installed SGCrucible mod. Run with --keep SGCrucible, and with SGTestRoom unless config.lua sets mode.

local sg = require("sgmod")
local util = require("sgmod.core.util")

-- mode: "room" checks the rules, Primordial Form and Mutiny in the test room, "hub" takes Trinitarian on the callings
-- screen, "statue" stands the Crucible's statue in the room.
local mod = sg.mod({ config = { mode = "room" } })

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_NewSeed.BP_SeedChoice_NewSeed_C"
local CRUCIBLE = "SGCrucible"
local UPGRADE_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_UpgradeSeed.BP_SeedChoice_UpgradeSeed_C"
local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local SETTLE_MS = 1500
local STATUES = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        ---@diagnostic disable-next-line: undefined-field
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

---@return any
local function crucible(kind, id)
    return sg.content.items.get(kind, CRUCIBLE .. "_" .. id)
end

---@return any
local function pawn()
    return sg.player.controller().Pawn
end

---@return any
local function state()
    return sg.player.state()
end

---@return any
local function open_picker()
    for _, screen in ipairs(FindAllOf("W_CruciblePicker_C") or {}) do
        ---@cast screen any
        if screen:IsValid() and screen:IsActivated() then
            return screen
        end
    end
end

-- A screenshot with the game's screens in it, or of the world alone.
local function screenshot(with_screens)
    local controller = sg.player.controller()
    ---@diagnostic disable-next-line: undefined-field
    sg.assets
        .find("/Script/Engine.Default__KismetSystemLibrary")
        :ExecuteConsoleCommand(controller, with_screens == false and "Shot" or "Shot showui", controller)
end

-- Chooses the deities on the mod's picker, if it is open, and confirms.
local function pick(name, ids, done)
    local screen = open_picker()
    if not screen then
        return done()
    end
    local wanted, listed, before, cards = {}, {}, {}, {}
    for _, id in ipairs(ids) do
        wanted[id] = true
    end
    local by_name = {}
    for _, deity in ipairs(sg.content.deities.all()) do
        by_name[deity.name] = deity.id
    end
    for position = 0, screen.Options:GetChildrenCount() - 1 do
        local card = screen.Options:GetChildAt(position)
        local label = card.Name:GetText():ToString()
        local id = by_name[label] or label
        listed[#listed + 1] = id
        local chosen = card.Content:GetRenderOpacity() > 0.5
        if chosen then
            before[#before + 1] = id
        end
        cards[#cards + 1] = { widget = card, chosen = chosen, wanted = wanted[id] == true }
    end
    -- A full hand takes no more, so the unwanted are put down before the wanted are taken.
    for _, take in ipairs({ false, true }) do
        for _, card in ipairs(cards) do
            if card.chosen ~= card.wanted and card.wanted == take then
                card.widget:BP_OnClicked()
            end
        end
    end
    sg.timer.after(1000, function()
        local hint = screen.Hint:GetText():ToString()
        local focused = tostring(cards[1] and cards[1].widget:HasAnyUserFocus())
        screenshot()
        sg.timer.after(1500, function()
            sg.ui.close(screen)
            sg.timer.after(1000, function()
                step(
                    name,
                    string.format(
                        "listed %s; chosen before: %s; %s; first card focused %s; open after back: %s",
                        table.concat(listed, ", "),
                        table.concat(before, ", "),
                        hint,
                        focused,
                        tostring(open_picker() ~= nil)
                    )
                )
                done()
            end)
        end)
    end)
end

mod.log:info("mode %s", tostring(mod.config.mode))
local RESTRICTION_DEITIES = { "matriarch", "reflection", "tree" }

local function hold(items, fn)
    for _, item in ipairs(items) do
        state():EquipItem(item.object, 1, false)
    end
    sg.timer.after(SETTLE_MS, function()
        if open_picker() then
            return pick("picker: Earthly Restriction", RESTRICTION_DEITIES, function()
                fn(function(done)
                    for _, item in ipairs(items) do
                        state():UnEquipItem(item.object, 1)
                    end
                    sg.timer.after(500, done)
                end)
            end)
        end
        fn(function(done)
            for _, item in ipairs(items) do
                state():UnEquipItem(item.object, 1)
            end
            sg.timer.after(500, done)
        end)
    end)
end

-- Spawns a chest for the local player, rolls it and gives the seeds it holds and the picks it allows.
local function roll(class, decree, done)
    local at = pawn():K2_GetActorLocation()
    ---@type any
    local chest = pawn():GetWorld():SpawnActor(sg.assets.load(class), { X = at.X + 300, Y = at.Y, Z = at.Z }, {})
    sg.timer.after(SETTLE_MS, function()
        local ok, err = pcall(function()
            -- The game sets the chest's player when one opens it.
            chest.PlayerStateRef = state()
            chest.FathersFavor = decree
            chest:GenerateLootList()
        end)
        sg.timer.after(500, function()
            local seeds, picks = {}, 1
            for position, object in ipairs(util.list(chest.LootList)) do
                local item = sg.content.items.from_object(object)
                seeds[position] = item and (item.id .. " (" .. tostring(item.deity) .. ")") or "unknown"
            end
            for _, name in ipairs(util.list(chest.Tags)) do
                if name:ToString() == "SGMod.PickAgain" then
                    picks = picks + 1
                end
            end
            chest:K2_DestroyActor()
            done(
                ok and string.format("%d seeds, %d picks: %s", #seeds, picks, table.concat(seeds, ", "))
                    or ("error: " .. tostring(err))
            )
        end)
    end)
end

-- Each case: its name, the chest's class, whether it has the game's By Ancient Decree, the blessings held, and
-- whether the player also holds two seeds.
local CHESTS = {
    { "chest: nothing", CHEST, false, {} },
    { "chest: Indecisive", CHEST, false, { "Indecisive" } },
    { "chest: By Ancient Decree and Indecisive", CHEST, true, { "Indecisive" } },
    { "chest: Earthly Restriction", CHEST, false, { "EarthlyRestriction" } },
    { "chest: Earthly Restriction and Indecisive", CHEST, false, { "EarthlyRestriction", "Indecisive" } },
    { "chest: Fertilizer on a plain chest", CHEST, false, { "Fertilizer" } },
    { "upgrade chest: nothing", UPGRADE_CHEST, false, {}, true },
    { "upgrade chest: Fertilizer", UPGRADE_CHEST, false, { "Fertilizer" }, true },
}

local function chests(index, done)
    local case = CHESTS[index]
    if not case then
        return done()
    end
    local held = {}
    for position, id in ipairs(case[4]) do
        held[position] = crucible("blessing", id)
    end
    -- An upgrade chest offers upgrades only to a player who has seeds.
    if case[5] then
        held[#held + 1] = sg.content.items.get("seed", "Wildfire")
        held[#held + 1] = sg.content.items.get("seed", "HealStatBuff")
    end
    hold(held, function(release)
        roll(case[2], case[3], function(result)
            step(case[1], result)
            release(function()
                chests(index + 1, done)
            end)
        end)
    end)
end

local statue_deities = {}
sg.events.on("statue_setup", function(event)
    statue_deities[#statue_deities + 1] = tostring(event.deity and event.deity.id or event.deity_tag)
end)

local function statues(name, rounds, done)
    if rounds == 0 then
        return done()
    end
    local at = pawn():K2_GetActorLocation()
    statue_deities = {}
    ---@type any
    local group = pawn():GetWorld():SpawnActor(sg.assets.load(STATUES), { X = at.X - 600, Y = at.Y, Z = at.Z }, {})
    sg.timer.after(SETTLE_MS, function()
        step(name, string.format("%d statues: %s", #statue_deities, table.concat(statue_deities, ", ")))
        group:K2_DestroyActor()
        sg.timer.after(500, function()
            statues(name, rounds - 1, done)
        end)
    end)
end

local function abilities()
    local library = sg.assets.find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary") --[[@as any]]
    return library:GetAbilitySystemComponent(pawn())
end

local function relic_works()
    local ability
    for _, spec in ipairs(util.list(abilities().ActivatableAbilities.Items)) do
        local name = util.valid(spec.Ability) and util.name(spec.Ability:GetClass()) or ""
        if name:find("^GA_Utility_") then
            ability = spec.Ability:GetClass()
        end
    end
    return tostring(abilities():TryActivateAbilityByClass(ability, true))
end

local function primordial(done)
    local blessing = crucible("blessing", "PrimordialForm")
    local before = state().LevelUps
    state():EquipItem(blessing.object, 1, false)
    sg.timer.after(SETTLE_MS, function()
        step("Primordial Form: relic works", relic_works())
        step("Primordial Form: level ups", string.format("%s to %s", tostring(before), tostring(state().LevelUps)))
        state():EquipItem(blessing.object, 1, false)
        sg.timer.after(SETTLE_MS, function()
            step("Primordial Form: level ups after it is equipped again", tostring(state().LevelUps))
            state():UnEquipItem(blessing.object, 1)
            sg.timer.after(SETTLE_MS * 4, function()
                step("taken off once after two equips: relic works", relic_works())
                state():UnEquipItem(blessing.object, 1)
                sg.timer.after(SETTLE_MS * 4, function()
                    step("taken off twice: relic works", relic_works())
                    done()
                end)
            end)
        end)
    end)
end

local function summons()
    local count = 0
    for _, enemy in ipairs(FindAllOf("BP_Commoner_C") or {}) do
        ---@cast enemy any
        if enemy:IsValid() and enemy:IsSummon() and not enemy:IsDeadOrDying() then
            count = count + 1
        end
    end
    return count
end

-- Kills a Commoner with the player's weapon and records how many summons there are afterwards.
local function kill(name, done)
    local at = pawn():K2_GetActorLocation()
    local facing = { Pitch = 0, Yaw = 0, Roll = 0 }
    pawn():K2_SetActorRotation(facing, true)
    sg.player.controller():SetControlRotation(facing)
    ---@type any
    local enemy = pawn():GetWorld():SpawnActor(sg.assets.load(COMMONER), { X = at.X + 130, Y = at.Y, Z = at.Z }, facing)
    local weapon
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == "weapon" then
            weapon = item --[[@as any]]
        end
    end
    local before = summons()
    local function swing(tries)
        if not util.valid(enemy) or enemy:IsDeadOrDying() or tries > 6 then
            return sg.timer.after(SETTLE_MS * 2, function()
                step(name, string.format("killed after %d swings, summons %d to %d", tries - 1, before, summons()))
                done()
            end)
        end
        abilities():TryActivateAbilityByClass(weapon.object.PrimaryAbility, true)
        sg.timer.after(2500, function()
            swing(tries + 1)
        end)
    end
    sg.timer.after(SETTLE_MS, function()
        swing(1)
    end)
end

local function probe()
    step(
        "the mod's items",
        string.format(
            "%s, %s",
            tostring(crucible("blessing", "Mutiny") ~= nil),
            tostring(crucible("calling", "Trinitarian") ~= nil)
        )
    )
    chests(1, function()
        statues("statues: nothing", 1, function()
            hold({ crucible("calling", "Trinitarian") }, function(release)
                statues("statues: Trinitarian", 3, function()
                    release(function()
                        primordial(function()
                            kill("kill without Mutiny", function()
                                hold({ crucible("blessing", "Mutiny") }, function(release_mutiny)
                                    kill("kill with Mutiny", function()
                                        release_mutiny(finish)
                                    end)
                                end)
                            end)
                        end)
                    end)
                end)
            end)
        end)
    end)
end

local only_deity = nil
sg.offers.rule("prayer_statues", function(offer)
    if only_deity then
        offer.items = { sg.content.deities.by_id(only_deity) }
        offer.count = 1
    end
end)

-- Stands the Crucible's statue beside the Heretic's in front of the player and records the meshes it is made of.
local function statue()
    only_deity = CRUCIBLE .. "_Crucible"
    local at = pawn():K2_GetActorLocation()
    local facing = { Pitch = 0, Yaw = 180, Roll = 0 }
    pawn():K2_SetActorRotation(facing, true)
    sg.player.controller():SetControlRotation({ Pitch = 8, Yaw = 180, Roll = 0 })
    local seen
    sg.events.on("statue_setup", function(event)
        seen = event.statue
    end)
    pawn():GetWorld():SpawnActor(sg.assets.load(STATUES), { X = at.X - 750, Y = at.Y - 250, Z = at.Z }, {})
    sg.timer.after(SETTLE_MS, function()
        local crucible_statue = seen
        only_deity = "heretic"
        pawn():GetWorld():SpawnActor(sg.assets.load(STATUES), { X = at.X - 750, Y = at.Y + 250, Z = at.Z }, {})
        sg.timer.after(SETTLE_MS, function()
            seen = crucible_statue
        end)
    end)
    sg.timer.after(SETTLE_MS * 4, function()
        local meshes = {}
        local class = sg.assets.find("/Script/Engine.StaticMeshComponent")
        for _, component in ipairs(util.list(seen:K2_GetComponentsByClass(class))) do
            local mesh = component.StaticMesh
            meshes[#meshes + 1] = util.valid(mesh) and util.name(mesh) or "none"
        end
        step(
            "the Crucible's statue",
            string.format("%s: %s", table.concat(statue_deities, ", "), table.concat(meshes, ", "))
        )
        screenshot(false)
        sg.timer.after(2000, function()
            -- Prays at the Crucible's statue and records the choice screen's icon and blessings.
            local location = seen:K2_GetActorLocation()
            pawn():K2_SetActorLocation({ X = location.X + 150, Y = location.Y, Z = location.Z + 100 }, false, {}, true)
            sg.timer.after(SETTLE_MS, function()
                seen:PostInteract(pawn(), seen:GetComponentByClass(sg.assets.find("/Script/Engine.PrimitiveComponent")))
                sg.timer.after(5000, function()
                    ---@type any
                    local screen = FindFirstOf("W_BlessingChoice_C")
                    local places = {}
                    for index, card in ipairs(util.list(screen.BlessingWidgetArray)) do
                        places[index] = tostring(util.safe(function()
                            return card.Item.ItemName:ToString()
                        end))
                    end
                    step(
                        "the choice screen",
                        string.format(
                            "icon %s: %s",
                            tostring(util.name(screen.DietyIcon.Brush.ResourceObject)),
                            table.concat(places, ", ")
                        )
                    )
                    screenshot()
                    local restriction = crucible("blessing", "EarthlyRestriction")
                    local held_card
                    for _, card in ipairs(util.list(screen.BlessingWidgetArray)) do
                        if util.valid(card.Item) and util.address(card.Item) == util.address(restriction.object) then
                            held_card = card
                        end
                    end
                    if not held_card then
                        step("Earthly Restriction's card", "not offered")
                        sg.timer.after(2000, finish)
                        return
                    end
                    local function after_choosing()
                        sg.timer.after(3000, function()
                            step(
                                "after choosing",
                                string.format(
                                    "blessing held %s; picker open %s",
                                    tostring(sg.player.has(restriction)),
                                    tostring(open_picker() ~= nil)
                                )
                            )
                            finish()
                        end)
                    end
                    local function after_backing_out()
                        step(
                            "after backing out",
                            string.format(
                                "choice screen active %s; blessing held %s",
                                tostring(screen:IsActivated()),
                                tostring(sg.player.has(restriction))
                            )
                        )
                        held_card:BP_OnClicked()
                        sg.timer.after(SETTLE_MS, function()
                            pick("picker: Earthly Restriction", { "heretic", "tree", "dream" }, after_choosing)
                        end)
                    end
                    sg.timer.after(2000, function()
                        held_card:BP_OnClicked()
                        sg.timer.after(SETTLE_MS, function()
                            step("picker open when Earthly Restriction is clicked", tostring(open_picker() ~= nil))
                            pick("picker: Earthly Restriction, backed out of", {}, after_backing_out)
                        end)
                    end)
                end)
            end)
        end)
    end)
end

-- Screenshots each deity's statue up close, one after another.
local function gallery()
    local ids = { "dream", "heretic", "keeper", "matriarch", "reflection", "tree", CRUCIBLE .. "_Crucible" }
    local at = pawn():K2_GetActorLocation()
    pawn():K2_SetActorRotation({ Pitch = 0, Yaw = 180, Roll = 0 }, true)
    sg.player.controller():SetControlRotation({ Pitch = mod.config.pitch or 0, Yaw = 180, Roll = 0 })
    pawn():SetActorHiddenInGame(true)
    local seen
    sg.events.on("statue_setup", function(event)
        seen = event.statue
    end)
    local function show(index)
        if index > #ids then
            return finish()
        end
        only_deity = ids[index]
        local distance = mod.config.distance or 420
        local group = pawn()
            :GetWorld()
            :SpawnActor(sg.assets.load(STATUES), { X = at.X - distance, Y = at.Y, Z = at.Z }, {})
        sg.timer.after(SETTLE_MS * 3, function()
            step("statue " .. ids[index], tostring(seen and util.name(seen)))
            screenshot(false)
            sg.timer.after(1500, function()
                if util.valid(seen) then
                    seen:K2_DestroyActor()
                end
                group:K2_DestroyActor()
                show(index + 1)
            end)
        end)
    end
    show(1)
end

-- Takes Trinitarian with the game's callings screen open, chooses deities on the picker and records what is left open.
local function hub()
    step("map", sg.player.map())
    local callings = sg.ui.push("/Game/UI/Callings/W_CallingsView.W_CallingsView_C") --[[@as any]]
    local calling = crucible("calling", "Trinitarian")
    local chosen = { "heretic", "matriarch", "reflection" }
    local function select_trinitarian(then_do)
        callings.Callings:BP_SetSelectedItem(calling.object)
        sg.timer.after(SETTLE_MS, then_do)
    end
    local function closed_screen()
        sg.ui.close(callings)
        state():EquipDefaultCalling(calling.object, 1)
        sg.timer.after(SETTLE_MS, function()
            step("picker open when taken with the callings screen closed", tostring(open_picker() ~= nil))
            finish()
        end)
    end
    local function again()
        callings.Callings:BP_ClearSelection()
        select_trinitarian(function()
            pick("picker: Trinitarian, taken again", chosen, closed_screen)
        end)
    end
    local function choose()
        select_trinitarian(function()
            pick("picker: Trinitarian", chosen, function()
                step("callings screen still open", tostring(callings:IsActivated()))
                again()
            end)
        end)
    end
    sg.timer.after(3000, function()
        local names = {}
        for index, object in ipairs(util.list(callings.Callings:GetListItems())) do
            names[index] = util.unwrap(object).ItemName:ToString()
        end
        step("callings the game's screen lists", #names .. ": " .. table.concat(names, ", "))
        callings.Callings:BP_ClearSelection()
        select_trinitarian(function()
            step("picker open after Trinitarian is taken", tostring(open_picker() ~= nil))
            pick("picker: Trinitarian, backed out of", {}, function()
                local selected = callings.Callings:BP_GetSelectedItem()
                step(
                    "after backing out",
                    string.format(
                        "callings screen active %s; selected %s; Trinitarian held %s",
                        tostring(callings:IsActivated()),
                        util.valid(selected) and util.unwrap(selected).ItemName:ToString() or "none",
                        tostring(sg.player.has(calling))
                    )
                )
                choose()
            end)
        end)
    end)
end

local function describe(screen)
    local controller = sg.player.controller() --[[@as any]]
    return string.format(
        "activated %s, visibility %s, input %s, back handler %s, modal %s, cursor %s, capture %s, hide cursor %s, "
            .. "activation focus %s, restore focus %s, focusable %s, set visibility %s",
        tostring(screen:IsActivated()),
        tostring(screen:GetVisibility()),
        tostring(screen.InputConfig),
        tostring(screen.bIsBackHandler),
        tostring(screen.bIsModal),
        tostring(controller.bShowMouseCursor),
        tostring(screen.GameMouseCaptureMode),
        tostring(screen.bInHideCursorDuringViewportCapture),
        tostring(screen.bSupportsActivationFocus),
        tostring(screen.bAutoRestoreFocus),
        tostring(screen.bIsFocusable),
        tostring(screen.bSetVisibilityOnActivated)
    )
end

local function look()
    local callings = sg.ui.push("/Game/UI/Callings/W_CallingsView.W_CallingsView_C") --[[@as any]]
    sg.timer.after(3000, function()
        step("callings screen alone", describe(callings))
        screenshot()
        sg.timer.after(1500, function()
            callings.Callings:BP_ClearSelection()
            callings.Callings:BP_SetSelectedItem(crucible("calling", "Trinitarian").object)
            sg.timer.after(SETTLE_MS, function()
                local picker = open_picker() --[[@as any]]
                step("picker", picker and describe(picker) or "not open")
                step("callings screen under the picker", describe(callings))
                step("the picker's focus target", picker and tostring(util.name(picker.FocusTarget)) or "none")
                pick("picker", { "heretic", "matriarch", "tree" }, function()
                    step("callings screen after the picker closes", describe(callings))
                    finish()
                end)
            end)
        end)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 1 and (mod.config.mode == "hub" or mod.config.mode == "look") then
        sg.timer.after(500, function()
            local ok, err = pcall(mod.config.mode == "look" and look or hub)
            if not ok then
                step("hub", "error: " .. tostring(err))
                finish()
            end
        end)
    end
    if loads == 2 then
        sg.timer.after(ROOM_READY_MS, function()
            local ok, err =
                pcall(mod.config.mode == "gallery" and gallery or mod.config.mode == "statue" and statue or probe)
            if not ok then
                step("probe", "error: " .. tostring(err))
                finish()
            end
        end)
    end
end)
