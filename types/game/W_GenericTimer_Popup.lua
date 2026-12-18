---@meta

---@class UW_GenericTimer_Popup_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TimerBar UProgressBar
---@field Border UImage
---@field BG UImage
---@field ShowAnimation UWidgetAnimation
---@field HideAnimation UWidgetAnimation
---@field TimeCheck double
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field MaxTimeInCombatBeforePopup double
---@field ShowDecorations boolean
---@field Timer double
---@field TimerPct double
---@field TimerMax double
local UW_GenericTimer_Popup_C = {}

---@param Duration double
function UW_GenericTimer_Popup_C:Start(Duration) end
function UW_GenericTimer_Popup_C:Stop() end
---@param PlayerState ANG_PlayerState
function UW_GenericTimer_Popup_C:OnPlayerStateReady_F705905643C6D18CD7C3AF9B420845AF(PlayerState) end
function UW_GenericTimer_Popup_C:Construct() end
function UW_GenericTimer_Popup_C:Destruct() end
---@param IsDesignTime boolean
function UW_GenericTimer_Popup_C:PreConstruct(IsDesignTime) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_GenericTimer_Popup_C:Tick(MyGeometry, InDeltaTime) end
---@param EntryPoint int32
function UW_GenericTimer_Popup_C:ExecuteUbergraph_W_GenericTimer_Popup(EntryPoint) end


