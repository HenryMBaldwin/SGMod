---@meta

---@class UGA_Utility_Windform_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field BuffRadius float
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field HasActivated boolean
local UGA_Utility_Windform_C = {}

---@param Duration double
---@param DamageMultiplier double
---@param Dexterity double
function UGA_Utility_Windform_C:GetBuffStats(Duration, DamageMultiplier, Dexterity) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Windform_C:EventReceived_376BA08D4DD397D7A68A67A91CD93DE3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Windform_C:OnCancelled_376BA08D4DD397D7A68A67A91CD93DE3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Windform_C:OnInterrupted_376BA08D4DD397D7A68A67A91CD93DE3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Windform_C:OnBlendOut_376BA08D4DD397D7A68A67A91CD93DE3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Windform_C:OnCompleted_376BA08D4DD397D7A68A67A91CD93DE3(EventTag, EventData) end
function UGA_Utility_Windform_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Windform_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Windform_C:ExecuteUbergraph_GA_Utility_Windform(EntryPoint) end


