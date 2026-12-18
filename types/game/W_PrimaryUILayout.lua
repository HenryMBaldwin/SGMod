---@meta

---@class UW_PrimaryUILayout_C : UNG_PrimaryUILayout
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Modal_Stack UCommonActivatableWidgetStack
---@field Menu_Stack UCommonActivatableWidgetStack
---@field GameModal_Queue UCommonActivatableWidgetQueue
---@field GameMenu_Stack UCommonActivatableWidgetStack
---@field GameEscape UCommonActivatableWidgetStack
---@field Game_Stack UCommonActivatableWidgetStack
local UW_PrimaryUILayout_C = {}

function UW_PrimaryUILayout_C:OnInitialized() end
---@param EntryPoint int32
function UW_PrimaryUILayout_C:ExecuteUbergraph_W_PrimaryUILayout(EntryPoint) end


