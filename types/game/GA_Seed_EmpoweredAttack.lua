---@meta

---@class UGA_Seed_EmpoweredAttack_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field GE_Buff TSubclassOf<UGameplayEffect>
---@field CanTrigger boolean
---@field CurrentBuff FActiveGameplayEffectHandle
local UGA_Seed_EmpoweredAttack_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_EmpoweredAttack_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_EmpoweredAttack_C:ExecuteUbergraph_GA_Seed_EmpoweredAttack(EntryPoint) end


