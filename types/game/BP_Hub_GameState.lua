---@meta

---@class ABP_Hub_GameState_C : ANG_Hub_GameState
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
local ABP_Hub_GameState_C = {}

---@param OutReason FString
function ABP_Hub_GameState_C:ShouldShowLoadingScreen(OutReason) end
function ABP_Hub_GameState_C:ReceiveBeginPlay() end
---@param Visible boolean
function ABP_Hub_GameState_C:LoadingScreenVisibilityChanged(Visible) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Hub_GameState_C:ReceiveEndPlay(EndPlayReason) end
---@param EntryPoint int32
function ABP_Hub_GameState_C:ExecuteUbergraph_BP_Hub_GameState(EntryPoint) end


