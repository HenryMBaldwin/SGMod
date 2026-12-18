---@meta

---@class UGA_Mushroom_BurningHunger_BurningApplication_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TimerHandle FTimerHandle
local UGA_Mushroom_BurningHunger_BurningApplication_C = {}

function UGA_Mushroom_BurningHunger_BurningApplication_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Mushroom_BurningHunger_BurningApplication_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Mushroom_BurningHunger_BurningApplication_C:ApplySelfBurn() end
---@param EntryPoint int32
function UGA_Mushroom_BurningHunger_BurningApplication_C:ExecuteUbergraph_GA_Mushroom_BurningHunger_BurningApplication(EntryPoint) end


