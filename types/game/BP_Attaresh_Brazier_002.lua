---@meta

---@class ABP_Attaresh_Brazier_002_C : ABP_Light_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StaticMesh UStaticMeshComponent
---@field Fire UNiagaraComponent
---@field Wood1 UStaticMeshComponent
---@field Ash UStaticMeshComponent
---@field Wood2 UStaticMeshComponent
---@field Sphere USphereComponent
---@field Brazier UStaticMeshComponent
---@field Audio UAudioComponent
local ABP_Attaresh_Brazier_002_C = {}

function ABP_Attaresh_Brazier_002_C:ReceiveBeginPlay() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_Attaresh_Brazier_002_C:BndEvt__BP_Attaresh_Brazier_001_Sphere_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_Attaresh_Brazier_002_C:BndEvt__BP_Attaresh_Brazier_001_Sphere_K2Node_ComponentBoundEvent_1_ComponentEndOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
---@param EntryPoint int32
function ABP_Attaresh_Brazier_002_C:ExecuteUbergraph_BP_Attaresh_Brazier_002(EntryPoint) end


