---@meta

---@class UGA_Seed_Aoe_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ConeRange float
---@field ConeAngle float
---@field ProcChance double
local UGA_Seed_Aoe_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_Aoe_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_Aoe_C:ExecuteUbergraph_GA_Seed_Aoe(EntryPoint) end


