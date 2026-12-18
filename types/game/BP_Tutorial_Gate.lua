---@meta

---@class ABP_Tutorial_Gate_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Door_Trap_Gate1 UStaticMeshComponent
---@field Door_Trap_Gate UStaticMeshComponent
---@field LeftGate USceneComponent
---@field RightGate USceneComponent
---@field DefaultSceneRoot USceneComponent
---@field Timeline_NewTrack_0_E165EFAF49A9C5EA037590A033A70EC6 float
---@field Timeline__Direction_E165EFAF49A9C5EA037590A033A70EC6 ETimelineDirection::Type
---@field Timeline UTimelineComponent
---@field RightRotationTarget FRotator
---@field LeftRotationTarget FRotator
---@field GateHasOpenedMsg FText
---@field IsOpen boolean
local ABP_Tutorial_Gate_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Tutorial_Gate_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_Tutorial_Gate_C:OnRep_IsOpen() end
function ABP_Tutorial_Gate_C:Timeline__FinishedFunc() end
function ABP_Tutorial_Gate_C:Timeline__UpdateFunc() end
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Tutorial_Gate_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Tutorial_Gate_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
function ABP_Tutorial_Gate_C:Open() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Tutorial_Gate_C:PostInteract(InteractingActor, InteractionComponent) end
---@param EntryPoint int32
function ABP_Tutorial_Gate_C:ExecuteUbergraph_BP_Tutorial_Gate(EntryPoint) end


