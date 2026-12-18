---@meta

---@class UGA_Utility_Stoneform_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TimerHandle FTimerHandle
---@field GE_Handle FActiveGameplayEffectHandle
---@field ContiniousEnergyCost float
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field WaitHitEventTask UNG_WaitForGameplayEvent
---@field Curve_ContinousEnergyCost UCurveFloat
local UGA_Utility_Stoneform_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Stoneform_C:EventReceived_F44120A04352DFA573CB589A603B4979(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_Stoneform_C:OnRelease_6338F901463EF098EEE080B4C8358B58(TimeHeld) end
function UGA_Utility_Stoneform_C:K2_ActivateAbility() end
function UGA_Utility_Stoneform_C:Event_ContiniousEnergyCost() end
---@param bWasCancelled boolean
function UGA_Utility_Stoneform_C:K2_OnEndAbility(bWasCancelled) end
---@param Numeric int32
function UGA_Utility_Stoneform_C:ReplicateNumeric(Numeric) end
---@param EntryPoint int32
function UGA_Utility_Stoneform_C:ExecuteUbergraph_GA_Utility_Stoneform(EntryPoint) end


