---@meta

---@class UGA_Blessing_SoulConversionOrbs_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Orbs TArray<FActiveGameplayEffectHandle>
local UGA_Blessing_SoulConversionOrbs_C = {}

---@param EventData FGameplayEventData
function UGA_Blessing_SoulConversionOrbs_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_SoulConversionOrbs_C:ExecuteUbergraph_GA_Blessing_SoulConversionOrbs(EntryPoint) end


