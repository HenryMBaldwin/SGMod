---@meta

---@class UGA_Seed_EssenceBlast_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Charge double
---@field ['Base Damage Multiplier'] float
local UGA_Seed_EssenceBlast_C = {}

---@param Avatar AActor
function UGA_Seed_EssenceBlast_C:CheckThreshold(Avatar) end
---@param EventData FGameplayEventData
function UGA_Seed_EssenceBlast_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_EssenceBlast_C:ExecuteUbergraph_GA_Seed_EssenceBlast(EntryPoint) end


