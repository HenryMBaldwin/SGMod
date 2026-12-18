---@meta

---@class UW_StatScalingList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox_36 USizeBox
---@field CommonTileView_32 UCommonTileView
---@field Size double
local UW_StatScalingList_C = {}

function UW_StatScalingList_C:HasItems() end
---@param IsDesignTime boolean
function UW_StatScalingList_C:PreConstruct(IsDesignTime) end
---@param Item UNG_ItemAsset
function UW_StatScalingList_C:Init(Item) end
function UW_StatScalingList_C:OnHovered() end
function UW_StatScalingList_C:OnUnhovered() end
function UW_StatScalingList_C:Destruct() end
---@param EntryPoint int32
function UW_StatScalingList_C:ExecuteUbergraph_W_StatScalingList(EntryPoint) end


