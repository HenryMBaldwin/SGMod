---@meta

---@class UGA_Primary_SprintAttack_Base_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field AttackMontage UAnimMontage
---@field MontagePlayRate float
---@field DamageTags FGameplayTagContainer
local UGA_Primary_SprintAttack_Base_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_SprintAttack_Base_C:EventReceived_217678D8430EA5A26EA92EB2FB7CFEB6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_SprintAttack_Base_C:OnCancelled_217678D8430EA5A26EA92EB2FB7CFEB6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_SprintAttack_Base_C:OnInterrupted_217678D8430EA5A26EA92EB2FB7CFEB6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_SprintAttack_Base_C:OnBlendOut_217678D8430EA5A26EA92EB2FB7CFEB6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_SprintAttack_Base_C:OnCompleted_217678D8430EA5A26EA92EB2FB7CFEB6(EventTag, EventData) end
function UGA_Primary_SprintAttack_Base_C:K2_ActivateAbility() end
function UGA_Primary_SprintAttack_Base_C:RegisterCommitEvent() end
---@param AbilityHit FNG_AbilityHit
function UGA_Primary_SprintAttack_Base_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Primary_SprintAttack_Base_C:ExecuteUbergraph_GA_Primary_SprintAttack_Base(EntryPoint) end


