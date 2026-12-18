---@meta

---@class ABP_DadaoWeaponActor_C : ABP_TreeWeaponActorBase_C
---@field UberGraphFrame FPointerToUberGraphFrame
local ABP_DadaoWeaponActor_C = {}

function ABP_DadaoWeaponActor_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_DadaoWeaponActor_C:ExecuteUbergraph_BP_DadaoWeaponActor(EntryPoint) end


