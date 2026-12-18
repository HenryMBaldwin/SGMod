---@meta

---@class UGA_Seed_ProcSummon_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ActorClass TSoftClassPtr<ANG_NonPlayable_Character>
---@field SummonLifetime float
---@field ProcChancePerLevel float
local UGA_Seed_ProcSummon_C = {}

---@param Loaded UClass
function UGA_Seed_ProcSummon_C:OnLoaded_C189D7B94B561B90EAB86A84CD22843A(Loaded) end
---@param EventData FGameplayEventData
function UGA_Seed_ProcSummon_C:K2_ActivateAbilityFromEvent(EventData) end
function UGA_Seed_ProcSummon_C:OnAvatarSet() end
---@param EntryPoint int32
function UGA_Seed_ProcSummon_C:ExecuteUbergraph_GA_Seed_ProcSummon(EntryPoint) end


