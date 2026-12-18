---@meta

---@class UGA_HealHot_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HealRadius float
---@field Duration double
local UGA_HealHot_C = {}

function UGA_HealHot_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_HealHot_C:ExecuteUbergraph_GA_HealHot(EntryPoint) end


