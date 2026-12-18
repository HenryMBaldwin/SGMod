---@meta

---@class UGA_Seed_CoMorbidity_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Number Successes'] int32
local UGA_Seed_CoMorbidity_C = {}

---@param Target TScriptInterface<ING_AbilitySystemInterface>
---@param HasRot boolean
function UGA_Seed_CoMorbidity_C:HasRotFromPlayerAlready(Target, HasRot) end
---@param EventData FGameplayEventData
function UGA_Seed_CoMorbidity_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_CoMorbidity_C:ExecuteUbergraph_GA_Seed_CoMorbidity(EntryPoint) end


