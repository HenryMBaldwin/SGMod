---@meta

---@class UGA_OneHandedSword_Special_4_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Async Task'] UNG_PlayMontageAndWaitForEvent
---@field ConeHalfAngle float
---@field ConeLength float
---@field BlastDuration float
---@field AoeDirection FVector
---@field HitActors TArray<AActor>
---@field DelayTask UGameplayTask_WaitDelay
---@field Montage UAnimMontage
local UGA_OneHandedSword_Special_4_C = {}

---@param Avatar ANG_Character
function UGA_OneHandedSword_Special_4_C:GetDirection(Avatar) end
function UGA_OneHandedSword_Special_4_C:GetDebuffLevel() end
---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_OneHandedSword_Special_4_C:ApplyBleedEruption(TargetData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_4_C:EventReceived_7ED2BC5E49B4BB32B70C678C176332A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_4_C:OnCancelled_7ED2BC5E49B4BB32B70C678C176332A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_4_C:OnInterrupted_7ED2BC5E49B4BB32B70C678C176332A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_4_C:OnBlendOut_7ED2BC5E49B4BB32B70C678C176332A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_4_C:OnCompleted_7ED2BC5E49B4BB32B70C678C176332A4(EventTag, EventData) end
function UGA_OneHandedSword_Special_4_C:OnFinish_EA7463FD48847FDAB26BDA8CEE4BDF43() end
---@param bWasCancelled boolean
function UGA_OneHandedSword_Special_4_C:K2_OnEndAbility(bWasCancelled) end
function UGA_OneHandedSword_Special_4_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_OneHandedSword_Special_4_C:ExecuteUbergraph_GA_OneHandedSword_Special_4(EntryPoint) end


