---@meta

---@class UGA_Utility_Firecrackers_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ControlRotation FRotator
---@field BaseDamage double
---@field ProjectileScale double
---@field MontageAsyncTask UNG_PlayMontageAndWaitForEvent
---@field HasActivated boolean
local UGA_Utility_Firecrackers_C = {}

---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_Utility_Firecrackers_C:DealDamage(TargetData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Firecrackers_C:EventReceived_1C2B979E41724035C6BF2FB9ED637935(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Firecrackers_C:OnCancelled_1C2B979E41724035C6BF2FB9ED637935(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Firecrackers_C:OnInterrupted_1C2B979E41724035C6BF2FB9ED637935(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Firecrackers_C:OnBlendOut_1C2B979E41724035C6BF2FB9ED637935(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Firecrackers_C:OnCompleted_1C2B979E41724035C6BF2FB9ED637935(EventTag, EventData) end
function UGA_Utility_Firecrackers_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Firecrackers_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Firecrackers_C:ExecuteUbergraph_GA_Utility_Firecrackers(EntryPoint) end


