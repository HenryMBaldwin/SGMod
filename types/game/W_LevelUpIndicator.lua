---@meta

---@class UW_LevelUpIndicator_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field GlowEffect UImage
---@field Pulse UWidgetAnimation
---@field PlayerState ANG_PlayerState
local UW_LevelUpIndicator_C = {}

---@param PlayerState ANG_PlayerState
function UW_LevelUpIndicator_C:OnPlayerStateReady_5D397E824E39DB22ED6EBABB1D3EB4CD(PlayerState) end
function UW_LevelUpIndicator_C:Construct() end
---@param OldLevelUps int32
---@param NewLevelUps int32
function UW_LevelUpIndicator_C:LevelUpsChanged_Event(OldLevelUps, NewLevelUps) end
function UW_LevelUpIndicator_C:Destruct() end
function UW_LevelUpIndicator_C:Hide() end
function UW_LevelUpIndicator_C:Show() end
---@param EntryPoint int32
function UW_LevelUpIndicator_C:ExecuteUbergraph_W_LevelUpIndicator(EntryPoint) end


