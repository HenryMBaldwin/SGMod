---@meta

---@class UGA_Seed_ExplosiveFinish_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageCurve UCurveFloat
---@field TargetInfo TArray<FStruct_Seed_ExplosiveFinish_TargetStacks>
---@field Target AActor
local UGA_Seed_ExplosiveFinish_C = {}

---@param Index int32
function UGA_Seed_ExplosiveFinish_C:ApplyStack(Index) end
---@param Target AActor
---@param TargetExists boolean
---@param Index int32
function UGA_Seed_ExplosiveFinish_C:TargetAlreadyExists(Target, TargetExists, Index) end
---@param EffectTags FGameplayTagContainer
---@param Index int32
function UGA_Seed_ExplosiveFinish_C:TriggerStacksOnTarget(EffectTags, Index) end
---@param EventData FGameplayEventData
function UGA_Seed_ExplosiveFinish_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_ExplosiveFinish_C:ExecuteUbergraph_GA_Seed_ExplosiveFinish(EntryPoint) end


