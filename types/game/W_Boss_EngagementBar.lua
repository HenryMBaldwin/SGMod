---@meta

---@class UW_Boss_EngagementBar_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BossHealthBarList UCommonListView
---@field InitTimerHandle FTimerHandle
---@field PlayerState ANG_PlayerState
---@field AggroListenTask UAbilityAsync_WaitGameplayEvent
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local UW_Boss_EngagementBar_C = {}

---@param Payload FGameplayEventData
function UW_Boss_EngagementBar_C:EventReceived_442DEE7B44C779CF71A49797BCCF2E13(Payload) end
---@param PlayerState ANG_PlayerState
function UW_Boss_EngagementBar_C:OnPlayerStateReady_B577E8B249F98A8223478A96B86F05C6(PlayerState) end
function UW_Boss_EngagementBar_C:Destruct() end
function UW_Boss_EngagementBar_C:Construct() end
---@param EntryPoint int32
function UW_Boss_EngagementBar_C:ExecuteUbergraph_W_Boss_EngagementBar(EntryPoint) end


