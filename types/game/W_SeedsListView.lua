---@meta

---@class UW_SeedsListView_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Title UCommonTextBlock
---@field TileView UCommonTileView
---@field Image_111 UImage
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field PlayerState ANG_PlayerState
---@field ItemType FGameplayTag
---@field Name FText
---@field ToolTip UW_InfoScreen_Tooltip_C
---@field OnCustomSelectionChanged FW_SeedsListView_COnCustomSelectionChanged
---@field IndexToSelectOnFocus int32
---@field ListColumns int32
local UW_SeedsListView_C = {}

---@param IncomingDirection EUINavigation
---@param Column int32
---@param Target UWidget
function UW_SeedsListView_C:GetNavigationFocus(IncomingDirection, Column, Target) end
---@param MyGeometry FGeometry
---@param InFocusEvent FFocusEvent
function UW_SeedsListView_C:OnFocusReceived(MyGeometry, InFocusEvent) end
---@param Item UNG_ItemAsset
---@param Level int32
function UW_SeedsListView_C:TryAddItem(Item, Level) end
---@param PlayerState ANG_PlayerState
function UW_SeedsListView_C:OnPlayerStateReady_A87D237F44750495956C3592FF34099D(PlayerState) end
function UW_SeedsListView_C:Construct() end
function UW_SeedsListView_C:Destruct() end
---@param OwningActor ANG_PlayerState
---@param ItemAsset UNG_ItemAsset
---@param NewLevel int32
function UW_SeedsListView_C:MulticastOnItemEquipped_Event(OwningActor, ItemAsset, NewLevel) end
---@param IsDesignTime boolean
function UW_SeedsListView_C:PreConstruct(IsDesignTime) end
---@param IncominDirection EUINavigation
---@param Column int32
function UW_SeedsListView_C:NavigateToFrom(IncominDirection, Column) end
---@param Width float
---@param Height float
function UW_SeedsListView_C:SetEntrySize(Width, Height) end
---@param EntryPoint int32
function UW_SeedsListView_C:ExecuteUbergraph_W_SeedsListView(EntryPoint) end
---@param Item UU_InventoryObject_C
---@param Widget UW_InfoScreen_Item_C
---@param IsSelected boolean
function UW_SeedsListView_C:OnCustomSelectionChanged__DelegateSignature(Item, Widget, IsSelected) end


