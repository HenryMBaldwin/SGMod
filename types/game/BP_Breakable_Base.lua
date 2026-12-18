---@meta

---@class ABP_Breakable_Base_C : ANG_Breakable
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BreakSound USoundBase
---@field ['Volume Multiplier'] float
---@field ['Pitch Multiplier'] float
---@field ['Start Time'] float
local ABP_Breakable_Base_C = {}

function ABP_Breakable_Base_C:K2_OnBreak() end
---@param EntryPoint int32
function ABP_Breakable_Base_C:ExecuteUbergraph_BP_Breakable_Base(EntryPoint) end


