-- Equips a weapon whose model, weapon actor and instance class come from the mod's pak, and swings it. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local COMMONER = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"
local REACH_CM = 130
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
            local at, held_by = actor:K2_GetActorLocation(), pawn():K2_GetActorLocation()
            names[#names + 1] = string.format(
                "%s (mesh %s, %d bones, %.0f cm from the player, socket %s, attached to %s)",
                tostring(util.name(actor:GetClass())),
                tostring(util.name(actor.Mesh.SkeletalMesh)),
                actor.Mesh:GetNumBones(),
                math.sqrt((at.X - held_by.X) ^ 2 + (at.Y - held_by.Y) ^ 2 + (at.Z - held_by.Z) ^ 2),
                tostring(actor:GetAttachParentSocketName():ToString()),
                util.valid(parent) and tostring(util.name(parent:GetClass())) or "nothing"
            )
        end
    end
    table.sort(names)
    return table.concat(names, "; ")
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
            find("/Script/Engine.Default__KismetSystemLibrary"):ExecuteConsoleCommand(controller, "Shot", controller)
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

local DAMAGE_TYPES = { "Physical", "Fire", "Lightning", "Blight", "Soul", "Sanguine" }
local DAMAGE_WEAPONS = { "Physical", "Fire", "Lightning", "Blight", "Soul", "Sanguine" }
local STATS = { "Strength", "Faith", "Intelligence", "Resilience", "Stamina", "Swiftness", "Finesse", "Luck" }

local function stats()
    ---@type any
    local state = sg.player.state()
    local parts = {}
    for index, stat in ipairs(STATS) do
        parts[index] = string.format("%s %.0f", stat, state.PlayerAttributeSet[stat].CurrentValue)
    end
    local shared = abilities():GetAttributeSet(find("/Script/NinjaGarden.NG_SharedAttributeSet"))
    return table.concat(parts, ", ")
        .. string.format(", base physical damage %.1f", shared.BasePhysicalDamage.CurrentValue)
end

local function probe()
    local start = equipped_weapon() --[[@as any]]
    step("weapon at the start", start and start.id or "none")
    step("stats at the start", stats())
    local item = sg.content.items.get("weapon", mod.name .. "_Blade") --[[@as any]]
    if not item then
        step("item", "not in the catalog")
        return finish()
    end
    ---@type any
    local object = item.object
    attempt("instance class", function()
        local defaults = object.InstanceType:GetCDO()
        local spawn = util.list(defaults.ActorsToSpawn)[1]
        return string.format(
            "%s spawns %s at %s, anim layer %s, equip montage %s",
            tostring(util.name(object.InstanceType)),
            tostring(util.name(spawn.ActorToSpawn)),
            spawn.AttachSocket:ToString(),
            tostring(util.name(defaults.TreeEquippedAnimLayer)),
            tostring(util.name(defaults.TreeEquipMontage))
        )
    end)
    ---@type any
    local state = sg.player.state()
    attempt("equip", function()
        state:EquipItem(object, 1, false)
    end)
    sg.timer.after(SETTLE_MS * 2, function()
        local now = equipped_weapon()
        step("weapon equipped", now and now.id or "none")
        step("stats with the blade", stats())
        attempt("the blade's card", function()
            local lines = {}
            object.PhysicalDamage.Scalars:ForEach(function(key, value)
                lines[#lines + 1] = key:get().TagName:ToString() .. " " .. string.format("%.2f", value:get())
            end)
            return string.format("%s + %s", tostring(object.PhysicalDamage.BaseValue), table.concat(lines, ", "))
        end)
        step("weapon actors", weapon_actors())
        attempt("abilities", function()
            return ability_lines(object)
        end)
        swing("primary", object.PrimaryAbility, function()
            swing("primary again", object.PrimaryAbility, function()
                local function damage_type(index)
                    local id = DAMAGE_WEAPONS[index]
                    if not id then
                        return finish()
                    end
                    local typed = sg.content.items.get("weapon", mod.name .. "_" .. id) --[[@as any]]
                    attempt(id .. ": equip", function()
                        state:EquipItem(typed.object, 1, false)
                    end)
                    sg.timer.after(SETTLE_MS * 2, function()
                        attempt(id .. ": base damage on the player", function()
                            local shared =
                                abilities():GetAttributeSet(find("/Script/NinjaGarden.NG_SharedAttributeSet"))
                            local parts = {}
                            for _, kind in ipairs(DAMAGE_TYPES) do
                                local value = shared["Base" .. kind .. "Damage"].CurrentValue
                                if value ~= 0 then
                                    parts[#parts + 1] = string.format("%s %.1f", kind, value)
                                end
                            end
                            return table.concat(parts, ", ")
                        end)
                        step(id .. ": stats", stats())
                        local function try(tries)
                            swing(id .. " swing " .. tries, typed.object.PrimaryAbility, function()
                                local last = report.steps[#report.steps - 1].value
                                if tostring(last):find("^0.0 ") and tries < 3 then
                                    return try(tries + 1)
                                end
                                damage_type(index + 1)
                            end)
                        end
                        try(1)
                    end)
                end
                damage_type(1)
            end)
        end)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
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
