---@meta

---@class UGA_Seed_SecondaryDoomAoe_Trigger_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Radius float
---@field Delay UAbilityTask_WaitDelay
local UGA_Seed_SecondaryDoomAoe_Trigger_C = {}

function UGA_Seed_SecondaryDoomAoe_Trigger_C:OnFinish_06419D51463A8E5D9248CE8F900B666C() end
function UGA_Seed_SecondaryDoomAoe_Trigger_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Seed_SecondaryDoomAoe_Trigger_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_SecondaryDoomAoe_Trigger_C:ExecuteUbergraph_GA_Seed_SecondaryDoomAoe_Trigger(EntryPoint) end


