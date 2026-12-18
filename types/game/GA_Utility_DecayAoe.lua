---@meta

---@class UGA_Utility_DecayAoe_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MontageTask UAbilityTask_PlayMontageAndWait
---@field Radius double
---@field Duration double
---@field AMTask UNG_PlayMontageAndWaitForEvent
---@field RotCounter int32
---@field RotInterval int32
---@field HasActivated boolean
local UGA_Utility_DecayAoe_C = {}

---@param EffectSpecHandle FGameplayEffectSpecHandle
function UGA_Utility_DecayAoe_C:ApplyEffects(EffectSpecHandle) end
function UGA_Utility_DecayAoe_C:GetDuration() end
---@param Radius double
function UGA_Utility_DecayAoe_C:GetRadius(Radius) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DecayAoe_C:EventReceived_EA9E2E804F4E00410F8F799B24A9B789(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DecayAoe_C:OnCancelled_EA9E2E804F4E00410F8F799B24A9B789(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DecayAoe_C:OnInterrupted_EA9E2E804F4E00410F8F799B24A9B789(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DecayAoe_C:OnBlendOut_EA9E2E804F4E00410F8F799B24A9B789(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DecayAoe_C:OnCompleted_EA9E2E804F4E00410F8F799B24A9B789(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_Utility_DecayAoe_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_DecayAoe_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Utility_DecayAoe_C:ExecuteUbergraph_GA_Utility_DecayAoe(EntryPoint) end


