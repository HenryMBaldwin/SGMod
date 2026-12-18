---@meta

---@class UW_ExpressionsView_C : UNG_ExpressionsView
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CanvasPanel UCanvasPanel
---@field ExpressionWidgets TArray<UW_Expression_C>
---@field HasSet boolean
---@field NewVar boolean
local UW_ExpressionsView_C = {}

---@param ShowAdvanced boolean
---@param RichTextBlock URichTextBlock
---@param AtLevel int32
---@param Item UNG_BaseItemAsset
function UW_ExpressionsView_C:UpdateExpressionsVisibility(ShowAdvanced, RichTextBlock, AtLevel, Item) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_ExpressionsView_C:Tick(MyGeometry, InDeltaTime) end
---@param EntryPoint int32
function UW_ExpressionsView_C:ExecuteUbergraph_W_ExpressionsView(EntryPoint) end


