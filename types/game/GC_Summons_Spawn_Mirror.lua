---@meta

---@class AGC_Summons_Spawn_Mirror_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Mesh USkeletalMeshComponent
---@field DissolveTimer FTimerHandle
---@field DissolveAlpha double
---@field NPC ANG_NonPlayable_Character
local AGC_Summons_Spawn_Mirror_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Summons_Spawn_Mirror_C:OnBurst(Target, Parameters, SpawnResults) end
function AGC_Summons_Spawn_Mirror_C:AnimateDissolve() end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function AGC_Summons_Spawn_Mirror_C:OnDeathStartedDelegate_Event(NPC, DeathState) end
---@param Actor AActor
---@param EndPlayReason EEndPlayReason::Type
function AGC_Summons_Spawn_Mirror_C:OnEndPlay_Event(Actor, EndPlayReason) end
---@param EntryPoint int32
function AGC_Summons_Spawn_Mirror_C:ExecuteUbergraph_GC_Summons_Spawn_Mirror(EntryPoint) end


