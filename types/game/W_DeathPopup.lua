---@meta

---@class UW_DeathPopup_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TextBlock_100 UTextBlock
---@field TextBlock UTextBlock
---@field Overlay UOverlay
---@field ShowAnimation UWidgetAnimation
---@field HideAnimation UWidgetAnimation
---@field TimerHandle FTimerHandle
local UW_DeathPopup_C = {}

---@param Text FText
function UW_DeathPopup_C:SetText(Text) end
function UW_DeathPopup_C:Show() end
---@param Instant boolean
function UW_DeathPopup_C:Hide(Instant) end
function UW_DeathPopup_C:Construct() end
function UW_DeathPopup_C:OnShowAnimationFinished() end
function UW_DeathPopup_C:Destruct() end
---@param EntryPoint int32
function UW_DeathPopup_C:ExecuteUbergraph_W_DeathPopup(EntryPoint) end


