---@meta

---@class UW_Tooltip_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TextBlock UTextBlock
local UW_Tooltip_C = {}

---@param InText FText
function UW_Tooltip_C:SetText(InText) end
---@param EntryPoint int32
function UW_Tooltip_C:ExecuteUbergraph_W_Tooltip(EntryPoint) end


