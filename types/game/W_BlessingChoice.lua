---@meta

---@class UW_BlessingChoice_C : UNG_CommonActivatableWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_Footer UW_Footer_C
---@field W_BlurOverlay UW_BlurOverlay_C
---@field W_BlessingChoice_Item_6 UW_BlessingChoice_Item_C
---@field W_BlessingChoice_Item_5 UW_BlessingChoice_Item_C
---@field W_BlessingChoice_Item_4 UW_BlessingChoice_Item_C
---@field W_BlessingChoice_Item_3 UW_BlessingChoice_Item_C
---@field W_BlessingChoice_Item_2 UW_BlessingChoice_Item_C
---@field W_BlessingChoice_Item_1 UW_BlessingChoice_Item_C
---@field SideTrim_Left_1 UImage
---@field SideTrim_Left UImage
---@field PostUnlockButton UW_MenuButton_Base_C
---@field DietyIcon UImage
---@field CanvasPanel_375 UCanvasPanel
---@field OpenAnimation UWidgetAnimation
---@field UnlockBlessingAnim UWidgetAnimation
---@field LoopingAudio UAudioComponent
---@field Items TArray<FNG_ShopItem>
---@field BlessingBeingUnlocked UW_BlessingChoice_Item_C
---@field BlessingWidgetArray TArray<UW_BlessingChoice_Item_C>
---@field PrayerTag FGameplayTag
---@field PrayerToKillsForTag TMap<FGameplayTag, FGameplayTag>
local UW_BlessingChoice_C = {}

---@param Index int32
---@param BlessingChoice UW_BlessingChoice_Item_C
function UW_BlessingChoice_C:SetIsLocked(Index, BlessingChoice) end
---@param Key UW_BlessingChoice_Item_C
function UW_BlessingChoice_C:AddToWidgetArray(Key) end
function UW_BlessingChoice_C:GetDietyIcon() end
function UW_BlessingChoice_C:BP_GetDesiredFocusTarget() end
function UW_BlessingChoice_C:CloseWidget() end
function UW_BlessingChoice_C:ResetCallback() end
function UW_BlessingChoice_C:BP_OnDeactivated() end
function UW_BlessingChoice_C:BP_OnActivated() end
---@param Instigator TScriptInterface<IBPI_SelectedReceiver_C>
---@param Items TArray<FNG_ShopItem>
---@param AllowReroll boolean
---@param RerollCost int32
function UW_BlessingChoice_C:Init(Instigator, Items, AllowReroll, RerollCost) end
function UW_BlessingChoice_C:OnInitialized() end
---@param Blessing UW_BlessingChoice_Item_C
function UW_BlessingChoice_C:UnlockBlessing(Blessing) end
---@param Button UCommonButtonBase
function UW_BlessingChoice_C:BndEvt__W_BlessingChoice_W_MenuButton_Base_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param PrayerTag FGameplayTag
function UW_BlessingChoice_C:SetPrayerTag(PrayerTag) end
---@param EntryPoint int32
function UW_BlessingChoice_C:ExecuteUbergraph_W_BlessingChoice(EntryPoint) end


