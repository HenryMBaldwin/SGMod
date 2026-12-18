---@meta

---@class UGA_Seed_BlockNextHitDmg_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CurrentBuff FActiveGameplayEffectHandle
---@field DamageMultiplier float
local UGA_Seed_BlockNextHitDmg_C = {}

---@param Parry boolean
function UGA_Seed_BlockNextHitDmg_C:SetDamageMultiplier(Parry) end
---@param EventData FGameplayEventData
function UGA_Seed_BlockNextHitDmg_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BlockNextHitDmg_C:ExecuteUbergraph_GA_Seed_BlockNextHitDmg(EntryPoint) end


