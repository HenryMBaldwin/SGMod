---@meta

---@class UGA_Seed_BlockHealOverTime_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DurationCurve UCurveFloat
---@field DelayTask UGameplayTask_WaitDelay
local UGA_Seed_BlockHealOverTime_C = {}

function UGA_Seed_BlockHealOverTime_C:OnFinish_7C762D6E4379DF72AC639096B37405F1() end
---@param bWasCancelled boolean
function UGA_Seed_BlockHealOverTime_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Seed_BlockHealOverTime_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BlockHealOverTime_C:ExecuteUbergraph_GA_Seed_BlockHealOverTime(EntryPoint) end


