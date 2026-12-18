---@meta

---@class UGA_Seed_BloodBounty_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StatModifications TMap<FGameplayTag, int32>
---@field StatList TArray<UNG_ItemAsset>
---@field NumberOfStatsToRemove int32
---@field Spec FGameplayEffectSpecHandle
local UGA_Seed_BloodBounty_C = {}

---@param Success boolean
---@param ValidStats TArray<UNG_ItemAsset>
function UGA_Seed_BloodBounty_C:GetValidStats(Success, ValidStats) end
---@param Tag FGameplayTag
---@param Value int32
function UGA_Seed_BloodBounty_C:AddStatToMap(Tag, Value) end
---@param Key FGameplayTag
---@param Value int32
function UGA_Seed_BloodBounty_C:ModifyStat(Key, Value) end
function UGA_Seed_BloodBounty_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Seed_BloodBounty_C:ExecuteUbergraph_GA_Seed_BloodBounty(EntryPoint) end


