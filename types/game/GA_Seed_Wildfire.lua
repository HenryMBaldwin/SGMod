---@meta

---@class UGA_Seed_Wildfire_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpreadRadius double
---@field ViableTargets TArray<AActor>
---@field BaseProcChance double
---@field ['Number Successes'] int32
---@field SpreadRadiusPerLevel double
local UGA_Seed_Wildfire_C = {}

function UGA_Seed_Wildfire_C:GetIntScaling() end
---@param EventData FGameplayEventData
function UGA_Seed_Wildfire_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_Wildfire_C:ExecuteUbergraph_GA_Seed_Wildfire(EntryPoint) end


