-- SGProbeCloneRun: offers an edited seed clone in seed chests and logs whether it survives map changes. F9 logs now.
-- Spawns a seed chest in front of the player in each run's first room. F5 equips the Strength attribute item at a high level, F6 toggles god mode.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({
    config = {
        report_key = "F9",
        kill_key = "F5",
        strong_key = "F6",
    },
})

local CLONE_NAME = "SGMod Test Seed"
local SOURCE_ID = "TemporaryHeals"
local DONOR_KIND, DONOR_ID = "weed", "Swiftness"

local clone
local clone_address
local clone_count = 0
local offered_this_batch = false

-- Distance in front of the player, in Unreal units, where the seed chest spawns.
local CHEST_DISTANCE = 300
local NEW_SEED_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_NewSeed.BP_SeedChoice_NewSeed_C"

local function spawn_chest()
    local controller = sg.player.controller()
    local ok, err = pcall(function()
        local pawn = controller.Pawn
        local location = pawn:K2_GetActorLocation()
        local forward = pawn:GetActorForwardVector()
        local yaw = pawn:K2_GetActorRotation().Yaw
        local class = sg.assets.load(NEW_SEED_CHEST)
        if not class then
            error("could not load " .. NEW_SEED_CHEST)
        end
        local target = {
            X = location.X + forward.X * CHEST_DISTANCE,
            Y = location.Y + forward.Y * CHEST_DISTANCE,
            Z = location.Z,
        }
        local chest = controller:GetWorld():SpawnActor(class, target, { Pitch = 0, Yaw = yaw + 180, Roll = 0 })
        if not util.valid(chest) then
            error("SpawnActor returned no actor")
        end
        local placed = chest:K2_GetActorLocation()
        mod.log:info(
            "spawned %s at %.0f %.0f %.0f; player at %.0f %.0f %.0f; hidden %s",
            tostring(util.name(chest)),
            placed.X,
            placed.Y,
            placed.Z,
            location.X,
            location.Y,
            location.Z,
            tostring(util.safe(function()
                return chest.bHidden
            end))
        )
    end)
    if not ok then
        mod.log:error("could not spawn a seed chest: %s", tostring(err))
    end
end

local function make_clone()
    local source = sg.content.items.get("seed", SOURCE_ID)
    local donor = sg.content.items.get(DONOR_KIND, DONOR_ID)
    if not source or not donor then
        mod.log:error("source or donor item not in the catalog")
        return nil
    end
    clone_count = clone_count + 1
    local ok, made = pcall(function()
        return StaticConstructObject(
            source.object:GetClass(),
            StaticFindObject("/Engine/Transient"),
            FName("SGModCloneRun" .. clone_count),
            0,
            0,
            false,
            false,
            source.object
        )
    end)
    if not ok or not util.valid(made) then
        mod.log:error("clone failed: %s", tostring(made))
        return nil
    end
    made.GameplayEffect = donor.object.GameplayEffect
    made.ItemName = FText(CLONE_NAME)
    made.ItemRarity = 2
    made.Price = 999
    mod.log:info("made clone %d at %s", clone_count, tostring(util.address(made)))
    return made
end

local function current_clone()
    if not (clone and util.valid(clone)) then
        if clone then
            mod.log:warn("the previous clone is no longer valid")
        end
        clone = make_clone()
        clone_address = clone and util.address(clone)
    end
    return clone
end

local function attribute(state, set_name, name)
    return util.safe(function()
        return state[set_name][name].CurrentValue
    end)
end

local function item_name(item)
    return util.safe(function()
        return item.ItemName:ToString()
    end)
end

