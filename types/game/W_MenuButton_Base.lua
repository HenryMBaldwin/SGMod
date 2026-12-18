---@meta

---@class UW_MenuButton_Base_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox USizeBox
---@field IconText UCommonRichTextBlock
---@field ButtonRichText UCommonRichTextBlock
---@field TextHorizontalAlignment EHorizontalAlignment
---@field SelectOnHover boolean
---@field FocusOnHover boolean
---@field NewVar boolean
---@field Icon FText
local UW_MenuButton_Base_C = {}

function UW_MenuButton_Base_C:BP_OnFocusLost() end
function UW_MenuButton_Base_C:BP_OnFocusReceived() end
---@param InText FText
function UW_MenuButton_Base_C:UpdateButtonText(InText) end
---@param IsDesignTime boolean
function UW_MenuButton_Base_C:PreConstruct(IsDesignTime) end
function UW_MenuButton_Base_C:BP_OnHovered() end
---@param EntryPoint int32
function UW_MenuButton_Base_C:ExecuteUbergraph_W_MenuButton_Base(EntryPoint) end


