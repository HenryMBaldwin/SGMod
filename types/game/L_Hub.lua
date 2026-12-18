---@meta

---@class AL_Hub_C : ALevelScriptActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FatigueArmorTrigger ABP_Tutorial_Widget_Trigger_C
---@field HealthRecoupTrigger ABP_Tutorial_Widget_Trigger_C
---@field LevelUpTrigger ABP_Tutorial_Widget_Trigger_C
---@field CommonerGate ABP_Tutorial_Gate_C
---@field CommonerSpawn ABP_StaticEnemySpawn_C
---@field EliteSpawn ABP_StaticEnemySpawn_C
---@field HasEngagedElite boolean
---@field StartingMessagesHandle FTimerHandle
---@field StartTexts TArray<FText>
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field TutorialIsEnding boolean
---@field EndTutorialDuration float
---@field Elite ANG_NonPlayable_Character
---@field PvpMessage FText
local AL_Hub_C = {}

function AL_Hub_C:ReceiveBeginPlay() end
---@param OverlappedActor AActor
---@param OtherActor AActor
function AL_Hub_C:BndEvt__L_Hub_TriggerBox_1_K2Node_ActorBoundEvent_0_ActorBeginOverlapSignature__DelegateSignature(OverlappedActor, OtherActor) end
---@param OverlappedActor AActor
---@param OtherActor AActor
function AL_Hub_C:BndEvt__L_Hub_TriggerBox_1_K2Node_ActorBoundEvent_1_ActorEndOverlapSignature__DelegateSignature(OverlappedActor, OtherActor) end
---@param EntryPoint int32
function AL_Hub_C:ExecuteUbergraph_L_Hub(EntryPoint) end


