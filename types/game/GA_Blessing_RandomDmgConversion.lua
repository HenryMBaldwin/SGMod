---@meta

---@class UGA_Blessing_RandomDmgConversion_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field GEHandle FActiveGameplayEffectHandle
---@field Rollan int32
local UGA_Blessing_RandomDmgConversion_C = {}

---@param EventData FGameplayEventData
function UGA_Blessing_RandomDmgConversion_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_RandomDmgConversion_C:ExecuteUbergraph_GA_Blessing_RandomDmgConversion(EntryPoint) end


