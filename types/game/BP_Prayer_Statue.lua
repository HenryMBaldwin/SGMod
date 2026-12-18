---@meta

---@class ABP_Prayer_Statue_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Sphere USphereComponent
---@field Capsule UCapsuleComponent
---@field Niagara UNiagaraComponent
---@field SpotLight USpotLightComponent
---@field Arrow UArrowComponent
---@field DefaultSceneRoot USceneComponent
---@field Timeline_0_NewTrack_0_D15A191B42A8F275F911338640EAF5E4 float
---@field Timeline_0__Direction_D15A191B42A8F275F911338640EAF5E4 ETimelineDirection::Type
---@field Timeline_0 UTimelineComponent
---@field Timeline_NewTrack_0_320993CF4F9DE7DBF0BFD889E3876525 float
---@field Timeline__Direction_320993CF4F9DE7DBF0BFD889E3876525 ETimelineDirection::Type
---@field Timeline UTimelineComponent
---@field MatriarchBloodTimeline_BloodDissolve_E5DFB6054FF30A19BE6F42B33B5E1045 float
---@field MatriarchBloodTimeline_NewTrack_0_E5DFB6054FF30A19BE6F42B33B5E1045 float
---@field MatriarchBloodTimeline__Direction_E5DFB6054FF30A19BE6F42B33B5E1045 ETimelineDirection::Type
---@field MatriarchBloodTimeline UTimelineComponent
---@field TreeFlowerTimeline_NewTrack_0_EBD2493D479EE02306E3AEBA7F1D2578 float
---@field TreeFlowerTimeline__Direction_EBD2493D479EE02306E3AEBA7F1D2578 ETimelineDirection::Type
---@field TreeFlowerTimeline UTimelineComponent
---@field ReflectionSwitchTimeline_NewTrack_0_3C3DF5EA4B7B3FA7A3F8189BDF80DBE1 float
---@field ReflectionSwitchTimeline__Direction_3C3DF5EA4B7B3FA7A3F8189BDF80DBE1 ETimelineDirection::Type
---@field ReflectionSwitchTimeline UTimelineComponent
---@field PrayerTag FGameplayTag
---@field PrayerTagToMesh TMap<FGameplayTag, UStaticMesh>
---@field PrayerTagToGeometry TMap<FGameplayTag, UGeometryCollection>
---@field PrayerTagToText TMap<FGameplayTag, FText>
---@field IsInteractable boolean
---@field DreamBall UStaticMeshComponent
---@field TreeFlowers UStaticMeshComponent
---@field Reflection UStaticMeshComponent
---@field MatriarchBlood UStaticMeshComponent
---@field DreamVFX TArray<UStaticMeshComponent>
---@field DebugTag FGameplayTag
local ABP_Prayer_Statue_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Prayer_Statue_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_Prayer_Statue_C:ReflectionSwitchTimeline__FinishedFunc() end
function ABP_Prayer_Statue_C:ReflectionSwitchTimeline__UpdateFunc() end
function ABP_Prayer_Statue_C:TreeFlowerTimeline__FinishedFunc() end
function ABP_Prayer_Statue_C:TreeFlowerTimeline__UpdateFunc() end
function ABP_Prayer_Statue_C:MatriarchBloodTimeline__FinishedFunc() end
function ABP_Prayer_Statue_C:MatriarchBloodTimeline__UpdateFunc() end
function ABP_Prayer_Statue_C:Timeline__FinishedFunc() end
function ABP_Prayer_Statue_C:Timeline__UpdateFunc() end
function ABP_Prayer_Statue_C:Timeline_0__FinishedFunc() end
function ABP_Prayer_Statue_C:Timeline_0__UpdateFunc() end
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Prayer_Statue_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Prayer_Statue_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Prayer_Statue_C:PostInteract(InteractingActor, InteractionComponent) end
---@param TagToPray FGameplayTag
function ABP_Prayer_Statue_C:InitMesh(TagToPray) end
---@param PrayerTag FGameplayTag
---@param TotalPrayerCount int32
---@param SpecificPrayerCount int32
function ABP_Prayer_Statue_C:Init(PrayerTag, TotalPrayerCount, SpecificPrayerCount) end
function ABP_Prayer_Statue_C:HandleWasNotSelected() end
function ABP_Prayer_Statue_C:HandleWasSelected() end
function ABP_Prayer_Statue_C:RotateDreamball() end
---@param EntryPoint int32
function ABP_Prayer_Statue_C:ExecuteUbergraph_BP_Prayer_Statue(EntryPoint) end


