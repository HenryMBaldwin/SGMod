---@meta

---@class ABP_Mujica_Hub_C : ABP_Enemy_Character_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Mujica_Progression UNiagaraComponent
---@field Book UStaticMeshComponent
---@field Stump UStaticMeshComponent
---@field BP_TargetComponent UBP_TargetComponent_C
---@field EntryTag FGameplayTag
---@field AvailableForInteraction boolean
---@field HitReacts TArray<UAnimMontage>
---@field ['Gameplay Tags'] TArray<FGameplayTag>
---@field ['Async Action'] UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field QuestHalo boolean
local ABP_Mujica_Hub_C = {}

---@param EntryTag FGameplayTag
---@param Player ANG_Player_Character
function ABP_Mujica_Hub_C:StartConvo(EntryTag, Player) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Mujica_Hub_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Mujica_Hub_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param PlayerState ANG_PlayerState
function ABP_Mujica_Hub_C:OnPlayerStateReady_379CC9E84D6A76525818F9A2EF757819(PlayerState) end
---@param PlayerState ANG_PlayerState
function ABP_Mujica_Hub_C:OnPlayerStateReady_FE5B54094263F06BE77932943B94A7FF(PlayerState) end
---@param NotifyName FName
function ABP_Mujica_Hub_C:OnNotifyEnd_DC4919FF40376E00497FA6830A0D583C(NotifyName) end
---@param NotifyName FName
function ABP_Mujica_Hub_C:OnNotifyBegin_DC4919FF40376E00497FA6830A0D583C(NotifyName) end
---@param NotifyName FName
function ABP_Mujica_Hub_C:OnInterrupted_DC4919FF40376E00497FA6830A0D583C(NotifyName) end
---@param NotifyName FName
function ABP_Mujica_Hub_C:OnBlendOut_DC4919FF40376E00497FA6830A0D583C(NotifyName) end
---@param NotifyName FName
function ABP_Mujica_Hub_C:OnCompleted_DC4919FF40376E00497FA6830A0D583C(NotifyName) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Mujica_Hub_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_Mujica_Hub_C:ReceiveBeginPlay() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_Mujica_Hub_C:BndEvt__BP_Mujica_Hub_CapsuleComponent_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param DeltaSeconds float
function ABP_Mujica_Hub_C:ReceiveTick(DeltaSeconds) end
function ABP_Mujica_Hub_C:PlayHitReact() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Mujica_Hub_C:ReceiveEndPlay(EndPlayReason) end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
---@param ChoiceTags FGameplayTagContainer
function ABP_Mujica_Hub_C:BndEvt__BP_Mujica_Hub_ConversationComponent_K2Node_ComponentBoundEvent_1_NG_OnChoiceNodePickedByUser__DelegateSignature(Player, EntryTag, ChoiceTags) end
---@param Player ANG_PlayerState
function ABP_Mujica_Hub_C:Multicast_ActivateHaloForPlayer(Player) end
---@param EntryPoint int32
function ABP_Mujica_Hub_C:ExecuteUbergraph_BP_Mujica_Hub(EntryPoint) end


