---@meta

---@class UGA_Blessing_SummonDamage_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Blessing_SummonDamage_C = {}

---@param Enemy ANG_NonPlayable_Character
function UGA_Blessing_SummonDamage_C:DidNotSpawn_70399E074112CE8F868DEDB29F98F559(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Blessing_SummonDamage_C:Success_70399E074112CE8F868DEDB29F98F559(Enemy) end
---@param EventData FGameplayEventData
function UGA_Blessing_SummonDamage_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_SummonDamage_C:ExecuteUbergraph_GA_Blessing_SummonDamage(EntryPoint) end


