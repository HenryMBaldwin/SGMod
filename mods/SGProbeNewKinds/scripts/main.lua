-- Copies one calling, weapon, class and relic with no unlock and records whether the game's lists and screens include the copies.

local sg = require("sgmod")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local mod = sg.mod({})

local KINDS = { "calling", "weapon", "class", "relic" }
-- The asset manager's list for each kind that has one.
local LISTS = { calling = "Mushrooms", weapon = "Weapons", class = "Classes" }
local SETTLE_FRAMES = 120

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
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

local function contains(list, object)
    for _, each in ipairs(util.list(list)) do
        if util.address(each) == util.address(object) then
            return true
        end
    end
    return false
end

-- What the game's item query returns for a family, as its screens ask: droppable items the player may have.
local function queried(family, ignore_requirements)
    ---@type any
    local library = sg.assets.find(sg.game.paths.objects.item_library)
    return library:GetItems(
        sg.player.controller().Pawn,
        { GameplayTags = { tags.struct("Item." .. family) } },
        { GameplayTags = {} },
        true,
        ignore_requirements == true
    )
end

local function check(kind)
    local family = sg.game.paths.item_families[kind]
    local source = sg.content.items.of_kind(kind)[1]
    local before = #util.list(queried(family))
    local copy, err = sg.register.item({ id = "New_" .. kind, from = source, name = "Probe " .. kind, unlock = false })
    if not copy then
        return "could not copy " .. tostring(source and source.id) .. ": " .. tostring(err)
    end
    ---@type any
    local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
    local listed = LISTS[kind] and tostring(contains(manager[LISTS[kind]], copy.object)) or "no list"
    local after = queried(family)
    local unlock = util.safe(function()
        return source.object.UnlockedTag.TagName:ToString()
    end)
    return string.format(
        "copied %s as %s (%s); the game's query: %d before, %d after, the copy in it: %s; in %s: %s; "
            .. "the source in the query: %s, its unlock %s; ignoring requirements the copy is in: %s",
        source.id,
        copy.tag,
        util.class_name(copy.object),
        before,
        #util.list(after),
        tostring(contains(after, copy.object)),
        LISTS[kind] or "-",
        listed,
        tostring(contains(after, source.object)),
        tostring(unlock),
        tostring(contains(queried(family, true), copy.object))
    )
end

local EQUIP_SETTLE_FRAMES = 90
local ADDED_STRENGTH = 40

local function strength()
    ---@type any
    local state = sg.player.state()
    return state.PlayerAttributeSet.Strength.CurrentValue
end

local function equipped_ids()
    local ids = {}
    for _, item in ipairs(sg.player.equipped_items()) do
        ids[#ids + 1] = item.kind .. ":" .. item.id
    end
    table.sort(ids)
    return table.concat(ids, ", ")
end

-- Equips a copy of the player's own weapon that has more Strength and records what the player ends up with.
local function equip_stronger_weapon(done)
    ---@type any
    local state = sg.player.state()
    local current
    for _, item in ipairs(sg.player.equipped_items()) do
        current = item.kind == "weapon" and item or current
    end
    if not current then
        step("equip", "the player has no weapon equipped: " .. equipped_ids())
        return done()
    end
    ---@type any
    local source_object = current.object
    local base = source_object.Strength
    local copy = attempt("copy the equipped weapon", function()
        local made, err = sg.register.item({
            id = "Stronger",
            from = current,
            name = "Stronger " .. current.name,
            unlock = false,
            set = { Strength = base + ADDED_STRENGTH },
        })
        assert(made, err)
        return made
    end)
    if not copy then
        return done()
    end
    step("weapon", string.format("%s has Strength %s, the copy %s", current.id, base, copy.object.Strength))
    step("player Strength before", strength())
    step("equipped before", equipped_ids())
    attempt("equip the copy", function()
        state:EquipItem(copy.object, 1, false)
    end)
    sg.timer.after_frames(EQUIP_SETTLE_FRAMES, function()
        step("player Strength with the copy", strength())
        step("equipped with the copy", equipped_ids())
        attempt("equip the original again", function()
            state:EquipItem(source_object, 1, false)
        end)
        sg.timer.after_frames(EQUIP_SETTLE_FRAMES, function()
            step("player Strength with the original", strength())
            step("equipped with the original", equipped_ids())
            done()
        end)
    end)
end

local SCREEN_SETTLE_MS = 3000

---@return any
local function push(class_path)
    ---@type any
    local controller = sg.player.controller()
    ---@diagnostic disable-next-line: undefined-field
    return sg.assets.find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"):PushContentToLayer_ForPlayer(
        controller.Player,
        tags.struct("UI.Layer.GameMenu"),
        sg.assets.load(class_path)
    )
end

local function names(objects)
    local list = {}
    for index, object in ipairs(util.list(objects)) do
        list[index] = util.safe(function()
            return util.unwrap(object).ItemName:ToString()
        end) or tostring(util.name(util.unwrap(object)))
    end
    return #list .. ": " .. table.concat(list, ", ")
end

local function screenshot()
    local controller = sg.player.controller()
    ---@diagnostic disable-next-line: undefined-field
    sg.assets
        .find("/Script/Engine.Default__KismetSystemLibrary")
        :ExecuteConsoleCommand(controller, "Shot showui", controller)
end

-- Opens the callings view and the class and weapon screen and records what each lists.
local function show_screens(done)
    ---@type any
    local callings = attempt("open the callings view", function()
        return push("/Game/UI/Callings/W_CallingsView.W_CallingsView_C")
    end)
    sg.timer.after(SCREEN_SETTLE_MS, function()
        attempt("callings listed", function()
            return names(callings.Callings:GetListItems())
        end)
        attempt("screenshot", screenshot)
        sg.timer.after(1000, function()
            attempt("close the callings view", function()
                callings:DeactivateWidget()
            end)
            ---@type any
            local selection = attempt("open the class and weapon screen", function()
                return push("/Game/UI/ClassSelection/W_ClassWeaponSelection.W_ClassWeaponSelection_C")
            end)
            sg.timer.after(SCREEN_SETTLE_MS, function()
                attempt("classes listed", function()
                    return names(selection.ClassCarousel.Items)
                end)
                attempt("weapons listed", function()
                    return names(selection.WeaponCarousel.Items)
                end)
                attempt("screenshot", screenshot)
                sg.timer.after(1000, done)
            end)
        end)
    end)
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        attempt("weapon numbers from content.json", function()
            ---@type any
            local weapon = sg.content.items.get("weapon", "WinGreatsword").object
            return string.format(
                "Strength %s, PhysicalDamage.BaseValue %s, MaxFatigue %s",
                tostring(weapon.Strength),
                tostring(weapon.PhysicalDamage.BaseValue),
                tostring(weapon.MaxFatigue)
            )
        end)
        for _, kind in ipairs(KINDS) do
            attempt(kind, function()
                return check(kind)
            end)
        end
        equip_stronger_weapon(function()
            show_screens(finish)
        end)
    end)
end)
