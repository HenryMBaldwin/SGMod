---@meta

---@class AGC_Minigunner_Target_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field VFX UNiagaraComponent
---@field TimerHandle FTimerHandle
---@field NPCRef ANG_NonPlayable_Character
---@field TargetLocation FVector
local AGC_Minigunner_Target_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Minigunner_Target_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Minigunner_Target_C:OnRemoval(Target, Parameters, SpawnResults) end
function AGC_Minigunner_Target_C:UpdateVFXTarget() end
---@param EntryPoint int32
function AGC_Minigunner_Target_C:ExecuteUbergraph_GC_Minigunner_Target(EntryPoint) end


