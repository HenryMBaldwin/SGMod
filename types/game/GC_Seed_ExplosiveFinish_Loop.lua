---@meta

---@class AGC_Seed_ExplosiveFinish_Loop_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AllSocketNames TArray<FName>
---@field BannedNames TArray<FString>
---@field SocketsWithStacks TArray<FName>
---@field NGCharacter ANG_Character
---@field Stacks int32
---@field Niagara UNiagaraComponent
local AGC_Seed_ExplosiveFinish_Loop_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_ExplosiveFinish_Loop_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_ExplosiveFinish_Loop_C:OnRemoval(Target, Parameters, SpawnResults) end
function AGC_Seed_ExplosiveFinish_Loop_C:EventSetBones() end
function AGC_Seed_ExplosiveFinish_Loop_C:EventResetSetBones() end
function AGC_Seed_ExplosiveFinish_Loop_C:EventResetFinalExplosion() end
function AGC_Seed_ExplosiveFinish_Loop_C:ResetApplyParticle() end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_ExplosiveFinish_Loop_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function AGC_Seed_ExplosiveFinish_Loop_C:OnDeathStateChangedDelegate_Event(OldState, NewState) end
function AGC_Seed_ExplosiveFinish_Loop_C:Cleanup() end
---@param EntryPoint int32
function AGC_Seed_ExplosiveFinish_Loop_C:ExecuteUbergraph_GC_Seed_ExplosiveFinish_Loop(EntryPoint) end


