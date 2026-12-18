---@meta

---@class ABP_Portal_C : ANG_Portal
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SM_PortalGate UStaticMeshComponent
---@field Audio UAudioComponent
---@field StaticMesh1 UStaticMeshComponent
---@field SpotLight_Gate USpotLightComponent
---@field SpotLight_Caustics USpotLightComponent
---@field StaticMesh UStaticMeshComponent
---@field SM_PortalGate_Small_02 UStaticMeshComponent
---@field NS_SandPortal_TreeGate UNiagaraComponent
---@field SM_PortalGate_Medium UStaticMeshComponent
---@field SM_PortalGate_Small_01 UStaticMeshComponent
---@field InteractableComp UCapsuleComponent
---@field Timeline_Lights_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline_Wave_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline_VinesSmall2_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline_VinesSmall_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline_VinesMedium_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline_Portal_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline_Vines_6CABF0A84E2CD5FCF05DB5B8F2726138 float
---@field Timeline__Direction_6CABF0A84E2CD5FCF05DB5B8F2726138 ETimelineDirection::Type
---@field Timeline UTimelineComponent
---@field LightIntensity_Caustics float
---@field LightIntensity_Gate float
---@field SpawnPortalGrass boolean
---@field DefaultToActive boolean
local ABP_Portal_C = {}

---@param NewIsEnable boolean
function ABP_Portal_C:UpdateVisibility(NewIsEnable) end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Portal_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Portal_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Portal_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Portal_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_Portal_C:UserConstructionScript() end
function ABP_Portal_C:Timeline__FinishedFunc() end
function ABP_Portal_C:Timeline__UpdateFunc() end
function ABP_Portal_C:ReceiveBeginPlay() end
---@param NewIsEnabled boolean
function ABP_Portal_C:OnIsEnabledChanged(NewIsEnabled) end
function ABP_Portal_C:ActivatePortal() end
function ABP_Portal_C:DeactivatePortal() end
function ABP_Portal_C:SetDefaultToActiveParameters() end
---@param EntryPoint int32
function ABP_Portal_C:ExecuteUbergraph_BP_Portal(EntryPoint) end


