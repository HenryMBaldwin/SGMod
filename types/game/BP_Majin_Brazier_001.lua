---@meta

---@class ABP_Majin_Brazier_001_C : ABP_Light_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AudioCollision USphereComponent
---@field Brazier UStaticMeshComponent
---@field Fire UNiagaraComponent
---@field Audio UAudioComponent
---@field Ash UStaticMeshComponent
---@field Wood2 UStaticMeshComponent
---@field Wood1 UStaticMeshComponent
local ABP_Majin_Brazier_001_C = {}

---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_Majin_Brazier_001_C:BndEvt__BP_Attaresh_Brazier_001_Sphere_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_Majin_Brazier_001_C:BndEvt__BP_Attaresh_Brazier_001_Sphere_K2Node_ComponentBoundEvent_1_ComponentEndOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
---@param EntryPoint int32
function ABP_Majin_Brazier_001_C:ExecuteUbergraph_BP_Majin_Brazier_001(EntryPoint) end


