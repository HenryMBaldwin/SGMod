---@meta

---@class USTT_SetCombat_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field InCombat boolean
---@field ShouldReportCompleted boolean
local USTT_SetCombat_C = {}

---@param Transition FStateTreeTransitionResult
function USTT_SetCombat_C:ReceiveLatentEnterState(Transition) end
---@param EntryPoint int32
function USTT_SetCombat_C:ExecuteUbergraph_STT_SetCombat(EntryPoint) end


