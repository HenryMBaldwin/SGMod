---@meta

---@class UGA_Player_HealthRecoup_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field RecoupValue double
---@field HitDamageRecoupMultiplier double
---@field TriggeringAbilityTags FGameplayTagContainer
local UGA_Player_HealthRecoup_C = {}

---@param EventData FGameplayEventData
function UGA_Player_HealthRecoup_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_HealthRecoup_C:ExecuteUbergraph_GA_Player_HealthRecoup(EntryPoint) end


