---@meta

---@class ABP_MajinGreatsword_Upgrade_Special2_Mine_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Mine UNiagaraComponent
---@field TriggerSphere USphereComponent
---@field StaticMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field BeginExplode_Alpha_6284CE714A463B2947CC0E926ABB0802 float
---@field BeginExplode__Direction_6284CE714A463B2947CC0E926ABB0802 ETimelineDirection::Type
---@field BeginExplode UTimelineComponent
---@field ['Armed?'] boolean
---@field ['Triggered?'] boolean
---@field AbilityRef UGA_MajinGreatsword_Special_C
---@field Radius float
---@field DynamicMaterial UMaterialInstanceDynamic
---@field LifetimeHandle FTimerHandle
local ABP_MajinGreatsword_Upgrade_Special2_Mine_C = {}

function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:BeginExplode__FinishedFunc() end
function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:BeginExplode__UpdateFunc() end
function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:ReceiveBeginPlay() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:BndEvt__BP_UtilityUseMine_Mine_TriggerSphere_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:Explode() end
function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:Timeout() end
---@param EntryPoint int32
function ABP_MajinGreatsword_Upgrade_Special2_Mine_C:ExecuteUbergraph_BP_MajinGreatsword_Upgrade_Special2_Mine(EntryPoint) end


