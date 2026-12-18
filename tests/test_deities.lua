---@diagnostic disable: need-check-nil, param-type-mismatch

local LIBRARY = "/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary"

local function blessing(stub, asset_name, deity_tag)
    local object = stub.object(asset_name, "NG_ItemAsset", {
        ItemTag = { TagName = FName("Item.Blessing." .. asset_name) },
        PrayerTag = { TagName = FName(deity_tag) },
    })
    function object:GetFullName()
        return "NG_ItemAsset /Game/Blessings/" .. asset_name .. "." .. asset_name
    end
    return object
end

local function build_catalog(stub, objects)
    local library = stub.object("Default__NG_ItemBlueprintFunctionLibrary", "NG_ItemBlueprintFunctionLibrary")
    function library:GetItems()
        local wrapped = {}
        for i, object in ipairs(objects) do
            wrapped[i] = stub.param(object)
        end
        return wrapped
    end
    stub.objects[LIBRARY] = library
    local state = stub.object("BP_PlayerState_C_0", "BP_PlayerState_C")
    local controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C", { PlayerState = state })
    function controller:IsLocalPlayerController()
        return true
    end
    stub.instances.PlayerController = { controller }
end

return {
    {
        "seven deities with the game's names, prayer tags and icons",
        function()
            local deities = require("sgmod").content.deities
            local all = deities.all()
            assert(#all == 7)
            local ids = {}
            for _, deity in ipairs(all) do
                ids[#ids + 1] = deity.id
                assert(deity.tag:match("^Gameplay%.Prayer%.%u") and deity.symbol:match("^/Game/Textures/UI/Deities/"))
            end
            assert(table.concat(ids, ",") == "matriarch,tree,dream,heretic,reflection,keeper,sael")

            local magnolia = deities.by_id("tree")
            assert(magnolia.name == "Magnolia" and magnolia.tag == "Gameplay.Prayer.Tree")
            assert(deities.by_id("reflection").blessing_icon:match("UI_Blessings_Icon_Mirror_02$"))
            assert(deities.by_id("keeper").blessing_icon == nil and deities.by_id("sael").blessing_icon == nil)
            assert(deities.by_id("sael").symbol == "/Game/Textures/UI/Deities/saelicon.saelicon")
            assert(deities.by_tag("Gameplay.Prayer.Dream").name == "Dream Thing")
            assert(deities.by_id("nobody") == nil and deities.by_tag("Gameplay.Prayer.Nobody") == nil)
        end,
    },

    {
        "all returns a copy",
        function()
            local deities = require("sgmod").content.deities
            local all = deities.all()
            all[1] = nil
            assert(#deities.all() == 7 and deities.all()[1].id == "matriarch")
        end,
    },

    {
        "blessings come from the catalog, empty before it is built and for deities without any",
        function(stub)
            local deities = require("sgmod").content.deities
            assert(#deities.blessings("matriarch") == 0)
            build_catalog(stub, {
                blessing(stub, "RelicUp", "Gameplay.Prayer.Matriarch"),
                blessing(stub, "Heal", "Gameplay.Prayer.Matriarch"),
                blessing(stub, "DoomProc", "Gameplay.Prayer.Keeper"),
            })
            assert(#deities.blessings("matriarch") == 2)
            assert(#deities.blessings("keeper") == 1 and deities.blessings("keeper")[1].deity == "keeper")
            assert(#deities.blessings("sael") == 0 and #deities.blessings("nobody") == 0)
        end,
    },

    {
        "lookups check their arguments",
        function()
            local deities = require("sgmod").content.deities
            for _, call in ipairs({
                function()
                    deities.by_id(1)
                end,
                function()
                    deities.by_tag(nil)
                end,
                function()
                    deities.blessings({})
                end,
            }) do
                local ok, err = pcall(call)
                assert(not ok and tostring(err):match("must be a"), tostring(err))
            end
        end,
    },
}