local function report(reason)
    local state = sg.player.state()
    local entries = util.safe(function()
        return util.list(state.FastArray_EquippedItems.Items)
    end) or {}
    local names = {}
    local holds_clone, holds_named = false, false
    for _, entry in ipairs(entries) do
        local asset = util.safe(function()
            return entry.ItemAsset
        end)
        local name = asset and item_name(asset) or "?"
        names[#names + 1] = name
        holds_clone = holds_clone or (asset ~= nil and util.address(asset) == clone_address)
        holds_named = holds_named or name == CLONE_NAME
    end
    mod.log:info(
        "%s: map %s; clone %s, valid %s; equipped holds clone %s, holds an item named %q %s; Swiftness %s, HealingExtraCharges %s",
        reason,
        tostring(sg.player.map()),
        tostring(clone_address),
        tostring(clone ~= nil and util.valid(clone)),
        tostring(holds_clone),
        CLONE_NAME,
        tostring(holds_named),
        tostring(attribute(state, "PlayerAttributeSet", "Swiftness")),
        tostring(attribute(state, "PlayerAttributeSet", "HealingExtraCharges"))
    )
    mod.log:info("%s: equipped items: %s", reason, table.concat(names, ", "))
end

sg.hooks.native(sg.game.paths.functions.get_random_item, {
    after = function(_, return_param)
        if offered_this_batch then
            return
        end
        local rolled = util.unwrap(return_param)
        local entry = sg.content.items.from_object(rolled)
        if not entry or entry.kind ~= "seed" then
            return
        end
        local item = current_clone()
        if item then
            return_param:set(item)
            offered_this_batch = true
            mod.log:info("offered the clone in place of %s", entry.name or entry.id)
        end
    end,
})

sg.events.on("loot_list_generated", function(fields)
    offered_this_batch = false
    local names = {}
    for _, object in ipairs(fields.objects) do
        names[#names + 1] = item_name(object) or "?"
    end
    mod.log:info("seed chest offer: %s", table.concat(names, ", "))
end)

sg.events.on("item_equipped", function(fields)
    if fields.object and util.address(fields.object) == clone_address then
        sg.timer.after_frames(2, function()
            report("picked the clone")
        end)
    end
end)

sg.events.on("map_loaded", function()
    offered_this_batch = false
    report("map loaded")
end)

local function pawn_location()
    return util.safe(function()
        local location = sg.player.controller().Pawn:K2_GetActorLocation()
        return string.format("%.0f %.0f %.0f", location.X, location.Y, location.Z)
    end) or "?"
end

local function is_local_pawn(actor)
    local pawn = util.safe(function()
        return sg.player.controller().Pawn
    end)
    return pawn ~= nil and util.address(actor) == util.address(pawn)
end

local LEVEL_FUNCTIONS = {
    native = {
        "/Script/NinjaGarden.NG_Run_GameState:OnLevelShown",
        "/Script/NinjaGarden.NG_Run_GameState:OnLevelHidden",
        "/Script/NinjaGarden.NG_Run_GameMode:CheckIfReadyToStart",
        "/Script/NinjaGarden.NG_Run_GameMode:LevelCompleted",
        "/Script/NinjaGarden.NG_Run_GameMode:HandleLevelHidden",
    },
    blueprint = {
        "/Game/Blueprints/Gameflow/BP_Run_GameMode.BP_Run_GameMode_C:OnLevelStarted_Event",
        "/Game/Blueprints/Gameflow/BP_Run_GameMode.BP_Run_GameMode_C:OnLevelPreLoad_Event",
    },
}
local MOVE_FUNCTIONS = {
    "/Script/Engine.Actor:K2_TeleportTo",
    "/Script/Engine.Actor:K2_SetActorLocation",
}

for kind, paths in pairs(LEVEL_FUNCTIONS) do
    for _, path in ipairs(paths) do
        local short = path:match(":(.+)$")
        local hook = sg.hooks[kind](path, {
            after = function()
                mod.log:info("level trace: %s; player at %s", short, pawn_location())
            end,
        })
        if hook.reason then
            mod.log:warn("level trace: could not hook %s: %s", short, hook.reason)
        end
    end
end

for _, path in ipairs(MOVE_FUNCTIONS) do
    local short = path:match(":(.+)$")
    sg.hooks.native(path, {
        after = function(context)
            if is_local_pawn(context:get()) then
                mod.log:info("level trace: %s on the player; player at %s", short, pawn_location())
            end
        end,
    })
end

local chest_pending = false

sg.events.on("map_loaded", function(fields)
    chest_pending = fields.map ~= sg.game.paths.maps.hub
end)

sg.events.on("level_shown", function()
    if chest_pending then
        chest_pending = false
        spawn_chest()
    end
end)

-- Level the strength key equips the Strength attribute item at.
local CHEAT_STRENGTH_LEVEL = 100

local function set_attribute(set_name, name, value)
    local ok, err = pcall(function()
        local data = sg.player.state()[set_name][name]
        data.BaseValue = value
        data.CurrentValue = value
    end)
    return ok, err
end

sg.input.bind(mod.config.kill_key, function()
    local state = sg.player.state()
    local before = attribute(state, "PlayerAttributeSet", "Strength")
    local strength = sg.content.items.get("weed", "Strength")
    local ok, err = pcall(function()
        state:EquipItem(assert(strength, "no Strength item in the catalog").object, CHEAT_STRENGTH_LEVEL, true)
    end)
    sg.timer.after_frames(2, function()
        mod.log:info(
            "equipped Strength at level %d: %s; Strength %s to %s",
            CHEAT_STRENGTH_LEVEL,
            ok and "ok" or tostring(err),
            tostring(before),
            tostring(attribute(state, "PlayerAttributeSet", "Strength"))
        )
    end)
end)

local god_mode
sg.input.bind(mod.config.strong_key, function()
    if god_mode then
        god_mode:remove()
        god_mode = nil
        mod.log:info("god mode off")
        return
    end
    god_mode = sg.timer.every_frames(1, function()
        local maximum = attribute(sg.player.state(), "SharedAttributeSet", "MaxHealth")
        if maximum then
            set_attribute("SharedAttributeSet", "Health", maximum)
        end
    end)
    mod.log:info(
        "god mode on; Health %s of %s",
        tostring(attribute(sg.player.state(), "SharedAttributeSet", "Health")),
        tostring(attribute(sg.player.state(), "SharedAttributeSet", "MaxHealth"))
    )
end)

sg.input.bind(mod.config.report_key, function()
    report("F9")
end)
