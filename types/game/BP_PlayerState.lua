---@meta

---@class ABP_PlayerState_C : ANG_PlayerState
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
local ABP_PlayerState_C = {}

function ABP_PlayerState_C:ReceiveBeginPlay() end
---@param OldLevelUps int32
---@param NewLevelUps int32
function ABP_PlayerState_C:LevelUpsChanged_Event(OldLevelUps, NewLevelUps) end
function ABP_PlayerState_C:ReceiveDestroyed() end
---@param EntryPoint int32
function ABP_PlayerState_C:ExecuteUbergraph_BP_PlayerState(EntryPoint) end


