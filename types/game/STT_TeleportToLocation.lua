---@meta

---@class USTT_TeleportToLocation_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field Location FVector
local USTT_TeleportToLocation_C = {}

---@param Transition FStateTreeTransitionResult
function USTT_TeleportToLocation_C:ReceiveLatentEnterState(Transition) end
---@param EntryPoint int32
function USTT_TeleportToLocation_C:ExecuteUbergraph_STT_TeleportToLocation(EntryPoint) end


