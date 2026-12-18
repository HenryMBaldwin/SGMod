---@meta

---@class UGA_Utility_BurningGround_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ActiveEffect FActiveGameplayEffectHandle
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field HasActivated boolean
local UGA_Utility_BurningGround_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BurningGround_C:EventReceived_CF1406DD45D52C8F723459A60CEFD56E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BurningGround_C:OnCancelled_CF1406DD45D52C8F723459A60CEFD56E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BurningGround_C:OnInterrupted_CF1406DD45D52C8F723459A60CEFD56E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BurningGround_C:OnBlendOut_CF1406DD45D52C8F723459A60CEFD56E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BurningGround_C:OnCompleted_CF1406DD45D52C8F723459A60CEFD56E(EventTag, EventData) end
function UGA_Utility_BurningGround_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_BurningGround_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_BurningGround_C:ExecuteUbergraph_GA_Utility_BurningGround(EntryPoint) end


