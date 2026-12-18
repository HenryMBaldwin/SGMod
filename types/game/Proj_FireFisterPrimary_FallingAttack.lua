---@meta

---@class AProj_FireFisterPrimary_FallingAttack_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Length double
---@field Radius float
local AProj_FireFisterPrimary_FallingAttack_C = {}

function AProj_FireFisterPrimary_FallingAttack_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function AProj_FireFisterPrimary_FallingAttack_C:ExecuteUbergraph_Proj_FireFisterPrimary_FallingAttack(EntryPoint) end


