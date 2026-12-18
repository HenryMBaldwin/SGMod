---@meta

---@class AGC_Utility_Stoneform_Effect_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field OrgMaterial UMaterialInterface
---@field OriginalMaterials TArray<UMaterialInterface>
local AGC_Utility_Stoneform_Effect_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_Stoneform_Effect_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_Stoneform_Effect_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Utility_Stoneform_Effect_C:ExecuteUbergraph_GC_Utility_Stoneform_Effect(EntryPoint) end


