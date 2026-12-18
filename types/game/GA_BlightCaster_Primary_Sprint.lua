---@meta

---@class UGA_BlightCaster_Primary_Sprint_C : UGA_Primary_SprintAttack_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ProjectileClass TSubclassOf<AGenericProjectile_Base_C>
---@field HitTargets TArray<AActor>
local UGA_BlightCaster_Primary_Sprint_C = {}

---@param TargetData FGameplayAbilityTargetDataHandle
---@param ValidHit boolean
---@param FilteredTargetData FGameplayAbilityTargetDataHandle
function UGA_BlightCaster_Primary_Sprint_C:CheckTargetHasBeenHit(TargetData, ValidHit, FilteredTargetData) end
function UGA_BlightCaster_Primary_Sprint_C:RegisterCommitEvent() end
---@param bWasCancelled boolean
function UGA_BlightCaster_Primary_Sprint_C:K2_OnEndAbility(bWasCancelled) end
---@param AbilityHit FNG_AbilityHit
function UGA_BlightCaster_Primary_Sprint_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_BlightCaster_Primary_Sprint_C:ExecuteUbergraph_GA_BlightCaster_Primary_Sprint(EntryPoint) end


