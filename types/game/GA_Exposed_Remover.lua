---@meta

---@class UGA_Exposed_Remover_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Delay UAbilityTask_WaitDelay
local UGA_Exposed_Remover_C = {}

---@param EventData FGameplayEventData
function UGA_Exposed_Remover_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Exposed_Remover_C:ExecuteUbergraph_GA_Exposed_Remover(EntryPoint) end


