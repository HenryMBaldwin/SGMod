---@meta

---@class UW_Player_FloatingName_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Name UTextBlock
---@field Player ANG_Player_Character
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field CosmeticTimer FTimerHandle
local UW_Player_FloatingName_C = {}

---@param Player ANG_Player_Character
function UW_Player_FloatingName_C:SetPlayer(Player) end
function UW_Player_FloatingName_C:Destruct() end
function UW_Player_FloatingName_C:TryGetCosmetic() end
---@param EntryPoint int32
function UW_Player_FloatingName_C:ExecuteUbergraph_W_Player_FloatingName(EntryPoint) end


