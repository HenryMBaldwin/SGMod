---@meta

---@class UW_GroupList_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ListView UListView
---@field CanvasPanel_37 UCanvasPanel
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local UW_GroupList_C = {}

function UW_GroupList_C:UpdateSize() end
---@param PlayerState ANG_PlayerState
function UW_GroupList_C:OnPlayerStateReady_AA6DEEFF4573ED5CF461BE9B486D2DD2(PlayerState) end
function UW_GroupList_C:Destruct() end
function UW_GroupList_C:Construct() end
---@param PlayerStates TArray<ANG_PlayerState>
function UW_GroupList_C:SetPlayerList(PlayerStates) end
---@param Player ANG_PlayerState
function UW_GroupList_C:OnPlayerAdded_Event(Player) end
---@param EntryPoint int32
function UW_GroupList_C:ExecuteUbergraph_W_GroupList(EntryPoint) end


