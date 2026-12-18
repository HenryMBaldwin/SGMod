---@meta

---@class UGA_Utility_ManifestAnima_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field MontageTaskOLD UAbilityTask_PlayMontageAndWait
---@field BuffRadius float
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field EffectScaling double
---@field HasActivated boolean
local UGA_Utility_ManifestAnima_C = {}

---@param DamageIn double
---@param AttackSpeedIn double
---@param DamageOut double
---@param AttackSpeedOut double
function UGA_Utility_ManifestAnima_C:ApplyEffectScaling(DamageIn, AttackSpeedIn, DamageOut, AttackSpeedOut) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ManifestAnima_C:EventReceived_820EF707436FE6A060ACEA990A0D5B01(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ManifestAnima_C:OnCancelled_820EF707436FE6A060ACEA990A0D5B01(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ManifestAnima_C:OnInterrupted_820EF707436FE6A060ACEA990A0D5B01(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ManifestAnima_C:OnBlendOut_820EF707436FE6A060ACEA990A0D5B01(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ManifestAnima_C:OnCompleted_820EF707436FE6A060ACEA990A0D5B01(EventTag, EventData) end
function UGA_Utility_ManifestAnima_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_ManifestAnima_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_ManifestAnima_C:ExecuteUbergraph_GA_Utility_ManifestAnima(EntryPoint) end


