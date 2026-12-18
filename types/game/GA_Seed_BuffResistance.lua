---@meta

---@class UGA_Seed_BuffResistance_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HasAddedPlaguePassive boolean
---@field BuffHandles TArray<FActiveGameplayEffectHandle>
local UGA_Seed_BuffResistance_C = {}

function UGA_Seed_BuffResistance_C:K2_ActivateAbility() end
function UGA_Seed_BuffResistance_C:CheckForBuffs() end
---@param EntryPoint int32
function UGA_Seed_BuffResistance_C:ExecuteUbergraph_GA_Seed_BuffResistance(EntryPoint) end


