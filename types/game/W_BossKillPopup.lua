---@meta

---@class UW_BossKillPopup_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TextBlock_100 UTextBlock
---@field TextBlock UTextBlock
---@field Overlay UOverlay
---@field ImageRight UImage
---@field ImageLeft UImage
---@field ShowAnimation UWidgetAnimation
---@field HideAnimation UWidgetAnimation
---@field TimerHandle FTimerHandle
---@field TimeCheck double
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field MaxTimeInCombatBeforePopup double
---@field ShowDecorations boolean
local UW_BossKillPopup_C = {}

---@param Text FText
function UW_BossKillPopup_C:SetText(Text) end
function UW_BossKillPopup_C:Show() end
---@param Instant boolean
function UW_BossKillPopup_C:Hide(Instant) end
---@param PlayerState ANG_PlayerState
function UW_BossKillPopup_C:OnPlayerStateReady_DCBBECF245EB5E87F8E1F78200E999AC(PlayerState) end
function UW_BossKillPopup_C:Construct() end
function UW_BossKillPopup_C:OnShowAnimationFinished() end
---@param NPC ANG_NonPlayable_Character
function UW_BossKillPopup_C:OnEnemyDeath(NPC) end
function UW_BossKillPopup_C:TryShow() end
function UW_BossKillPopup_C:Destruct() end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function UW_BossKillPopup_C:OnLevelPreLoad_Event(CurrentLevel, NextLevel) end
---@param IsDesignTime boolean
function UW_BossKillPopup_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_BossKillPopup_C:ExecuteUbergraph_W_BossKillPopup(EntryPoint) end


