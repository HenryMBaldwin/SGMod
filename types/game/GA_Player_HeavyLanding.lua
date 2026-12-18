---@meta

---@class UGA_Player_HeavyLanding_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field JumpZLocation double
---@field LandZLocation double
local UGA_Player_HeavyLanding_C = {}

---@param EventData FGameplayEventData
function UGA_Player_HeavyLanding_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_HeavyLanding_C:ExecuteUbergraph_GA_Player_HeavyLanding(EntryPoint) end


