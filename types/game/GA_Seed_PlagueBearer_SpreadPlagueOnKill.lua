---@meta

---@class UGA_Seed_PlagueBearer_SpreadPlagueOnKill_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Radius float
local UGA_Seed_PlagueBearer_SpreadPlagueOnKill_C = {}

---@param Level int32
function UGA_Seed_PlagueBearer_SpreadPlagueOnKill_C:SpreadBlight(Level) end
---@param EventData FGameplayEventData
function UGA_Seed_PlagueBearer_SpreadPlagueOnKill_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_PlagueBearer_SpreadPlagueOnKill_C:ExecuteUbergraph_GA_Seed_PlagueBearer_SpreadPlagueOnKill(EntryPoint) end


