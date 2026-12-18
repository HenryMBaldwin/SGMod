---@meta

---@class UGA_Blessing_RelicUseBlightBlob_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DmgTags FGameplayTagContainer
local UGA_Blessing_RelicUseBlightBlob_C = {}

---@param Pawn APawn
---@param ProjectileRotation FRotator
---@param DistanceToTarget double
function UGA_Blessing_RelicUseBlightBlob_C:GetProjectileVariables(Pawn, ProjectileRotation, DistanceToTarget) end
---@param FaithToBlightScalar double
---@param FlatFatigueDamage double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param RegisterAsHit boolean
function UGA_Blessing_RelicUseBlightBlob_C:DealDamage(FaithToBlightScalar, FlatFatigueDamage, TargetData, DamageTags, RegisterAsHit) end
---@param EventData FGameplayEventData
function UGA_Blessing_RelicUseBlightBlob_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_RelicUseBlightBlob_C:ExecuteUbergraph_GA_Blessing_RelicUseBlightBlob(EntryPoint) end


