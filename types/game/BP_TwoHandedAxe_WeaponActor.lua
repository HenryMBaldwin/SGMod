---@meta

---@class ABP_TwoHandedAxe_WeaponActor_C : ABP_TreeWeaponActorBase_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StaticMesh UStaticMeshComponent
local ABP_TwoHandedAxe_WeaponActor_C = {}

function ABP_TwoHandedAxe_WeaponActor_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_TwoHandedAxe_WeaponActor_C:ExecuteUbergraph_BP_TwoHandedAxe_WeaponActor(EntryPoint) end


