---@meta

---@class UGA_Enemy_FatigueGained_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Enemy_FatigueGained_C = {}

---@param EventData FGameplayEventData
function UGA_Enemy_FatigueGained_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Enemy_FatigueGained_C:ExecuteUbergraph_GA_Enemy_FatigueGained(EntryPoint) end


