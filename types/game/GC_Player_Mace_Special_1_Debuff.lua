---@meta

---@class AGC_Player_Mace_Special_1_Debuff_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ParticleSystem UNiagaraComponent
local AGC_Player_Mace_Special_1_Debuff_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Mace_Special_1_Debuff_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Mace_Special_1_Debuff_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Player_Mace_Special_1_Debuff_C:ExecuteUbergraph_GC_Player_Mace_Special_1_Debuff(EntryPoint) end


