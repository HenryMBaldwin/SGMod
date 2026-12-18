---@meta

---@class ABP_Hub_GameMode_C : ANG_Hub_GameMode
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field LevelStartIndex int32
local ABP_Hub_GameMode_C = {}

---@param LevelIndex int32
function ABP_Hub_GameMode_C:Server_SetStartLevel(LevelIndex) end
---@param EntryPoint int32
function ABP_Hub_GameMode_C:ExecuteUbergraph_BP_Hub_GameMode(EntryPoint) end


