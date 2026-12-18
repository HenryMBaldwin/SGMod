---@meta

---@class UW_Downed_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ReviveBar UProgressBar
---@field Revive UCommonRichTextBlock
---@field ProgressBar UImage
---@field Image_43 UImage
---@field Icon UImage
---@field GiveUpBar UProgressBar
---@field GiveUp UCommonRichTextBlock
---@field ShowSelfRevive boolean
---@field ShowGiveUp boolean
---@field CurrentReviveTime double
---@field ReviveDuration double
---@field ShowSelfReviveTimer boolean
---@field CurrentGiveUpTime double
---@field ShowGiveUpTimer boolean
---@field GiveUpDuration double
---@field DownedDuration double
---@field CurrentDownedTime double
local UW_Downed_C = {}

function UW_Downed_C:BP_GetDesiredFocusTarget() end
---@param Show boolean
---@param Duration double
function UW_Downed_C:ToggleReviveTimer(Show, Duration) end
---@param Duration double
function UW_Downed_C:Init(Duration) end
---@param Show boolean
---@param Duration double
function UW_Downed_C:ToggleGiveUpTimer(Show, Duration) end
---@param Show boolean
function UW_Downed_C:ToggleGiveUp(Show) end
---@param Show boolean
function UW_Downed_C:ToggleSelfRevive(Show) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_Downed_C:Tick(MyGeometry, InDeltaTime) end
---@param EntryPoint int32
function UW_Downed_C:ExecuteUbergraph_W_Downed(EntryPoint) end


