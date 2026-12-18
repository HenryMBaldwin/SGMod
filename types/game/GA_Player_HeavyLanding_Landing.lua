---@meta

---@class UGA_Player_HeavyLanding_Landing_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field JumpZLocation double
---@field LandZLocation double
local UGA_Player_HeavyLanding_Landing_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_Landing_C:EventReceived_661E6048438AB4946763B496353B924F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_Landing_C:OnCancelled_661E6048438AB4946763B496353B924F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_Landing_C:OnInterrupted_661E6048438AB4946763B496353B924F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_Landing_C:OnBlendOut_661E6048438AB4946763B496353B924F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_Landing_C:OnCompleted_661E6048438AB4946763B496353B924F(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_Player_HeavyLanding_Landing_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_Landing_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_HeavyLanding_Landing_C:ExecuteUbergraph_GA_Player_HeavyLanding_Landing(EntryPoint) end


