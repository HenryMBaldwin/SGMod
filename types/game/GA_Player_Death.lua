---@meta

---@class UGA_Player_Death_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DeathMontage UAnimMontage
---@field PlayerMesh USkeletalMeshComponent
---@field DissolveAlpha double
---@field DissolveTimer FTimerHandle
---@field DyingEffect FActiveGameplayEffectHandle
local UGA_Player_Death_C = {}

---@param EventData FGameplayEventData
function UGA_Player_Death_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_Death_C:ExecuteUbergraph_GA_Player_Death(EntryPoint) end


