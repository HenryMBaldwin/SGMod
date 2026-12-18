---@meta

---@class USTT_KillCharacter_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field CountAsDeath boolean
local USTT_KillCharacter_C = {}

---@param Transition FStateTreeTransitionResult
function USTT_KillCharacter_C:ReceiveLatentEnterState(Transition) end
---@param EntryPoint int32
function USTT_KillCharacter_C:ExecuteUbergraph_STT_KillCharacter(EntryPoint) end


