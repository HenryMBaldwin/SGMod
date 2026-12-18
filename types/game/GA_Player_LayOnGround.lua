---@meta

---@class UGA_Player_LayOnGround_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitInput UNG_AbilityTask_WaitInputAction
---@field StandingUp boolean
local UGA_Player_LayOnGround_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:EventReceived_334B6FA04C38F938AA9702B3FC930C8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnCancelled_334B6FA04C38F938AA9702B3FC930C8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnInterrupted_334B6FA04C38F938AA9702B3FC930C8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnBlendOut_334B6FA04C38F938AA9702B3FC930C8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnCompleted_334B6FA04C38F938AA9702B3FC930C8F(EventTag, EventData) end
function UGA_Player_LayOnGround_C:OnTrigger_63254F3E4ADDB8C6F4A7648B7FC20D46() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:EventReceived_B68309344451EC66D34ADD8D8624AAF7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnCancelled_B68309344451EC66D34ADD8D8624AAF7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnInterrupted_B68309344451EC66D34ADD8D8624AAF7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnBlendOut_B68309344451EC66D34ADD8D8624AAF7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_LayOnGround_C:OnCompleted_B68309344451EC66D34ADD8D8624AAF7(EventTag, EventData) end
function UGA_Player_LayOnGround_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_LayOnGround_C:K2_OnEndAbility(bWasCancelled) end
---@param Visible boolean
function UGA_Player_LayOnGround_C:LoadingScreenVisibilityChanged_Event(Visible) end
---@param EntryPoint int32
function UGA_Player_LayOnGround_C:ExecuteUbergraph_GA_Player_LayOnGround(EntryPoint) end


