---@meta

---@class UW_Conversation_C : UNG_ConversationWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MessageText UCommonRichTextBlock
---@field ItemAttachment UCommonVisualAttachment
---@field Image_132 UImage
---@field Image_1 UImage
---@field Image UImage
---@field ChoiceBox UVerticalBox
---@field Choice_4 UW_Conversation_Choice_Item_C
---@field Choice_3 UW_Conversation_Choice_Item_C
---@field Choice_1 UW_Conversation_Choice_Item_C
---@field Choice_0 UW_Conversation_Choice_Item_C
---@field Message FClientConversationMessagePayload
---@field OnChoiceSelected FW_Conversation_COnChoiceSelected
---@field InputBlockerTimer FTimerHandle
---@field ChoiceSelectionAllowed boolean
---@field DialogueSound UAudioComponent
local UW_Conversation_C = {}

function UW_Conversation_C:CollapseChoices() end
---@param Choice UW_Conversation_Choice_Item_C
---@param Option FClientConversationOptionEntry
function UW_Conversation_C:SetupChoiceButton(Choice, Option) end
function UW_Conversation_C:BP_GetDesiredFocusTarget() end
---@param Loaded UObject
function UW_Conversation_C:OnLoaded_A70C9B4E42F4BF68907D72AA22EC130F(Loaded) end
---@param Message FClientConversationMessagePayload
function UW_Conversation_C:OnConversationUpdated(Message) end
function UW_Conversation_C:BP_OnDeactivated() end
function UW_Conversation_C:OnConversationEnded() end
function UW_Conversation_C:BP_OnActivated() end
function UW_Conversation_C:InputBlocker() end
---@param EntryPoint int32
function UW_Conversation_C:ExecuteUbergraph_W_Conversation(EntryPoint) end
---@param ChoiceTags FGameplayTagContainer
---@param OwningPlayer APlayerController
function UW_Conversation_C:OnChoiceSelected__DelegateSignature(ChoiceTags, OwningPlayer) end


