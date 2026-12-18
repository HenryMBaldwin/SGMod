---@meta

---@class UW_CharacterScreen_C : UNG_CommonActivatableWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WeaponName UTextBlock
---@field WeaponDamageText UTextBlock
---@field WeaponDamage UTextBlock
---@field W_Tutorial_LevelUp UW_Tutorial_LevelUp_C
---@field W_SubStatsList UW_SubStatsList_C
---@field W_StatList UW_StatList_C
---@field W_ScrollingItemList UW_ScrollingItemList_C
---@field W_Relic UW_Relic_C
---@field W_Player_BloodBar UW_Player_BloodBar_C
---@field W_InventoryListView UW_InventoryListView_C
---@field W_Footer UW_Footer_C
---@field W_FocusInputShield UW_FocusInputShield_C
---@field W_FakeCloseBtn UW_MenuButton_Base_C
---@field W_FakeAdvancedInfoBtn UW_MenuButton_Base_C
---@field W_EndScreenInfoList UW_EndScreenInfoList_C
---@field W_DamageScalingList UW_WeaponDamageScalingList_C
---@field W_CursesListView UW_CursesListView_C
---@field W_Class_Card UW_ClassAndWeapon_Card_C
---@field Tutorial_Highlight UImage
---@field Title UCommonTextBlock
---@field TabSwitcher UWidgetSwitcher
---@field TabName UTextBlock
---@field PreviousTab UW_MenuButton_Base_C
---@field NextTab UW_MenuButton_Base_C
---@field LeftPanelBox USizeBox
---@field Image_169 UImage
---@field Image_111 UImage
---@field Image UImage
---@field Divider_Inventory UImage
---@field Divider UImage
---@field Canvas UCanvasPanel
---@field AdvancedViewBox USizeBox
---@field AdvancedView UWidgetAnimation
---@field Close UWidgetAnimation
---@field Tutorial_Highlight_Pulse UWidgetAnimation
---@field CurrentTabIndex int32
---@field PlayerState ANG_PlayerState
---@field HUD UW_HUD_Layout_C
---@field TabNames TArray<FText>
---@field IsShowingTutorial boolean
---@field TutorialStartedAt double
local UW_CharacterScreen_C = {}

---@param Navigation EUINavigation
function UW_CharacterScreen_C:NavigateUpFromItems(Navigation) end
---@param Navigation EUINavigation
function UW_CharacterScreen_C:NavigateDownFromCurses(Navigation) end
---@param TotalDamage double
function UW_CharacterScreen_C:GetTotalDamage(TotalDamage) end
---@param Direction int32
function UW_CharacterScreen_C:UpdateTab(Direction) end
---@param Target UWidget
function UW_CharacterScreen_C:GetFocusTarget(Target) end
---@param MyGeometry FGeometry
---@param InFocusEvent FFocusEvent
function UW_CharacterScreen_C:OnFocusReceived(MyGeometry, InFocusEvent) end
---@param Navigation EUINavigation
function UW_CharacterScreen_C:NavigateFromLeft(Navigation) end
---@param Navigation EUINavigation
function UW_CharacterScreen_C:NavigateFromRight(Navigation) end
function UW_CharacterScreen_C:BP_OnHandleBackAction() end
function UW_CharacterScreen_C:BP_GetDesiredFocusTarget() end
function UW_CharacterScreen_C:Finished_FE944E064FABC46FFFA7CF872AE0E1AE() end
---@param PlayerState ANG_PlayerState
function UW_CharacterScreen_C:OnPlayerStateReady_412D691249CEBC18171A7483FC2D4A80(PlayerState) end
---@param PlayerState ANG_PlayerState
function UW_CharacterScreen_C:OnPlayerStateReady_E419A7804ED5FDC2E2F175B0F0D99DA2(PlayerState) end
function UW_CharacterScreen_C:BP_OnActivated() end
function UW_CharacterScreen_C:CloseView() end
function UW_CharacterScreen_C:BP_OnDeactivated() end
---@param Button UCommonButtonBase
function UW_CharacterScreen_C:BndEvt__W_CharacterScreen_NextTab_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param Button UCommonButtonBase
function UW_CharacterScreen_C:BndEvt__W_CharacterScreen_PreviousTab_K2Node_ComponentBoundEvent_2_CommonButtonBaseClicked__DelegateSignature(Button) end
function UW_CharacterScreen_C:Construct() end
---@param OwningActor ANG_PlayerState
---@param ItemAsset UNG_ItemAsset
---@param NewLevel int32
function UW_CharacterScreen_C:OnItemEquipped(OwningActor, ItemAsset, NewLevel) end
function UW_CharacterScreen_C:Destruct() end
function UW_CharacterScreen_C:UpdateWeaponDamage() end
---@param AttributeComponent UNG_PlayerAttributeComponent
---@param Stats FNG_PlayerStats
function UW_CharacterScreen_C:OnStatsUpdated(AttributeComponent, Stats) end
function UW_CharacterScreen_C:OnActivate() end
function UW_CharacterScreen_C:OnDeactivate() end
function UW_CharacterScreen_C:InitStatsInfo() end
function UW_CharacterScreen_C:OnShow() end
function UW_CharacterScreen_C:HideTutorialInfo() end
---@param AttributeComponent UNG_PlayerAttributeComponent
---@param Stats FNG_PlayerStats
function UW_CharacterScreen_C:OnStatsChangedTutorial(AttributeComponent, Stats) end
---@param Button UCommonButtonBase
function UW_CharacterScreen_C:BndEvt__W_CharacterScreen_W_MenuButton_Base_K2Node_ComponentBoundEvent_1_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param Button UCommonButtonBase
function UW_CharacterScreen_C:BndEvt__W_CharacterScreen_W_FakeCloseBtn_K2Node_ComponentBoundEvent_3_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param EntryPoint int32
function UW_CharacterScreen_C:ExecuteUbergraph_W_CharacterScreen(EntryPoint) end


