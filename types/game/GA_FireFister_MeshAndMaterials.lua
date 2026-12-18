---@meta

---@class UGA_FireFister_MeshAndMaterials_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Chanwraps_Ref AActor
---@field SocketName FName
---@field PlayerRef ABP_Player_Character_C
local UGA_FireFister_MeshAndMaterials_C = {}

function UGA_FireFister_MeshAndMaterials_C:K2_ActivateAbility() end
function UGA_FireFister_MeshAndMaterials_C:K2_OnAbilityRemoved() end
function UGA_FireFister_MeshAndMaterials_C:Bound_OnColorChange() end
---@param EntryPoint int32
function UGA_FireFister_MeshAndMaterials_C:ExecuteUbergraph_GA_FireFister_MeshAndMaterials(EntryPoint) end


