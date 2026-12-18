---@meta

---@class UGA_Seed_CritAoe_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Seed_CritAoe_C = {}

---@param IntBasedDamage double
function UGA_Seed_CritAoe_C:GetIntScaling(IntBasedDamage) end
---@param Targets TArray<AActor>
function UGA_Seed_CritAoe_C:DealDamage(Targets) end
---@param EventData FGameplayEventData
function UGA_Seed_CritAoe_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_CritAoe_C:ExecuteUbergraph_GA_Seed_CritAoe(EntryPoint) end


