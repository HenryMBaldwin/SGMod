---@meta

---@class AGC_BardBoy_Tether_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NiagaraSystem UNiagaraComponent
---@field Target ANG_Character
local AGC_BardBoy_Tether_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_BardBoy_Tether_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_BardBoy_Tether_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param DeltaSeconds float
function AGC_BardBoy_Tether_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function AGC_BardBoy_Tether_C:ExecuteUbergraph_GC_BardBoy_Tether(EntryPoint) end


