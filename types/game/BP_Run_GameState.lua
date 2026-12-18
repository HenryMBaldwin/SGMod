---@meta

---@class ABP_Run_GameState_C : ANG_Run_GameState
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field PlayersReadyMap TSet<APlayerState>
local ABP_Run_GameState_C = {}

---@param OldRunInfo FNG_RunInfo
---@param NewRunInfo FNG_RunInfo
function ABP_Run_GameState_C:K2_HandleRunInfoChanged(OldRunInfo, NewRunInfo) end
---@param EntryPoint int32
function ABP_Run_GameState_C:ExecuteUbergraph_BP_Run_GameState(EntryPoint) end


