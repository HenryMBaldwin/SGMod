---@meta

---@class UGA_Player_BlockEnergy_OnEndAbility_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultDuration double
local UGA_Player_BlockEnergy_OnEndAbility_C = {}

---@param Duration double
function UGA_Player_BlockEnergy_OnEndAbility_C:GetEffectDuration(Duration) end
---@param EventData FGameplayEventData
function UGA_Player_BlockEnergy_OnEndAbility_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_BlockEnergy_OnEndAbility_C:ExecuteUbergraph_GA_Player_BlockEnergy_OnEndAbility(EntryPoint) end


