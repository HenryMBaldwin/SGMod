---@meta

---@class UGA_Seed_Extra_Blight_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseProcChance double
---@field ProcChancePerLevel double
---@field Successes int32
---@field RequiredSourceTags FGameplayTagRequirements
local UGA_Seed_Extra_Blight_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_Extra_Blight_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_Extra_Blight_C:ExecuteUbergraph_GA_Seed_Extra_Blight(EntryPoint) end


