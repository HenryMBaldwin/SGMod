---@meta

---@class UW_ChallengeRoomPopup_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TimerBarOverlay UOverlay
---@field TimerBar UProgressBar
---@field TextBlock_100 UTextBlock
---@field TextBlock UTextBlock
---@field Overlay UOverlay
---@field ImageRight UImage
---@field ImageLeft UImage
---@field Border UImage
---@field BG UImage
---@field ShowAnimation UWidgetAnimation
---@field HideAnimation UWidgetAnimation
---@field TimerHandle FTimerHandle
---@field TimeCheck double
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field MaxTimeInCombatBeforePopup double
---@field ShowDecorations boolean
---@field Timer double
---@field TimerPct double
---@field TimerMax double
local UW_ChallengeRoomPopup_C = {}

---@param Text FText
function UW_ChallengeRoomPopup_C:SetText(Text) end
---@param Text FText
---@param ShowTimer boolean
---@param TimerDuration double
---@param Cleared boolean
function UW_ChallengeRoomPopup_C:Show(Text, ShowTimer, TimerDuration, Cleared) end
---@param Instant boolean
function UW_ChallengeRoomPopup_C:Hide(Instant) end
---@param PlayerState ANG_PlayerState
function UW_ChallengeRoomPopup_C:OnPlayerStateReady_2F233D3241CBFD86A5121A8380FAC01B(PlayerState) end
function UW_ChallengeRoomPopup_C:Construct() end
function UW_ChallengeRoomPopup_C:Destruct() end
---@param IsDesignTime boolean
function UW_ChallengeRoomPopup_C:PreConstruct(IsDesignTime) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_ChallengeRoomPopup_C:Tick(MyGeometry, InDeltaTime) end
---@param EntryPoint int32
function UW_ChallengeRoomPopup_C:ExecuteUbergraph_W_ChallengeRoomPopup(EntryPoint) end


