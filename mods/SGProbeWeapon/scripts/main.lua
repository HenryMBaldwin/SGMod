-- Equips the weapon content.json declares, with one game weapon's model and another's attacks, and swings it. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

-- mode: "room" swings the weapon in the test room, "choose" picks the mod's items in the hub, "read" records the hub.
local mod = sg.mod({ config = { mode = "room" } })

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local REACH_CM = 180
local SETTLE_MS = 1500
local SWING_MS = 2500
local ABILITY_FIELDS = {
    "PrimaryAbility",
    "PrimarySprintingAbility",
    "PrimaryFallingAbility",
    "SecondaryAbility",
    "UtilityAbility",
    "SpecialAbility",
    "DefensiveAbility",
    "BlockAbility",
}

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
end

---@return any
local function find(path)
    return sg.assets.find(path)
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

---@return any
local function pawn()
    return sg.player.controller().Pawn
end

local function equipped_weapon()
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == "weapon" then
            return item
        end
    end
    return nil
end

local function abilities()
    local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
    return library:GetAbilitySystemComponent(pawn())
end

-- The weapon's abilities as "<field> <class>", and whether the player has each.
local function ability_lines(object)
    local granted = {}
    for _, spec in ipairs(util.list(abilities().ActivatableAbilities.Items)) do
        if util.valid(spec.Ability) then
            granted[util.name(spec.Ability:GetClass()) or ""] = true
        end
    end
    local lines = {}
    for _, field in ipairs(ABILITY_FIELDS) do
        local class = object[field]
        if util.valid(class) then
            local name = util.name(class) or "unnamed"
            lines[#lines + 1] = string.format("%s %s %s", field, name, granted[name] and "granted" or "not granted")
        end
    end
    return table.concat(lines, "; ")
end

local function weapon_actors()
    local names = {}
    for _, actor in ipairs(FindAllOf("NG_TreeWeaponActor") or {}) do
        ---@cast actor any
        if actor:IsValid() then
            local parent = actor:GetAttachParentActor()
            names[#names + 1] = string.format(
                "%s (%s, attached to %s)",
                tostring(util.name(actor:GetClass())),
                actor.bHidden and "hidden" or "shown",
                util.valid(parent) and tostring(util.name(parent:GetClass())) or "nothing"
            )
        end
    end
    table.sort(names)
    return table.concat(names, ", ")
end

local function health(enemy)
    return enemy:GetComponentByClass(find("/Script/NinjaGarden.NG_SharedAttributeComponent")):GetHealth()
end

-- Spawns a Commoner in reach, activates the ability once and records the health the Commoner lost.
local function swing(name, ability, done)
    ---@type any
    local controller = sg.player.controller()
    local facing = { Pitch = 0, Yaw = 0, Roll = 0 }
    ---@type any
    local enemy = attempt("spawn a commoner", function()
        local at = pawn():K2_GetActorLocation()
        pawn():K2_SetActorRotation(facing, true)
        controller:SetControlRotation(facing)
        return pawn()
            :GetWorld()
            :SpawnActor(sg.assets.load(COMMONER), { X = at.X + REACH_CM, Y = at.Y, Z = at.Z }, facing)
    end)
    if not util.valid(enemy) then
        return done()
    end
    sg.timer.after(SETTLE_MS, function()
        local before = attempt("health before", function()
            return health(enemy)
        end)
        attempt(name .. ": activated", function()
            return abilities():TryActivateAbilityByClass(ability, true)
        end)
        sg.timer.after(SWING_MS // 2, function()
            find("/Script/Engine.Default__KismetSystemLibrary"):ExecuteConsoleCommand(
                controller,
                "Shot showui",
                controller
            )
        end)
        sg.timer.after(SWING_MS, function()
            attempt(name, function()
                return string.format("%.1f health lost", before - health(enemy))
            end)
            attempt("remove the commoner", function()
                enemy:K2_DestroyActor()
            end)
            sg.timer.after(500, done)
        end)
    end)
end

local function scalars(scaling)
    local lines = {}
    scaling.Scalars:ForEach(function(key, value)
        lines[#lines + 1] = key:get().TagName:ToString() .. " " .. string.format("%.2f", value:get())
    end)
    return string.format("%s + %s", tostring(scaling.BaseValue), table.concat(lines, ", "))
end

local function facts(object)
    local set = abilities():GetAttributeSet(find("/Script/NinjaGarden.NG_SharedAttributeSet"))
    ---@type any
    local state = sg.player.state()
    return string.format(
        "BasePhysicalDamage %s, BaseFatigueDamage %s, Strength %s",
        tostring(set.BasePhysicalDamage.CurrentValue),
        tostring(set.BaseFatigueDamage.CurrentValue),
        tostring(state.PlayerAttributeSet.Strength.CurrentValue)
    ),
        object
end

local function probe()
    local start = equipped_weapon() --[[@as any]]
    step("weapon at the start", start and start.id or "none")
    step("weapon actors at the start", weapon_actors())
    step("the player at the start", (facts()))
    local item = sg.content.items.get("weapon", mod.name .. "_Edge") --[[@as any]]
    if not item then
        step("item", "not in the catalog")
        return finish()
    end
    ---@type any
    local object = item.object
    step("item", string.format("%s, class %s, name %s", item.tag, tostring(util.name(object:GetClass())), item.name))
    attempt("flavor", function()
        return object.ItemFlavor:ToString()
    end)
    attempt("model", function()
        return util.name(object.InstanceType)
    end)
    attempt("upgrades", function()
        local names = {}
        for index, upgrade in ipairs(util.list(object.Upgrades)) do
            names[index] = util.name(upgrade)
        end
        return table.concat(names, ", ")
    end)
    attempt("card: physical", function()
        return scalars(object.PhysicalDamage)
    end)
    attempt("card: fatigue", function()
        return scalars(object.FatigueDamage)
    end)
    attempt("card: Strength on the weapon", function()
        return object.Strength
    end)
    attempt("the effect's own tags", function()
        local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
        local names = {}
        for index, tag in ipairs(util.list(library:GetGameplayEffectAssetTags(object.GameplayEffect).GameplayTags)) do
            names[index] = tag.TagName:ToString()
        end
        return table.concat(names, ", ")
    end)
    ---@type any
    local state = sg.player.state()
    attempt("equip", function()
        state:EquipItem(object, 1, false)
    end)
    sg.timer.after(SETTLE_MS * 2, function()
        local now = equipped_weapon()
        step("weapon equipped", now and now.id or "none")
        step("weapon actors", weapon_actors())
        step("the player with it", (facts()))
        attempt("abilities", function()
            return ability_lines(object)
        end)
        swing("primary", object.PrimaryAbility, function()
            swing("special", object.SpecialAbility, function()
                attempt("equip the first weapon again", function()
                    state:EquipItem(start.object, 1, false)
                end)
                sg.timer.after(SETTLE_MS * 2, function()
                    local last = equipped_weapon()
                    step("weapon at the end", last and last.id or "none")
                    step("the player at the end", (facts()))
                    finish()
                end)
            end)
        end)
    end)
end

local NEXT_CLICKED =
    "BndEvt__W_Class_Card_Carousel_NextClassButton_K2Node_ComponentBoundEvent_1_CommonButtonBaseClicked__DelegateSignature"
local PREVIOUS_CLICKED =
    "BndEvt__W_Class_Card_Carousel_PreviousClassButton_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature"
local CONFIRM_CLICKED =
    "BndEvt__W_ClassWeaponSelection_Confirm_Button_K2Node_ComponentBoundEvent_3_CommonButtonBaseClicked__DelegateSignature"
local SCREEN_SETTLE_MS = 3000

local function held(kind)
    local ids = {}
    for _, item in ipairs(sg.player.equipped_items()) do
        if item.kind == kind then
            ids[#ids + 1] = item.id
        end
    end
    return table.concat(ids, ", ")
end

local function held_all()
    return string.format("weapon %s | class %s | calling %s", held("weapon"), held("class"), held("calling"))
end

local function listed(carousel)
    local names = {}
    for index, object in ipairs(util.list(carousel.Items)) do
        names[index] = util.unwrap(object).ItemName:ToString()
    end
    return #names .. ": " .. table.concat(names, ", ")
end

local function shown(carousel)
    return carousel.Switcher:GetActiveWidget().Item
end

-- Clicks the carousel's next button, then its previous button, until it shows the item. Returns the clicks made.
local function browse_to(carousel, object)
    local count = #util.list(carousel.Items)
    local clicks = 0
    for _, button in ipairs({ { NEXT_CLICKED, "NextClassButton" }, { PREVIOUS_CLICKED, "PreviousClassButton" } }) do
        for _ = 1, count do
            if util.address(shown(carousel)) == util.address(object) then
                return clicks
            end
            carousel[button[1]](carousel, carousel[button[2]])
            clicks = clicks + 1
        end
    end
    if util.address(shown(carousel)) ~= util.address(object) then
        error("the carousel never showed the item")
    end
    return clicks
end

-- Opens the game's class and weapon screen, browses to the mod's class and weapon and clicks confirm.
local function choose_on_the_screen(done)
    local edge = sg.content.items.get("weapon", mod.name .. "_Edge") --[[@as any]]
    local vanguard = sg.content.items.get("class", mod.name .. "_Vanguard") --[[@as any]]
    local calling = sg.content.items.get("calling", mod.name .. "_Rootcall") --[[@as any]]
    step(
        "the mod's class",
        vanguard
                and string.format(
                    "%s, relic %s, passive %s, Strength %s",
                    vanguard.tag,
                    tostring(util.name(vanguard.object.UtilityItem)),
                    vanguard.object.PassiveText:ToString(),
                    tostring(vanguard.object.Strength)
                )
            or "not in the catalog"
    )
    ---@type any
    local screen = attempt("open the class and weapon screen", function()
        ---@type any
        local controller = sg.player.controller()
        return find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"):PushContentToLayer_ForPlayer(
            controller.Player,
            require("sgmod.core.tags").struct("UI.Layer.GameMenu"),
            sg.assets.load("/Game/UI/ClassSelection/W_ClassWeaponSelection.W_ClassWeaponSelection_C")
        )
    end)
    sg.timer.after(SCREEN_SETTLE_MS, function()
        attempt("classes listed", function()
            return listed(screen.ClassCarousel)
        end)
        attempt("weapons listed", function()
            return listed(screen.WeaponCarousel)
        end)
        attempt("browse to the mod's class", function()
            return browse_to(screen.ClassCarousel, vanguard.object) .. " clicks"
        end)
        attempt("browse to the mod's weapon", function()
            return browse_to(screen.WeaponCarousel, edge.object) .. " clicks"
        end)
        sg.timer.after(1000, function()
            attempt("the screen shows", function()
                local controller = sg.player.controller()
                find("/Script/Engine.Default__KismetSystemLibrary"):ExecuteConsoleCommand(
                    controller,
                    "Shot showui",
                    controller
                )
                return shown(screen.ClassCarousel).ItemName:ToString()
                    .. " and "
                    .. shown(screen.WeaponCarousel).ItemName:ToString()
            end)
            sg.timer.after(1500, function()
                attempt("click confirm", function()
                    screen[CONFIRM_CLICKED](screen, screen.Confirm_Button)
                end)
                sg.timer.after(2000, function()
                    attempt("choose the mod's calling", function()
                        local library = find("/Script/Engine.Default__KismetSystemLibrary")
                        ---@type any
                        local state, controller = sg.player.state(), sg.player.controller()
                        state:EquipItem(calling.object, 1, false)
                        controller:SetDefaultMushroom(library:GetPrimaryAssetIdFromObject(calling.object))
                    end)
                    sg.timer.after(1000, function()
                        step("held after choosing", held_all())
                        step("the player after choosing", (facts()))
                        done()
                    end)
                end)
            end)
        end)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 1 then
        sg.timer.after(500, function()
            step("held in the hub", held_all())
            if mod.config.mode == "choose" then
                choose_on_the_screen(finish)
            elseif mod.config.mode == "read" then
                step("the player in the hub", (facts()))
                finish()
            end
        end)
    end
    if loads == 2 then
        sg.timer.after(ROOM_READY_MS, function()
            local ok, err = pcall(probe)
            if not ok then
                step("probe", "error: " .. tostring(err))
                finish()
            end
        end)
    end
end)
