---@meta

---@class UW_ScreenMessage_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field OnScreenText UCommonTextBlock
---@field BackgroundImage UImage
---@field Show UWidgetAnimation
---@field Queue TArray<FText>
---@field NextTextToShow FText
local UW_ScreenMessage_C = {}

function UW_ScreenMessage_C:BP_GetDesiredFocusTarget() end
function UW_ScreenMessage_C:Finished_AAD44D1647F1E19AF8DEABB84F21B6D5() end
---@param InText FText
function UW_ScreenMessage_C:InternalShowText(InText) end
function UW_ScreenMessage_C:Reset() end
---@param Text FText
function UW_ScreenMessage_C:QueueText(Text) end
---@param IsDesignTime boolean
function UW_ScreenMessage_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_ScreenMessage_C:ExecuteUbergraph_W_ScreenMessage(EntryPoint) end


