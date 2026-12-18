---@meta

---@class UW_InventoryListView_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Title UCommonTextBlock
---@field TileView UCommonTileView
---@field Image_111 UImage
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field PlayerState ANG_PlayerState
---@field ClassAndWeaponTags FGameplayTagContainer
---@field MetaItemTags FGameplayTagContainer
local UW_InventoryListView_C = {}

---@param PlayerState ANG_PlayerState
function UW_InventoryListView_C:OnPlayerStateReady_F9B47C4042170C27EC7602BA4B3843A9(PlayerState) end
function UW_InventoryListView_C:Construct() end
function UW_InventoryListView_C:Destruct() end
---@param EntryPoint int32
function UW_InventoryListView_C:ExecuteUbergraph_W_InventoryListView(EntryPoint) end


