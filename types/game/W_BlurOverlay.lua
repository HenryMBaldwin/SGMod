---@meta

---@class UW_BlurOverlay_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Image_50 UImage
---@field BackgroundBlur UBackgroundBlur
---@field ['Color And Opacity'] FLinearColor
---@field BlurStrength double
local UW_BlurOverlay_C = {}

function UW_BlurOverlay_C:BP_GetDesiredFocusTarget() end
---@param IsDesignTime boolean
function UW_BlurOverlay_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_BlurOverlay_C:ExecuteUbergraph_W_BlurOverlay(EntryPoint) end


