---@meta

---@class UW_Tutorial_LevelUp_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field RichTextBlock_84 URichTextBlock
---@field NG_CommonActionWidget_79 UNG_CommonActionWidget
---@field Image_58 UImage
---@field CloseBox UHorizontalBox
---@field Background UImage
---@field Show UWidgetAnimation
---@field Text FText
local UW_Tutorial_LevelUp_C = {}

function UW_Tutorial_LevelUp_C:Construct() end
function UW_Tutorial_LevelUp_C:OnShow() end
function UW_Tutorial_LevelUp_C:Hide() end
---@param IsDesignTime boolean
function UW_Tutorial_LevelUp_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_Tutorial_LevelUp_C:ExecuteUbergraph_W_Tutorial_LevelUp(EntryPoint) end


