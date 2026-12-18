---@meta

---@class UGA_Blessing_SanguineSwords_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Damage Tags'] FGameplayTagContainer
---@field SpawnCount int32
---@field SpawnCount_Max int32
local UGA_Blessing_SanguineSwords_C = {}

---@param Character ANG_Character
---@param Damage_Tags FGameplayTagContainer
---@param PhysicalDamage double
---@param SanguineDamage double
function UGA_Blessing_SanguineSwords_C:GetSwordDamage(Character, Damage_Tags, PhysicalDamage, SanguineDamage) end
---@param EventData FGameplayEventData
function UGA_Blessing_SanguineSwords_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_SanguineSwords_C:ExecuteUbergraph_GA_Blessing_SanguineSwords(EntryPoint) end


