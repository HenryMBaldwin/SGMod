---@meta

---@class AGC_Player_LevelUp_Latent_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field LevelUpMessage FText
local AGC_Player_LevelUp_Latent_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_LevelUp_Latent_C:OnBurst(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Player_LevelUp_Latent_C:ExecuteUbergraph_GC_Player_LevelUp_Latent(EntryPoint) end


