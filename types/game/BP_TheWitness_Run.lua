---@meta

---@class ABP_TheWitness_Run_C : ABP_Interactable_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Attaresh_EnemyWeapons_TwohandedMace_01 UStaticMeshComponent
---@field NG_ConversationParticipant UNG_ConversationParticipantComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field Timeline_Dissolve_D5F46B824DC8DE2DDAA76C8BFEAFF6A2 float
---@field Timeline__Direction_D5F46B824DC8DE2DDAA76C8BFEAFF6A2 ETimelineDirection::Type
---@field Timeline UTimelineComponent
---@field AvailableForInteraction boolean
---@field EntryTag FGameplayTag
---@field NewVar boolean
---@field TagToMatch FGameplayTag
---@field Mat0 UMaterialInstanceDynamic
---@field Mat1 UMaterialInstanceDynamic
---@field Mat2 UMaterialInstanceDynamic
---@field IdleSequence UAnimSequenceBase
---@field AimOffsetTimer FTimerHandle
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local ABP_TheWitness_Run_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_TheWitness_Run_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_TheWitness_Run_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_TheWitness_Run_C:UserConstructionScript() end
function ABP_TheWitness_Run_C:Timeline__FinishedFunc() end
function ABP_TheWitness_Run_C:Timeline__UpdateFunc() end
---@param PlayerState ANG_PlayerState
function ABP_TheWitness_Run_C:OnPlayerStateReady_B6B23AAD474CB28E08EFB8BC29273FFF(PlayerState) end
function ABP_TheWitness_Run_C:ReceiveBeginPlay() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_TheWitness_Run_C:PostInteract(InteractingActor, InteractionComponent) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_TheWitness_Run_C:ReceiveEndPlay(EndPlayReason) end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
---@param ChoiceTags FGameplayTagContainer
function ABP_TheWitness_Run_C:BndEvt__BP_TheWitness_Run_NG_ConversationParticipant_K2Node_ComponentBoundEvent_1_NG_OnChoiceNodePickedByUser__DelegateSignature(Player, EntryTag, ChoiceTags) end
function ABP_TheWitness_Run_C:Despawn() end
function ABP_TheWitness_Run_C:SetAimOffset() end
---@param EntryPoint int32
function ABP_TheWitness_Run_C:ExecuteUbergraph_BP_TheWitness_Run(EntryPoint) end


