-- SGProbeCloneRun: registers an edited seed clone with the game and logs it through a run. F9 logs now, F6 toggles god mode.
-- Spawns a seed chest in front of the player in each run's first room.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        report_key = "F9",
        god_mode_key = "F6",
    },
})

-- Distance in front of the player, in Unreal units, where the seed chest spawns.
local CHEST_DISTANCE = 300
local NEW_SEED_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_NewSeed.BP_SeedChoice_NewSeed_C"

local clone

local function register_clone()
    if clone then
        return
    end
    local made, err = sg.register.clone(sg.content.items.get("seed", "TemporaryHeals"), {
        id = "TestSeed",
        name = "SGMod Test Seed",
        rarity = "legendary",
        price = 999,
        effect_from = sg.content.items.get("weed", "Swiftness"),
    })
    if not made then
        mod.log:error("%s", err)
        return
    end
    local ok, register_error = sg.register.item(made)
    if not ok then
        mod.log:error("%s", register_error)
        return
    end
    clone = made
    mod.log:info("registered %s as %s", clone.name, clone.tag)
end

local function attribute(set_name, name)
    return util.safe(function()
        return sg.player.state()[set_name][name].CurrentValue
    end)
end

local function report(reason)
    local names, holds_clone = {}, false
    for _, object in ipairs(sg.player.equipped_objects()) do
        local entry = sg.content.items.from_object(object)
        names[#names + 1] = entry and entry.name or util.name(object) or "?"
        holds_clone = holds_clone or (clone ~= nil and util.address(object) == util.address(clone.object))
    end
    mod.log:info(
        "%s: map %s; holds the clone %s; Swiftness %s, HealingExtraCharges %s",
        reason,
        tostring(sg.player.map()),
        tostring(holds_clone),
        tostring(attribute("PlayerAttributeSet", "Swiftness")),
        tostring(attribute("PlayerAttributeSet", "HealingExtraCharges"))
    )
    mod.log:info("%s: equipped items: %s", reason, table.concat(names, ", "))
end

local function spawn_chest()
    local controller = sg.player.controller()
    local ok, err = pcall(function()
        local pawn = controller.Pawn
        local location = pawn:K2_GetActorLocation()
        local forward = pawn:GetActorForwardVector()
        local yaw = pawn:K2_GetActorRotation().Yaw
        local chest = controller:GetWorld():SpawnActor(sg.assets.load(NEW_SEED_CHEST), {
            X = location.X + forward.X * CHEST_DISTANCE,
            Y = location.Y + forward.Y * CHEST_DISTANCE,
            Z = location.Z,
        }, { Pitch = 0, Yaw = yaw + 180, Roll = 0 })
        if not util.valid(chest) then
            error("SpawnActor returned no actor")
        end
    end)
    if not ok then
        mod.log:error("could not spawn a seed chest: %s", tostring(err))
    end
end

sg.events.on("catalog_ready", register_clone)

sg.events.on("loot_list_generated", function(fields)
    local names = {}
    for _, object in ipairs(fields.objects) do
        local entry = sg.content.items.from_object(object)
        names[#names + 1] = entry and entry.name or "?"
    end
    mod.log:info("seed chest offer: %s", table.concat(names, ", "))
end)

sg.events.on("item_equipped", function(fields)
    if clone and fields.object and util.address(fields.object) == util.address(clone.object) then
        sg.timer.after_frames(2, function()
            report("picked the clone")
        end)
    end
end)

local chest_pending = false

sg.events.on("map_loaded", function(fields)
    chest_pending = fields.map ~= sg.game.paths.maps.hub
    report("map loaded")
end)

sg.events.on("level_shown", function()
    if chest_pending then
        chest_pending = false
        spawn_chest()
    end
end)

local god_mode
sg.input.bind(mod.config.god_mode_key, function()
    if god_mode then
        god_mode:remove()
        god_mode = nil
        mod.log:info("god mode off")
        return
    end
    god_mode = sg.timer.every_frames(1, function()
        pcall(function()
            local health = sg.player.state().SharedAttributeSet.Health
            local maximum = sg.player.state().SharedAttributeSet.MaxHealth.CurrentValue
            health.BaseValue = maximum
            health.CurrentValue = maximum
        end)
    end)
    mod.log:info("god mode on")
end)

sg.input.bind(mod.config.report_key, function()
    report("F9")
end)
