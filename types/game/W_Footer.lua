---@meta

---@class UW_Footer_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ListView UCommonListView
---@field Image_39 UImage
---@field Entries TArray<FStruct_Footer_Entry>
local UW_Footer_C = {}

---@param IsDesignTime boolean
function UW_Footer_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_Footer_C:ExecuteUbergraph_W_Footer(EntryPoint) end


