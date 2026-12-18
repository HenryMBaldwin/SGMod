---@meta

---@class AGC_Majin_ShriveledShaman_Summon_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Mesh USkeletalMeshComponent
---@field DissolveTimer FTimerHandle
---@field DissolveAlpha double
---@field NPC ANG_NonPlayable_Character
local AGC_Majin_ShriveledShaman_Summon_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Majin_ShriveledShaman_Summon_C:OnBurst(Target, Parameters, SpawnResults) end
function AGC_Majin_ShriveledShaman_Summon_C:AnimateDissolve() end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function AGC_Majin_ShriveledShaman_Summon_C:OnDeathStartedDelegate_Event(NPC, DeathState) end
---@param Actor AActor
---@param EndPlayReason EEndPlayReason::Type
function AGC_Majin_ShriveledShaman_Summon_C:OnEndPlay_Event(Actor, EndPlayReason) end
---@param EntryPoint int32
function AGC_Majin_ShriveledShaman_Summon_C:ExecuteUbergraph_GC_Majin_ShriveledShaman_Summon(EntryPoint) end


