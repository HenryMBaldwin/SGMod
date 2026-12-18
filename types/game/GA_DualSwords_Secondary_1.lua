---@meta

---@class UGA_DualSwords_Secondary_1_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field TargetList TArray<AActor>
---@field Montage UAnimMontage
---@field Montage_Long UAnimMontage
local UGA_DualSwords_Secondary_1_C = {}

function UGA_DualSwords_Secondary_1_C:ExecuteLandAoe() end
---@param EventData FGameplayEventData
function UGA_DualSwords_Secondary_1_C:ApplyOnHitEffects(EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Secondary_1_C:EventReceived_9C795953496B5FD56610A6A0CA7835EB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Secondary_1_C:OnCancelled_9C795953496B5FD56610A6A0CA7835EB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Secondary_1_C:OnInterrupted_9C795953496B5FD56610A6A0CA7835EB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Secondary_1_C:OnBlendOut_9C795953496B5FD56610A6A0CA7835EB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Secondary_1_C:OnCompleted_9C795953496B5FD56610A6A0CA7835EB(EventTag, EventData) end
function UGA_DualSwords_Secondary_1_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_DualSwords_Secondary_1_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_DualSwords_Secondary_1_C:ExecuteUbergraph_GA_DualSwords_Secondary_1(EntryPoint) end


