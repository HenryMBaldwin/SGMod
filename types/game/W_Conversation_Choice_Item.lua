---@meta

---@class UW_Conversation_Choice_Item_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_SeedChoice_Item UW_SeedChoice_Item_C
---@field W_Relic UW_Relic_C
---@field W_MinorBlessing_Item UW_MinorBlessing_Item_C
---@field W_MenuButton_Base UW_MenuButton_Base_C
---@field W_ConversationTooltip UW_ConversationTooltip_C
---@field W_ClassAndWeapon_Card UW_ClassAndWeapon_Card_C
---@field W_CallingCard UW_CallingCard_C
---@field TooltipBox UVerticalBox
---@field TooltipAttachment UCommonVisualAttachment
---@field SizeBox USizeBox
---@field Requirements UHorizontalBox
---@field ItemSwitcher UWidgetSwitcher
---@field ItemBox UVerticalBox
---@field Image_4 UImage
---@field Image_3 UImage
---@field Image_2 UImage
---@field Image_1 UImage
---@field Image UImage
---@field CommonRichTextBlock_3 UCommonRichTextBlock
---@field CommonRichTextBlock_2 UCommonRichTextBlock
---@field CommonRichTextBlock_1 UCommonRichTextBlock
---@field CommonRichTextBlock UCommonRichTextBlock
---@field ClassWeaponText UCommonRichTextBlock
---@field Hover UWidgetAnimation
---@field Option FClientConversationOptionEntry
---@field Conversation UW_Conversation_C
---@field RequirementTag FGameplayTag
---@field Name FString
---@field Value FString
---@field RewardItem UNG_ItemAsset
---@field OnHovered FW_Conversation_Choice_Item_COnHovered
local UW_Conversation_Choice_Item_C = {}

function UW_Conversation_Choice_Item_C:CreateBloodRequirement() end
function UW_Conversation_Choice_Item_C:CreateHealRequirement() end
function UW_Conversation_Choice_Item_C:CreateStatRequirement() end
---@param Name FString
---@param Output FString
function UW_Conversation_Choice_Item_C:GetPrefix(Name, Output) end
function UW_Conversation_Choice_Item_C:GetToolTipWidget() end
---@param Option FClientConversationOptionEntry
---@param Conversation UW_Conversation_C
function UW_Conversation_Choice_Item_C:SetOption(Option, Conversation) end
---@param Button UCommonButtonBase
function UW_Conversation_Choice_Item_C:BndEvt__W_Conversation_Choice_Item_W_MenuButton_Base_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param InFocusEvent FFocusEvent
function UW_Conversation_Choice_Item_C:OnAddedToFocusPath(InFocusEvent) end
---@param InFocusEvent FFocusEvent
function UW_Conversation_Choice_Item_C:OnRemovedFromFocusPath(InFocusEvent) end
function UW_Conversation_Choice_Item_C:Construct() end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_Conversation_Choice_Item_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_Conversation_Choice_Item_C:OnMouseLeave(MouseEvent) end
function UW_Conversation_Choice_Item_C:Reset() end
---@param EntryPoint int32
function UW_Conversation_Choice_Item_C:ExecuteUbergraph_W_Conversation_Choice_Item(EntryPoint) end
---@param Hovered boolean
---@param Item UNG_ItemAsset
function UW_Conversation_Choice_Item_C:OnHovered__DelegateSignature(Hovered, Item) end


