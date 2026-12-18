---@meta

---@class UGA_MalvosToothpick_Special_2_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Async Task'] UNG_PlayMontageAndWaitForEvent
---@field MaxDamageMult double
---@field Montage UAnimMontage
---@field ChannelEnergyCost float
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field HasTriggered boolean
---@field BiteHandle FTimerHandle
---@field BiteRadius float
---@field BiteInterval float
---@field TargetsArray TArray<FHitResult>
---@field MovementSlow FActiveGameplayEffectHandle
local UGA_MalvosToothpick_Special_2_C = {}

function UGA_MalvosToothpick_Special_2_C:PruneTargetArray() end
---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_MalvosToothpick_Special_2_C:DealBiteDamage(TargetData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MalvosToothpick_Special_2_C:EventReceived_55E6781B494E514B45AAC4A19580E1AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MalvosToothpick_Special_2_C:OnCancelled_55E6781B494E514B45AAC4A19580E1AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MalvosToothpick_Special_2_C:OnInterrupted_55E6781B494E514B45AAC4A19580E1AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MalvosToothpick_Special_2_C:OnBlendOut_55E6781B494E514B45AAC4A19580E1AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MalvosToothpick_Special_2_C:OnCompleted_55E6781B494E514B45AAC4A19580E1AA(EventTag, EventData) end
---@param TimeHeld float
function UGA_MalvosToothpick_Special_2_C:OnRelease_191B27B1401917C1DDE516BBE024F172(TimeHeld) end
function UGA_MalvosToothpick_Special_2_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_MalvosToothpick_Special_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_MalvosToothpick_Special_2_C:TriggerBite() end
---@param EntryPoint int32
function UGA_MalvosToothpick_Special_2_C:ExecuteUbergraph_GA_MalvosToothpick_Special_2(EntryPoint) end


