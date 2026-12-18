---@meta

---@class UGA_Class_Plague_Passive_OnHitDebuff_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SetByCallerTags TArray<FGameplayTag>
local UGA_Class_Plague_Passive_OnHitDebuff_C = {}

---@param CharacterType FGameplayTag
---@param ProcChance double
---@param SourceTags FGameplayTagContainer
---@param TargetTags FGameplayTagContainer
function UGA_Class_Plague_Passive_OnHitDebuff_C:HandleProc(CharacterType, ProcChance, SourceTags, TargetTags) end
---@param EventData FGameplayEventData
function UGA_Class_Plague_Passive_OnHitDebuff_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Class_Plague_Passive_OnHitDebuff_C:ExecuteUbergraph_GA_Class_Plague_Passive_OnHitDebuff(EntryPoint) end


