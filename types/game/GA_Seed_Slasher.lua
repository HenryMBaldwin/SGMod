---@meta

---@class UGA_Seed_Slasher_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DelayTask UGameplayTask_WaitDelay
local UGA_Seed_Slasher_C = {}

---@param Character APawn
---@param ProjectileRotation FRotator
function UGA_Seed_Slasher_C:GetProjectileRotation(Character, ProjectileRotation) end
---@param DamageType FGameplayTag
---@param TargetData FGameplayAbilityTargetDataHandle
---@param AbilityType Enum_AbilityType::Type
function UGA_Seed_Slasher_C:ProjectileHit(DamageType, TargetData, AbilityType) end
---@param DamageType FGameplayTag
---@param BlightDamage double
---@param FireDamage float
---@param SanguineDamage double
function UGA_Seed_Slasher_C:GetDamageScaling(DamageType, BlightDamage, FireDamage, SanguineDamage) end
---@param TagContainer FGameplayTagContainer
---@param AbilityType Enum_AbilityType::Type
function UGA_Seed_Slasher_C:GetAbilityType(TagContainer, AbilityType) end
function UGA_Seed_Slasher_C:OnFinish_2E3D95004FBCAF59663F34B5411A135D() end
---@param EventData FGameplayEventData
function UGA_Seed_Slasher_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Seed_Slasher_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_Slasher_C:ExecuteUbergraph_GA_Seed_Slasher(EntryPoint) end


