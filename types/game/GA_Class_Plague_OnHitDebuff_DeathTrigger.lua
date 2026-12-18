---@meta

---@class UGA_Class_Plague_OnHitDebuff_DeathTrigger_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SetByCallerTags TArray<FGameplayTag>
---@field NewVar FGameplayEffectSpecHandle
---@field Spec FGameplayEffectSpecHandle
local UGA_Class_Plague_OnHitDebuff_DeathTrigger_C = {}

---@param Actor AActor
---@param Target UAbilitySystemComponent
function UGA_Class_Plague_OnHitDebuff_DeathTrigger_C:ApplyStat(Actor, Target) end
---@param StatToBuff FGameplayTag
function UGA_Class_Plague_OnHitDebuff_DeathTrigger_C:GetRandomStat(StatToBuff) end
---@param EventData FGameplayEventData
function UGA_Class_Plague_OnHitDebuff_DeathTrigger_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Class_Plague_OnHitDebuff_DeathTrigger_C:ExecuteUbergraph_GA_Class_Plague_OnHitDebuff_DeathTrigger(EntryPoint) end


