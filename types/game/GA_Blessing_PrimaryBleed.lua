---@meta

---@class UGA_Blessing_PrimaryBleed_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ProcChance double
---@field Stacks int32
local UGA_Blessing_PrimaryBleed_C = {}

---@param EventData FGameplayEventData
function UGA_Blessing_PrimaryBleed_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_PrimaryBleed_C:ExecuteUbergraph_GA_Blessing_PrimaryBleed(EntryPoint) end


