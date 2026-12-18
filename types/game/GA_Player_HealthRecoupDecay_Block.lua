---@meta

---@class UGA_Player_HealthRecoupDecay_Block_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Duration double
---@field WasHitDuration double
---@field OnHitDuration double
local UGA_Player_HealthRecoupDecay_Block_C = {}

---@param EventData FGameplayEventData
function UGA_Player_HealthRecoupDecay_Block_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_HealthRecoupDecay_Block_C:ExecuteUbergraph_GA_Player_HealthRecoupDecay_Block(EntryPoint) end


