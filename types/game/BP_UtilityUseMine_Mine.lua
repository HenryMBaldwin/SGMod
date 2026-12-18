---@meta

---@class ABP_UtilityUseMine_Mine_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Mine UNiagaraComponent
---@field TriggerSphere USphereComponent
---@field StaticMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field BeginExplode_Alpha_690D77A943B238CCF1EF32941C299D02 float
---@field BeginExplode__Direction_690D77A943B238CCF1EF32941C299D02 ETimelineDirection::Type
---@field BeginExplode UTimelineComponent
---@field ['Armed?'] boolean
---@field ['Triggered?'] boolean
---@field AbilityRef UGA_UtilityUseMine_C
---@field Radius float
---@field DynamicMaterial UMaterialInstanceDynamic
local ABP_UtilityUseMine_Mine_C = {}

function ABP_UtilityUseMine_Mine_C:BeginExplode__FinishedFunc() end
function ABP_UtilityUseMine_Mine_C:BeginExplode__UpdateFunc() end
function ABP_UtilityUseMine_Mine_C:ReceiveBeginPlay() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_UtilityUseMine_Mine_C:BndEvt__BP_UtilityUseMine_Mine_TriggerSphere_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
function ABP_UtilityUseMine_Mine_C:Explode() end
---@param EntryPoint int32
function ABP_UtilityUseMine_Mine_C:ExecuteUbergraph_BP_UtilityUseMine_Mine(EntryPoint) end


