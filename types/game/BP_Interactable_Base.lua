---@meta

---@class ABP_Interactable_Base_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InteractableCollider UBoxComponent
---@field DefaultSceneRoot USceneComponent
---@field CanBeInteractedWith boolean
local ABP_Interactable_Base_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Interactable_Base_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_Interactable_Base_C:HideAndMakeUnInteractable() end
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:PostInteract(InteractingActor, InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Interactable_Base_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Interactable_Base_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Interactable_Base_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
function ABP_Interactable_Base_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Interactable_Base_C:ExecuteUbergraph_BP_Interactable_Base(EntryPoint) end


