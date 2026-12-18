---@meta

---@class USTT_SetFocus_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field NewFocus AActor
---@field ShouldReportSuccess boolean
local USTT_SetFocus_C = {}

---@param Transition FStateTreeTransitionResult
function USTT_SetFocus_C:ReceiveLatentEnterState(Transition) end
---@param DeltaTime float
function USTT_SetFocus_C:ReceiveLatentTick(DeltaTime) end
---@param EntryPoint int32
function USTT_SetFocus_C:ExecuteUbergraph_STT_SetFocus(EntryPoint) end


