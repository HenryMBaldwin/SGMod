---@meta

---@class UGA_Utility_BleedDash_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field ParticleSystem UNiagaraComponent
---@field Collider ANG_PooledFieldSystemActor
---@field HasActivated boolean
local UGA_Utility_BleedDash_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BleedDash_C:EventReceived_A405122745940A0DB8793B844CCF94F6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BleedDash_C:OnCancelled_A405122745940A0DB8793B844CCF94F6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BleedDash_C:OnInterrupted_A405122745940A0DB8793B844CCF94F6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BleedDash_C:OnBlendOut_A405122745940A0DB8793B844CCF94F6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_BleedDash_C:OnCompleted_A405122745940A0DB8793B844CCF94F6(EventTag, EventData) end
function UGA_Utility_BleedDash_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_BleedDash_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_BleedDash_C:ExecuteUbergraph_GA_Utility_BleedDash(EntryPoint) end


