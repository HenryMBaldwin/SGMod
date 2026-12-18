---@meta

---@class ABP_Barrier_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SM_ShoulderArmor UStaticMeshComponent
---@field SM_Shield3 UStaticMeshComponent
---@field SM_Shield2 UStaticMeshComponent
---@field SM_Shield UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field TimelineShift_ToVisible_DCCFB1FA46471038739C1198D657752B float
---@field TimelineShift_Dissolve_DCCFB1FA46471038739C1198D657752B float
---@field TimelineShift_EmissiveOffset_DCCFB1FA46471038739C1198D657752B float
---@field TimelineShift__Direction_DCCFB1FA46471038739C1198D657752B ETimelineDirection::Type
---@field TimelineShift UTimelineComponent
---@field Timeline_Out_NewTrack_0_9F6BDD2F4A61CC7DC32E0FB01B742EB3 float
---@field Timeline_Out__Direction_9F6BDD2F4A61CC7DC32E0FB01B742EB3 ETimelineDirection::Type
---@field Timeline_Out UTimelineComponent
---@field TimelineIn_ToVisible_B6CF748B44A08C15B845249CC396B229 float
---@field TimelineIn__Direction_B6CF748B44A08C15B845249CC396B229 ETimelineDirection::Type
---@field TimelineIn UTimelineComponent
---@field ShieldMeshes TArray<UStaticMeshComponent>
---@field EffectCDO UGameplayEffect
---@field Character ANG_Character
---@field TimerHandle FTimerHandle
---@field CurrentLevel int32
---@field PreviousLevel int32
local ABP_Barrier_C = {}

---@param ToVisible float
---@param Dissolve float
function ABP_Barrier_C:DissolveShieldLevel3(ToVisible, Dissolve) end
---@param ToVisible float
---@param Dissolve float
function ABP_Barrier_C:DissolveShieldLevel2(ToVisible, Dissolve) end
function ABP_Barrier_C:UserConstructionScript() end
function ABP_Barrier_C:TimelineIn__FinishedFunc() end
function ABP_Barrier_C:TimelineIn__UpdateFunc() end
function ABP_Barrier_C:Timeline_Out__FinishedFunc() end
function ABP_Barrier_C:Timeline_Out__UpdateFunc() end
function ABP_Barrier_C:TimelineShift__FinishedFunc() end
function ABP_Barrier_C:TimelineShift__UpdateFunc() end
---@param Character ANG_Character
function ABP_Barrier_C:ActivateEffect(Character) end
function ABP_Barrier_C:SetLevel1() end
function ABP_Barrier_C:SetLevel2() end
function ABP_Barrier_C:SetLevel3() end
function ABP_Barrier_C:DeactivateEffect() end
function ABP_Barrier_C:UpdateLevel() end
---@param EntryPoint int32
function ABP_Barrier_C:ExecuteUbergraph_BP_Barrier(EntryPoint) end


