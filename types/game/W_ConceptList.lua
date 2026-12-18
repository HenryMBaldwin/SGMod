---@meta

---@class UW_ConceptList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ConceptListView UCommonListView
---@field Item UNG_BaseItemAsset
local UW_ConceptList_C = {}

---@param ItemAsset UNG_BaseItemAsset
function UW_ConceptList_C:Init(ItemAsset) end
---@param EntryPoint int32
function UW_ConceptList_C:ExecuteUbergraph_W_ConceptList(EntryPoint) end


