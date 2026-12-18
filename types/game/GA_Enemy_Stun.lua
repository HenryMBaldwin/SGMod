---@meta

---@class UGA_Enemy_Stun_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TagRemovedTask UAbilityTask_WaitGameplayTagRemoved
local UGA_Enemy_Stun_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Enemy_Stun_C:EventReceived_AA7254D6403491039C7E71AD28441528(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Enemy_Stun_C:OnCancelled_AA7254D6403491039C7E71AD28441528(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Enemy_Stun_C:OnInterrupted_AA7254D6403491039C7E71AD28441528(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Enemy_Stun_C:OnBlendOut_AA7254D6403491039C7E71AD28441528(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Enemy_Stun_C:OnCompleted_AA7254D6403491039C7E71AD28441528(EventTag, EventData) end
function UGA_Enemy_Stun_C:Removed_FAB5A5AF42E1227FE4523889DCDFBBB3() end
---@param EventData FGameplayEventData
function UGA_Enemy_Stun_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Enemy_Stun_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Enemy_Stun_C:ExecuteUbergraph_GA_Enemy_Stun(EntryPoint) end


