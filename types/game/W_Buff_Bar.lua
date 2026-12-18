---@meta

---@class UW_Buff_Bar_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BuffListView UCommonListView
---@field InitTimerHandle FTimerHandle
local UW_Buff_Bar_C = {}

function UW_Buff_Bar_C:Init() end
---@param Effect UGameplayEffect
function UW_Buff_Bar_C:OnBuffAdded(Effect) end
---@param Effect UGameplayEffect
function UW_Buff_Bar_C:OnBuffRemoved(Effect) end
function UW_Buff_Bar_C:Construct() end
function UW_Buff_Bar_C:Destruct() end
---@param EntryPoint int32
function UW_Buff_Bar_C:ExecuteUbergraph_W_Buff_Bar(EntryPoint) end


