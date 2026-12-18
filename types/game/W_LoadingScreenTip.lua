---@meta

---@class UW_LoadingScreenTip_C : UNG_LoadingScreenTip
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Divider UImage
local UW_LoadingScreenTip_C = {}

function UW_LoadingScreenTip_C:BP_GetDesiredFocusTarget() end
---@param Tip FNG_LoadingScreenTipItem
function UW_LoadingScreenTip_C:SetLoadingTip(Tip) end
function UW_LoadingScreenTip_C:Hide() end
---@param EntryPoint int32
function UW_LoadingScreenTip_C:ExecuteUbergraph_W_LoadingScreenTip(EntryPoint) end


