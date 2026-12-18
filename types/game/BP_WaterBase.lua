---@meta

---@class ABP_WaterBase_C : ANG_AbilityActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BottomCollisionPlane UStaticMeshComponent
---@field Box UBoxComponent
---@field WaterPlane UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field AutoSetDepth boolean
---@field Depth double
---@field IsBlood boolean
---@field Debug boolean
---@field ShouldSlow boolean
---@field ShouldDamage boolean
---@field SlowDamageHandle FTimerHandle
---@field MovementSpeedScalar float
---@field DamagePerSecond float
---@field TickSpeed float
---@field NPCDamageMultiplier double
---@field IgnoreSlowTag FGameplayTag
---@field IgnoreEverythingTag FGameplayTag
---@field BloodWaterMaterial UMaterialInterface
---@field InvertIgnoreEverythingTag boolean
local ABP_WaterBase_C = {}

---@param NGCharacter ANG_Character
function ABP_WaterBase_C:ApplySlow(NGCharacter) end
---@param NGCharacter AActor
function ABP_WaterBase_C:DealDamage(NGCharacter) end
function ABP_WaterBase_C:SetMaterials() end
function ABP_WaterBase_C:SetDebug() end
function ABP_WaterBase_C:SetValues() end
function ABP_WaterBase_C:UserConstructionScript() end
function ABP_WaterBase_C:ReceiveBeginPlay() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_WaterBase_C:BndEvt__BP_WaterBase_Box_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_WaterBase_C:BndEvt__BP_WaterBase_Box_K2Node_ComponentBoundEvent_1_ComponentEndOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
ABP_WaterBase_C['Slow and/or damage'] = function(self) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_WaterBase_C:ReceiveEndPlay(EndPlayReason) end
---@param EntryPoint int32
function ABP_WaterBase_C:ExecuteUbergraph_BP_WaterBase(EntryPoint) end


