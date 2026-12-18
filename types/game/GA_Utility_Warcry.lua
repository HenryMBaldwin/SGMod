---@meta

---@class UGA_Utility_Warcry_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field MontageTaskOLD UAbilityTask_PlayMontageAndWait
---@field BuffRadius float
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field EffectScaling double
---@field HasActivated boolean
local UGA_Utility_Warcry_C = {}

---@param DamageIn double
---@param AttackSpeedIn double
---@param DamageOut double
---@param AttackSpeedOut double
function UGA_Utility_Warcry_C:ApplyEffectScaling(DamageIn, AttackSpeedIn, DamageOut, AttackSpeedOut) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Warcry_C:EventReceived_DE2E2732423A983C72165FAA9F5E6C25(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Warcry_C:OnCancelled_DE2E2732423A983C72165FAA9F5E6C25(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Warcry_C:OnInterrupted_DE2E2732423A983C72165FAA9F5E6C25(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Warcry_C:OnBlendOut_DE2E2732423A983C72165FAA9F5E6C25(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Warcry_C:OnCompleted_DE2E2732423A983C72165FAA9F5E6C25(EventTag, EventData) end
function UGA_Utility_Warcry_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Warcry_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Warcry_C:ExecuteUbergraph_GA_Utility_Warcry(EntryPoint) end


