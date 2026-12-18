---@meta

---@class UW_CursesListView_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Title UCommonTextBlock
---@field TileView UCommonTileView
---@field Image_111 UImage
local UW_CursesListView_C = {}

function UW_CursesListView_C:GetFirstCurse() end
---@param HasItems boolean
function UW_CursesListView_C:HasCurses(HasItems) end
function UW_CursesListView_C:Update() end
function UW_CursesListView_C:Activate() end
function UW_CursesListView_C:Deactivate() end
---@param AddedCurse UNG_CurseAsset
function UW_CursesListView_C:OnCurseAdded(AddedCurse) end
---@param RemovedCurse UNG_CurseAsset
function UW_CursesListView_C:OnCurseRemoved(RemovedCurse) end
---@param EntryPoint int32
function UW_CursesListView_C:ExecuteUbergraph_W_CursesListView(EntryPoint) end


