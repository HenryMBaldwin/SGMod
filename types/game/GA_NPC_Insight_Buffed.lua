---@meta

---@class UGA_NPC_Insight_Buffed_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnLocation FVector
---@field Insight ABP_SeedChoice_UpgradeSeed_C
local UGA_NPC_Insight_Buffed_C = {}

---@param EventData FGameplayEventData
function UGA_NPC_Insight_Buffed_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_NPC_Insight_Buffed_C:ExecuteUbergraph_GA_NPC_Insight_Buffed(EntryPoint) end


