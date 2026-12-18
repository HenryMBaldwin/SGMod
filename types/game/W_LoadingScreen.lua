---@meta

---@class UW_LoadingScreen_C : UNG_LoadingScreenWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_DefaultLoadingScreenTip UW_LoadingScreenTip_C
---@field Overlay_65 UOverlay
---@field Image_1 UImage
---@field GradientRight UImage
---@field GradientLeft UImage
---@field BlackGradient UImage
local UW_LoadingScreen_C = {}

function UW_LoadingScreen_C:BP_GetDesiredFocusTarget() end
function UW_LoadingScreen_C:K2_OnActivated() end
---@param EntryPoint int32
function UW_LoadingScreen_C:ExecuteUbergraph_W_LoadingScreen(EntryPoint) end


