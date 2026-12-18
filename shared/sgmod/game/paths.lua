--- Every Serpent's Gaze class, function, object and map name the SDK uses; the one file to fix after a game patch.

local GamePaths = {}

local STATUE_GROUP = "/Game/Levels/GustenTest/Prayer/BP_Prayer_Statue_Group.BP_Prayer_Statue_Group_C"
local SEED_CHEST = "/Game/Blueprints/Chests/BP_SeedChoice_Base.BP_SeedChoice_Base_C"
local PLAYER_STATE = "/Script/NinjaGarden.NG_PlayerState"
local ITEM_LIBRARY = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary"

GamePaths.classes = {
    statue_group = STATUE_GROUP,
    seed_chest = SEED_CHEST,
    player_state = PLAYER_STATE,
    hud_root = "/Game/UI/W_PrimaryUILayout.W_PrimaryUILayout_C",
    base_item_asset = "/Script/NinjaGarden.NG_BaseItemAsset",
    item_asset = "/Script/NinjaGarden.NG_ItemAsset",
    weapon_asset = "/Script/NinjaGarden.NG_TreeItemAsset",
    class_asset = "/Script/NinjaGarden.NG_ClassAsset",
}

GamePaths.functions = {
    setup_statue = STATUE_GROUP .. ":SetupStatue",
    generate_loot_list = SEED_CHEST .. ":GenerateLootList",
    equip_item = PLAYER_STATE .. ":EquipItem",
    get_equipped_items = PLAYER_STATE .. ":GetEquippedItems",
    get_random_item = ITEM_LIBRARY .. ":GetRandomItem",
    get_items = ITEM_LIBRARY .. ":GetItems",
}

GamePaths.objects = {
    item_library = "/Script/NinjaGarden.Default__NG_ItemBlueprintFunctionLibrary",
}

--- Map names as the world reports them, not asset paths.
GamePaths.maps = {
    startup = "L_Startup",
    hub = "L_Hub",
    tutorial = "L_Tutorial",
    transition = "L_Transition",
    run = "L_MasterLevel",
}

--- The short name FindAllOf and FindFirstOf take: the part after the last dot.
---@param path string
---@return string
function GamePaths.short_name(path)
    return path:match("%.([^.:]+)$") or path
end

return GamePaths
