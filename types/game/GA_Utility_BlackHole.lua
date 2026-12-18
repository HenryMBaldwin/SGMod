---@meta

---@class UGA_Utility_BlackHole_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnLocation FVector
---@field EffectDuration double
---@field HasActivated boolean
local UGA_Utility_BlackHole_C = {}

---@param Physical double
---@param Soul double
function UGA_Utility_BlackHole_C:GetDamage(Physical, Soul) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BlackHole_C:EventReceived_780F7E0F48BBE3BCBB8B26AB93E32B8B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BlackHole_C:OnCancelled_780F7E0F48BBE3BCBB8B26AB93E32B8B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BlackHole_C:OnInterrupted_780F7E0F48BBE3BCBB8B26AB93E32B8B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BlackHole_C:OnBlendOut_780F7E0F48BBE3BCBB8B26AB93E32B8B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BlackHole_C:OnCompleted_780F7E0F48BBE3BCBB8B26AB93E32B8B(EventTag, EventData) end
function UGA_Utility_BlackHole_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_BlackHole_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_BlackHole_C:ExecuteUbergraph_GA_Utility_BlackHole(EntryPoint) end


