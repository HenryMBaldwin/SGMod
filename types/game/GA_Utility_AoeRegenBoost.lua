---@meta

---@class UGA_Utility_AoeRegenBoost_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field MontageTaskOLD UAbilityTask_PlayMontageAndWait
---@field BuffRadius float
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field AbilityLevelMultiplier int32
---@field HasActivated boolean
local UGA_Utility_AoeRegenBoost_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeRegenBoost_C:EventReceived_3BE94B664AA76CC564E3CD90B7292AAB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeRegenBoost_C:OnCancelled_3BE94B664AA76CC564E3CD90B7292AAB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeRegenBoost_C:OnInterrupted_3BE94B664AA76CC564E3CD90B7292AAB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeRegenBoost_C:OnBlendOut_3BE94B664AA76CC564E3CD90B7292AAB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeRegenBoost_C:OnCompleted_3BE94B664AA76CC564E3CD90B7292AAB(EventTag, EventData) end
function UGA_Utility_AoeRegenBoost_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_AoeRegenBoost_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_AoeRegenBoost_C:ExecuteUbergraph_GA_Utility_AoeRegenBoost(EntryPoint) end


