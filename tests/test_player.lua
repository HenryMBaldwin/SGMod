---@diagnostic disable: missing-fields

local function controller(stub, options)
    local world = stub.object(options.map or "L_Hub", "World")
    local state = options.state ~= false and stub.object("BP_PlayerState_C_0", "BP_PlayerState_C") or nil
    if state then
        function state:GetEquippedItems(require_tags, ignore_tags)
            assert(type(require_tags) == "table" and type(ignore_tags) == "table")
            local wrapped = {}
            for i, item in ipairs(options.equipped or {}) do
                wrapped[i] = stub.param(item)
            end
            return wrapped
        end
    end
    local object = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function object:IsLocalPlayerController()
        return options.is_local ~= false
    end
    function object:GetWorld()
        return world
    end
    function object:HasAuthority()
        return options.host ~= false
    end
    return object
end

return {
    {
        "everything is nil or empty before the player exists",
        function()
            local player = require("sgmod").player
            assert(player.controller() == nil and player.state() == nil)
            assert(player.is_host() == nil and player.map() == nil)
            assert(#player.equipped_objects() == 0)
        end,
    },

    {
        "finds the local controller and skips remote ones",
        function(stub)
            local player = require("sgmod").player
            local remote = controller(stub, { is_local = false })
            local local_controller = controller(stub, { map = "L_MasterLevel", host = false })
            stub.instances.PlayerController = { remote, local_controller }
            assert(player.controller() == local_controller)
            assert(player.state() == local_controller.PlayerState)
            assert(player.map() == "L_MasterLevel")
            assert(player.is_host() == false)
        end,
    },

    {
        "caches the controller until it is destroyed, then finds the new one",
        function(stub)
            local player = require("sgmod").player
            local hub_controller = controller(stub, {})
            stub.instances.PlayerController = { hub_controller }
            assert(player.controller() == hub_controller)
            stub.instances.PlayerController = nil
            assert(player.controller() == hub_controller)

            hub_controller:Destroy()
            assert(player.controller() == nil)
            local run_controller = controller(stub, { map = "L_MasterLevel" })
            stub.instances.PlayerController = { run_controller }
            assert(player.controller() == run_controller and player.map() == "L_MasterLevel")
        end,
    },

    {
        "a controller without a player state yet gives a nil state and no items",
        function(stub)
            local player = require("sgmod").player
            stub.instances.PlayerController = { controller(stub, { state = false }) }
            assert(player.controller() ~= nil and player.state() == nil)
            assert(#player.equipped_objects() == 0)
        end,
    },

    {
        "equipped_objects unwraps the items GetEquippedItems returns",
        function(stub)
            local player = require("sgmod").player
            local seed = stub.object("Seed_KillHeal", "NG_ItemAsset")
            local blessing = stub.object("Blessing_RelicUp", "NG_ItemAsset")
            stub.instances.PlayerController = { controller(stub, { equipped = { seed, blessing } }) }
            local items = player.equipped_objects()
            assert(#items == 2 and items[1] == seed and items[2] == blessing)
        end,
    },
    {
        "has says whether a player has an item equipped, by item or by kind and id",
        function(stub)
            local player = require("sgmod.player")
            local function asset(tag)
                return stub.object(tag, "NG_ItemAsset", { ItemTag = { TagName = FName(tag) } })
            end
            local local_controller = controller(stub, { equipped = { asset("Item.Seed.Wildfire") } })
            stub.instances.PlayerController = { local_controller }
            local other = stub.object("BP_PlayerState_C_1", "BP_PlayerState_C")
            function other:GetEquippedItems()
                return { stub.param(asset("Item.Blessing.Burning")) }
            end
            assert(player.has({ tag = "Item.Seed.Wildfire" }) and not player.has({ tag = "Item.Blessing.Burning" }))
            assert(
                player.has({ tag = "Item.Blessing.Burning" }, other)
                    and not player.has({ tag = "Item.Seed.Wildfire" }, other)
            )
            assert(not player.has("seed:NoSuchSeed") and not player.has({ tag = "Item.Seed.Wildfire" }, {}))
        end,
    },
}
