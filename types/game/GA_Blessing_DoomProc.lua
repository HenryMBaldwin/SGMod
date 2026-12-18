---@meta

---@class UGA_Blessing_DoomProc_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ProcChance double
---@field StackedLevel int32
local UGA_Blessing_DoomProc_C = {}

---@param EventData FGameplayEventData
function UGA_Blessing_DoomProc_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_DoomProc_C:ExecuteUbergraph_GA_Blessing_DoomProc(EntryPoint) end


