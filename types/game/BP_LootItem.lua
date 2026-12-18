---@meta

---@class ABP_LootItem_C : ANG_LootItem
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Niagara UNiagaraComponent
---@field InteractableCollider UBoxComponent
---@field ItemMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field Timeline_NewTrack_1_125E4B8E4C6320309BA9B8B86D338BFB float
---@field Timeline_NewTrack_0_125E4B8E4C6320309BA9B8B86D338BFB float
---@field Timeline__Direction_125E4B8E4C6320309BA9B8B86D338BFB ETimelineDirection::Type
---@field Timeline UTimelineComponent
local ABP_LootItem_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_LootItem_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_LootItem_C:Timeline__FinishedFunc() end
function ABP_LootItem_C:Timeline__UpdateFunc() end
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:InteractableCancelInteraction(InteractionComponent) end
function ABP_LootItem_C:ReceiveBeginPlay() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:PostInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_LootItem_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_LootItem_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_LootItem_C:PreInteract(InteractingActor, InteractionComponent) end
---@param EntryPoint int32
function ABP_LootItem_C:ExecuteUbergraph_BP_LootItem(EntryPoint) end


