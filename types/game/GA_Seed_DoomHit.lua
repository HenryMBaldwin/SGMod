---@meta

---@class UGA_Seed_DoomHit_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Seed_DoomHit_C = {}

---@param Target AActor
UGA_Seed_DoomHit_C['Get Damage Scaling'] = function(self, Target) end
---@param EventData FGameplayEventData
function UGA_Seed_DoomHit_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_DoomHit_C:ExecuteUbergraph_GA_Seed_DoomHit(EntryPoint) end


