---@meta

---@class UW_CallingCard_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_ExpressionsView UW_ExpressionsView_C
---@field W_ConceptList UW_ConceptList_C
---@field Title UCommonRichTextBlock
---@field Shadow UImage
---@field LevelText UCommonRichTextBlock
---@field IconImage UImage
---@field Divider_1 UImage
---@field DescriptionText UCommonRichTextBlock
---@field CardImage UImage
---@field CanvasPanel_41 UCanvasPanel
---@field Item UNG_ItemAsset
---@field IsTargeted boolean
---@field InventoryObject UU_InventoryObject_C
---@field ForceShowConcepts boolean
---@field ShowAdvanced boolean
---@field LevelIfPickedUp int32
---@field ItemLevelText FText
---@field CurrentBlood double
---@field WaitAttribute UAbilityAsync_WaitAttributeChanged
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field Level int32
---@field LockItemLevel boolean
local UW_CallingCard_C = {}

function UW_CallingCard_C:UpdateExpressionsVisibility() end
function UW_CallingCard_C:UpdateItemLevel() end
---@param Loaded UObject
function UW_CallingCard_C:OnLoaded_8FC04FF24AEC1616C8C0EB9E9BD649E4(Loaded) end
---@param Item UNG_ItemAsset
---@param Level int32
function UW_CallingCard_C:SetItem(Item, Level) end
function UW_CallingCard_C:Construct() end
function UW_CallingCard_C:Destruct() end
---@param ShowAdvancedNumbers boolean
function UW_CallingCard_C:CustomEvent(ShowAdvancedNumbers) end
---@param EntryPoint int32
function UW_CallingCard_C:ExecuteUbergraph_W_CallingCard(EntryPoint) end


