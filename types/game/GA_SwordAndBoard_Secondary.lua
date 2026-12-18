---@meta

---@class UGA_SwordAndBoard_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field SecondaryEndMontage UAnimMontage
---@field DashMontage UAnimMontage
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field WaitEventTask UAbilityTask_WaitGameplayEvent
---@field BatteringRamActive boolean
local UGA_SwordAndBoard_Secondary_C = {}

---@param GameplayEventData FGameplayEventData
---@param Avatar AActor
---@param Success boolean
function UGA_SwordAndBoard_Secondary_C:WasHitBlocked(GameplayEventData, Avatar, Success) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:EventReceived_5ABC6B38458B6B7DA7C0E490C36CC567(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnCancelled_5ABC6B38458B6B7DA7C0E490C36CC567(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnInterrupted_5ABC6B38458B6B7DA7C0E490C36CC567(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnBlendOut_5ABC6B38458B6B7DA7C0E490C36CC567(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnCompleted_5ABC6B38458B6B7DA7C0E490C36CC567(EventTag, EventData) end
---@param TimeHeld float
function UGA_SwordAndBoard_Secondary_C:OnRelease_EA2E58FF474939CBC28EFBA6F692C180(TimeHeld) end
---@param Payload FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:EventReceived_483D574E418C52AF99E8C2A5F419E8B2(Payload) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:EventReceived_5F82BCE74F2C9315037C8982406E2C68(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnCancelled_5F82BCE74F2C9315037C8982406E2C68(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnInterrupted_5F82BCE74F2C9315037C8982406E2C68(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnBlendOut_5F82BCE74F2C9315037C8982406E2C68(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Secondary_C:OnCompleted_5F82BCE74F2C9315037C8982406E2C68(EventTag, EventData) end
function UGA_SwordAndBoard_Secondary_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_SwordAndBoard_Secondary_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_SwordAndBoard_Secondary_C:ExecuteUbergraph_GA_SwordAndBoard_Secondary(EntryPoint) end


