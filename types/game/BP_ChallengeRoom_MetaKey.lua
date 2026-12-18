---@meta

---@class ABP_ChallengeRoom_MetaKey_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_ChallengeRoom_MetaKey UNiagaraComponent
---@field InteractableCollision UBoxComponent
---@field DefaultSceneRoot USceneComponent
---@field Destroy boolean
local ABP_ChallengeRoom_MetaKey_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_ChallengeRoom_MetaKey_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_ChallengeRoom_MetaKey_C:OnRep_Destroy() end
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_ChallengeRoom_MetaKey_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_ChallengeRoom_MetaKey_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoom_MetaKey_C:PostInteract(InteractingActor, InteractionComponent) end
---@param PlayerRef ANG_Player_Character
function ABP_ChallengeRoom_MetaKey_C:Multicast_PopReward(PlayerRef) end
---@param EntryPoint int32
function ABP_ChallengeRoom_MetaKey_C:ExecuteUbergraph_BP_ChallengeRoom_MetaKey(EntryPoint) end


