---@diagnostic disable: need-check-nil, param-type-mismatch, missing-fields, redundant-parameter

local fixtures = require("game_fixtures")
local util = require("sgmod.core.util")

local FILE = "/sgmod_defaults.sav"
local EDGE = "Item.Tree.MyMod_Edge"

local function name(value)
    return {
        ToString = function()
            return value
        end,
    }
end

local function asset_id(asset)
    return { PrimaryAssetType = { Name = name("Item") }, PrimaryAssetName = name(asset) }
end

local function item_object(stub, tag)
    return stub.object(tag, "NG_TreeItemAsset", { ItemTag = { TagName = FName(tag) } })
end

-- A local player on a map who holds `equipped` and records what EquipItem gives them.
local function player(stub, map, equipped)
    for _, previous in ipairs(stub.instances.PlayerController or {}) do
        previous:Destroy()
    end
    local world = stub.object(map, "World")
    local state = stub.object("BP_PlayerState_C_0", "BP_PlayerState_C", { given = {} })
    function state:GetEquippedItems()
        local wrapped = {}
        for index, object in ipairs(equipped) do
            wrapped[index] = stub.param(object)
        end
        return wrapped
    end
    function state:EquipItem(object, level, silent)
        assert(level == 1 and silent == false)
        self.given[#self.given + 1] = object.ItemTag.TagName:ToString()
    end
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    function controller:GetWorld()
        return world
    end
    stub.instances.PlayerController = { controller }
    return controller, state
end

-- A system library for which only the listed objects have no asset id.
local function system_library(stub, runtime_objects)
    local library = stub.object("Default__KismetSystemLibrary", "KismetSystemLibrary")
    function library:GetPrimaryAssetIdFromObject(object)
        for _, runtime in ipairs(runtime_objects) do
            if runtime == object then
                return asset_id("None")
            end
        end
        return asset_id("Tree_Game")
    end
    stub.objects["/Script/Engine.Default__KismetSystemLibrary"] = library
end

local function hooks_load(stub)
    for _, path in pairs(require("sgmod.game.paths").functions) do
        stub.loaded_functions[path] = true
    end
end

return {
    {
        "choosing a mod's weapon is remembered, and choosing one of the game's forgets it",
        function(stub)
            os.remove(SGMOD_SAVES .. FILE)
            hooks_load(stub)
            require("sgmod")
            local paths = require("sgmod.game.paths")
            local edge = item_object(stub, EDGE)
            local equipped = { item_object(stub, "Item.Seed.Wildfire"), item_object(stub, "Item.Tree.Dadao"), edge }
            system_library(stub, { edge })
            local controller = player(stub, "L_Hub", equipped)
            require("sgmod.defaults").keep()
            local function saved()
                local file = util.load_table(SGMOD_SAVES .. FILE)
                return file and file.defaults.weapon
            end

            stub.call_hook(
                paths.functions.set_default_weapon,
                nil,
                stub.param(controller),
                stub.param(asset_id("None"))
            )
            assert(saved() == EDGE, tostring(saved()))
            assert(ModRef:GetSharedVariable("sgmod.default.weapon") == EDGE)

            local other = stub.object("BP_PlayerController_C_1", "BP_PlayerController_C")
            stub.call_hook(
                paths.functions.set_default_weapon,
                nil,
                stub.param(other),
                stub.param(asset_id("Tree_Dadao"))
            )
            assert(saved() == EDGE)

            stub.call_hook(
                paths.functions.set_default_weapon,
                nil,
                stub.param(controller),
                stub.param(asset_id("Tree_Dadao"))
            )
            assert(saved() == nil and ModRef:GetSharedVariable("sgmod.default.weapon") == "")
        end,
    },

    {
        "a remembered weapon is equipped when it is added in the hub, and left alone in a run",
        function(stub)
            util.save_table(SGMOD_SAVES .. FILE, { defaults = { weapon = EDGE } })
            require("sgmod")
            local _, entries = fixtures.asset_manager(stub)
            local edge = item_object(stub, EDGE)
            entries[EDGE] = edge
            local defaults = require("sgmod.defaults")
            local item = { kind = "weapon", tag = EDGE, object = edge }

            local _, in_run = player(stub, "L_MasterLevel", {})
            defaults.registered(item)
            assert(#in_run.given == 0)

            local _, in_hub = player(stub, "L_Hub", {})
            defaults.registered({ kind = "weapon", tag = "Item.Tree.MyMod_Other", object = edge })
            defaults.registered({ kind = "seed", tag = EDGE, object = edge })
            assert(#in_hub.given == 0)
            defaults.registered(item)
            assert(#in_hub.given == 1 and in_hub.given[1] == EDGE)

            local _, holding = player(stub, "L_Hub", { edge })
            defaults.registered(item)
            assert(#holding.given == 0)
            os.remove(SGMOD_SAVES .. FILE)
        end,
    },
}
