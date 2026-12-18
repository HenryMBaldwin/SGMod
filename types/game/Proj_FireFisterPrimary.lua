---@meta

---@class AProj_FireFisterPrimary_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Length double
---@field Radius float
local AProj_FireFisterPrimary_C = {}

function AProj_FireFisterPrimary_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function AProj_FireFisterPrimary_C:ExecuteUbergraph_Proj_FireFisterPrimary(EntryPoint) end


