---@meta

---@class AProj_FireFister_Primary_Finisher_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Radius float
local AProj_FireFister_Primary_Finisher_C = {}

function AProj_FireFister_Primary_Finisher_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function AProj_FireFister_Primary_Finisher_C:ExecuteUbergraph_Proj_FireFister_Primary_Finisher(EntryPoint) end


