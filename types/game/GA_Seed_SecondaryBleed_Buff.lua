---@meta

---@class UGA_Seed_SecondaryBleed_Buff_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ProcChance double
---@field ['Number Successes'] int32
local UGA_Seed_SecondaryBleed_Buff_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_SecondaryBleed_Buff_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_SecondaryBleed_Buff_C:ExecuteUbergraph_GA_Seed_SecondaryBleed_Buff(EntryPoint) end


