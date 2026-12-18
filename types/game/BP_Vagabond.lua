---@meta

---@class ABP_Vagabond_C : ABP_Interactable_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Pillow UStaticMeshComponent
---@field NG_ConversationParticipant UNG_ConversationParticipantComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field AvailableForInteraction boolean
---@field EntryTag FGameplayTag
---@field Sequence UAnimSequenceBase
---@field AimOffsetTimer FTimerHandle
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local ABP_Vagabond_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Vagabond_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Vagabond_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param PlayerState ANG_PlayerState
function ABP_Vagabond_C:OnPlayerStateReady_AA3F86A44F1B391C77EDFDA6DC7B415B(PlayerState) end
function ABP_Vagabond_C:ReceiveBeginPlay() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Vagabond_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_Vagabond_C:SetAimOffset() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Vagabond_C:ReceiveEndPlay(EndPlayReason) end
---@param EntryPoint int32
function ABP_Vagabond_C:ExecuteUbergraph_BP_Vagabond(EntryPoint) end


