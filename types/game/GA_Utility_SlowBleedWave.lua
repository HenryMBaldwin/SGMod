---@meta

---@class UGA_Utility_SlowBleedWave_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field HasActivated boolean
local UGA_Utility_SlowBleedWave_C = {}

---@param Stat int32
---@param Modified double
function UGA_Utility_SlowBleedWave_C:ScaleStat(Stat, Modified) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SlowBleedWave_C:EventReceived_3490B4A2477A8D55B2EF9FA71D970473(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SlowBleedWave_C:OnCancelled_3490B4A2477A8D55B2EF9FA71D970473(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SlowBleedWave_C:OnInterrupted_3490B4A2477A8D55B2EF9FA71D970473(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SlowBleedWave_C:OnBlendOut_3490B4A2477A8D55B2EF9FA71D970473(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SlowBleedWave_C:OnCompleted_3490B4A2477A8D55B2EF9FA71D970473(EventTag, EventData) end
function UGA_Utility_SlowBleedWave_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_SlowBleedWave_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_SlowBleedWave_C:ExecuteUbergraph_GA_Utility_SlowBleedWave(EntryPoint) end


