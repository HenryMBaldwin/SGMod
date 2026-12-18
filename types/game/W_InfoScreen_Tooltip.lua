---@meta

---@class UW_InfoScreen_Tooltip_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Name URichTextBlock
---@field Image_61 UImage
---@field Icon UCommonLazyImage
---@field Description UCommonRichTextBlock
---@field Background UImage
---@field Item UNG_BaseItemAsset
local UW_InfoScreen_Tooltip_C = {}

---@param Item UPrimaryDataAsset
---@param Show boolean
function UW_InfoScreen_Tooltip_C:UpdateItem(Item, Show) end
---@param EntryPoint int32
function UW_InfoScreen_Tooltip_C:ExecuteUbergraph_W_InfoScreen_Tooltip(EntryPoint) end


