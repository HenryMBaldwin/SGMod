---@meta

---@class UW_ScrollingItemList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WeaponMasteries UW_SeedsListView_C
---@field TooltipAttachment UCommonVisualAttachment
---@field Seeds UW_SeedsListView_C
---@field Mushrooms UW_SeedsListView_C
---@field ItemsScrollBox UScrollBox
---@field Blessings UW_SeedsListView_C
---@field SelectedItem UU_InventoryObject_C
---@field ToolTip UW_InfoScreen_Tooltip_C
---@field EntryWidth float
---@field EntryHeight float
local UW_ScrollingItemList_C = {}

---@param HasItems boolean
function UW_ScrollingItemList_C:HasItems(HasItems) end
---@param Navigation EUINavigation
function UW_ScrollingItemList_C:NavigateBetweenLists(Navigation) end
---@param IsDesignTime boolean
function UW_ScrollingItemList_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_ScrollingItemList_C:ExecuteUbergraph_W_ScrollingItemList(EntryPoint) end


