---@meta

---@class AGC_KillHeal_PlayerFlower_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnedStaticMeshes TArray<UStaticMeshComponent>
---@field SpawnedSystems TArray<UNiagaraComponent>
local AGC_KillHeal_PlayerFlower_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_KillHeal_PlayerFlower_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_KillHeal_PlayerFlower_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_KillHeal_PlayerFlower_C:ExecuteUbergraph_GC_KillHeal_PlayerFlower(EntryPoint) end


