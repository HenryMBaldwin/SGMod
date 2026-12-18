---@meta

---@class UGA_Seed_ThresholdThorns_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageThreshold double
---@field DamageCurrent double
---@field DamageAddPerBlock double
local UGA_Seed_ThresholdThorns_C = {}

function UGA_Seed_ThresholdThorns_C:GetDamageScaling() end
---@param EventData FGameplayEventData
function UGA_Seed_ThresholdThorns_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_ThresholdThorns_C:ExecuteUbergraph_GA_Seed_ThresholdThorns(EntryPoint) end


