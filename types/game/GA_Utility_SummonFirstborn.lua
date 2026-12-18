---@meta

---@class UGA_Utility_SummonFirstborn_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HasActivated boolean
---@field SpawnedEnemy ANG_NonPlayable_Character
local UGA_Utility_SummonFirstborn_C = {}

---@param Enemy ANG_NonPlayable_Character
function UGA_Utility_SummonFirstborn_C:DidNotSpawn_D18243D24CA6615117FB8FAEFAA18D66(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Utility_SummonFirstborn_C:Success_D18243D24CA6615117FB8FAEFAA18D66(Enemy) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonFirstborn_C:EventReceived_6423EAA64608A54A951A9B80DFAD57DD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonFirstborn_C:OnCancelled_6423EAA64608A54A951A9B80DFAD57DD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonFirstborn_C:OnInterrupted_6423EAA64608A54A951A9B80DFAD57DD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonFirstborn_C:OnBlendOut_6423EAA64608A54A951A9B80DFAD57DD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonFirstborn_C:OnCompleted_6423EAA64608A54A951A9B80DFAD57DD(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_Utility_SummonFirstborn_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_SummonFirstborn_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Utility_SummonFirstborn_C:ExecuteUbergraph_GA_Utility_SummonFirstborn(EntryPoint) end


