---@meta

---@class UGA_Weaponmancer_Doppelganger_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HomingTarget AActor
local UGA_Weaponmancer_Doppelganger_Secondary_C = {}

---@param CharacterRef ANG_Character
---@param RotationModifier FRotator
---@param AoeUpgrade boolean
function UGA_Weaponmancer_Doppelganger_Secondary_C:SpawnProjectile(CharacterRef, RotationModifier, AoeUpgrade) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Doppelganger_Secondary_C:EventReceived_CCADE42049E1EECF625F5F8F9FE298E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Doppelganger_Secondary_C:OnCancelled_CCADE42049E1EECF625F5F8F9FE298E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Doppelganger_Secondary_C:OnInterrupted_CCADE42049E1EECF625F5F8F9FE298E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Doppelganger_Secondary_C:OnBlendOut_CCADE42049E1EECF625F5F8F9FE298E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Doppelganger_Secondary_C:OnCompleted_CCADE42049E1EECF625F5F8F9FE298E1(EventTag, EventData) end
function UGA_Weaponmancer_Doppelganger_Secondary_C:K2_ActivateAbility() end
---@param AbilityHit FNG_AbilityHit
function UGA_Weaponmancer_Doppelganger_Secondary_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Weaponmancer_Doppelganger_Secondary_C:ExecuteUbergraph_GA_Weaponmancer_Doppelganger_Secondary(EntryPoint) end


