---@meta

---@class UGA_Utility_Murderball_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MontageTask UAbilityTask_PlayMontageAndWait
---@field Radius double
---@field Duration double
---@field AMTask UNG_PlayMontageAndWaitForEvent
---@field TriggersBase int32
---@field HasActivated boolean
local UGA_Utility_Murderball_C = {}

function UGA_Utility_Murderball_C:GetNumberTriggers() end
---@param DamageSpec FGameplayEffectSpecHandle
function UGA_Utility_Murderball_C:GetDamageSpec(DamageSpec) end
function UGA_Utility_Murderball_C:GetDuration() end
---@param Radius double
function UGA_Utility_Murderball_C:GetRadius(Radius) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Murderball_C:EventReceived_709A23B9443F4D4E94033B83C6D7EDC8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Murderball_C:OnCancelled_709A23B9443F4D4E94033B83C6D7EDC8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Murderball_C:OnInterrupted_709A23B9443F4D4E94033B83C6D7EDC8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Murderball_C:OnBlendOut_709A23B9443F4D4E94033B83C6D7EDC8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Murderball_C:OnCompleted_709A23B9443F4D4E94033B83C6D7EDC8(EventTag, EventData) end
function UGA_Utility_Murderball_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Murderball_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Murderball_C:ExecuteUbergraph_GA_Utility_Murderball(EntryPoint) end


