---@meta

---@class FCommonAnalogCursorSettings
---@field PreprocessorPriority int32
---@field PreprocessorRegistrationInfo FInputPreprocessorRegistrationKey
---@field bEnableCursorAcceleration boolean
---@field CursorAcceleration float
---@field CursorMaxSpeed float
---@field CursorDeadZone float
---@field HoverSlowdownFactor float
---@field ScrollDeadZone float
---@field ScrollUpdatePeriod float
---@field ScrollMultiplier float
---@field MaxHoldDuration float
local FCommonAnalogCursorSettings = {}



---@class FCommonButtonStyleOptionalSlateSound
---@field bHasSound boolean
---@field Sound FSlateSound
local FCommonButtonStyleOptionalSlateSound = {}



---@class FCommonInputActionDataBase : FTableRowBase
---@field DisplayName FText
---@field HoldDisplayName FText
---@field NavBarPriority int32
---@field KeyboardInputTypeInfo FCommonInputTypeInfo
---@field DefaultGamepadInputTypeInfo FCommonInputTypeInfo
---@field GamepadInputOverrides TMap<FName, FCommonInputTypeInfo>
---@field TouchInputTypeInfo FCommonInputTypeInfo
local FCommonInputActionDataBase = {}



---@class FCommonInputActionHandlerData
---@field InputActionRow FDataTableRowHandle
---@field State EInputActionState
local FCommonInputActionHandlerData = {}



---@class FCommonInputTypeInfo
---@field Key FKey
---@field AdditionalKeys TArray<FKey>
---@field OverrrideState EInputActionState
---@field bActionRequiresHold boolean
---@field HoldTime float
---@field HoldRollbackTime float
---@field OverrideBrush FSlateBrush
local FCommonInputTypeInfo = {}



---@class FCommonNumberFormattingOptions
---@field RoundingMode ERoundingMode
---@field AlwaysSign boolean
---@field UseGrouping boolean
---@field MinimumIntegralDigits int32
---@field MaximumIntegralDigits int32
---@field MinimumFractionalDigits int32
---@field MaximumFractionalDigits int32
local FCommonNumberFormattingOptions = {}



---@class FCommonRegisteredTabInfo
---@field TabIndex int32
---@field TabButtonClass TSubclassOf<UCommonButtonBase>
---@field TabButton UCommonButtonBase
---@field ContentInstance UWidget
local FCommonRegisteredTabInfo = {}



---@class FRichTextIconData : FTableRowBase
---@field DisplayName FText
---@field ResourceObject TSoftObjectPtr<UObject>
---@field ImageSize FVector2D
local FRichTextIconData = {}



---@class FUIActionBindingHandle
local FUIActionBindingHandle = {}


---@class FUIActionKeyMapping
---@field Key FKey
---@field HoldTime float
---@field HoldRollbackTime float
local FUIActionKeyMapping = {}



---@class FUIActionTag : FUITag
local FUIActionTag = {}


---@class FUIInputAction
---@field ActionTag FUIActionTag
---@field DefaultDisplayName FText
---@field KeyMappings TArray<FUIActionKeyMapping>
local FUIInputAction = {}



---@class FUIInputConfig
---@field bIgnoreMoveInput boolean
---@field bIgnoreLookInput boolean
---@field InputMode ECommonInputMode
---@field MouseCaptureMode EMouseCaptureMode
---@field MouseLockMode EMouseLockMode
---@field bHideCursorDuringViewportCapture boolean
local FUIInputConfig = {}



---@class FUITag : FGameplayTag
local FUITag = {}


---@class ICommonActionHandlerInterface : IInterface
local ICommonActionHandlerInterface = {}


---@class ICommonBoundActionButtonInterface : IInterface
local ICommonBoundActionButtonInterface = {}


---@class ICommonMappingContextMetadataInterface : IInterface
local ICommonMappingContextMetadataInterface = {}


---@class ICommonPoolableWidgetInterface : IInterface
local ICommonPoolableWidgetInterface = {}

function ICommonPoolableWidgetInterface:OnReleaseToPool() end
function ICommonPoolableWidgetInterface:OnAcquireFromPool() end


---@class IVirtualPointerVisualStateInterface : IInterface
local IVirtualPointerVisualStateInterface = {}

---@param PreviousStates ECursorVisualState
---@param ActiveStates ECursorVisualState
function IVirtualPointerVisualStateInterface:OnVirtualPointerVisualStateChanged(PreviousStates, ActiveStates) end
---@param Progress float
function IVirtualPointerVisualStateInterface:OnVirtualPointerHoldProgress(Progress) end


---@class UAnalogSlider : USlider
---@field OnAnalogCapture FAnalogSliderOnAnalogCapture
local UAnalogSlider = {}



---@class UCommonActionWidget : UWidget
---@field OnInputMethodChanged FCommonActionWidgetOnInputMethodChanged
---@field OnInputIconUpdated FCommonActionWidgetOnInputIconUpdated
---@field ProgressMaterialBrush FSlateBrush
---@field ProgressMaterialParam FName
---@field IconRimBrush FSlateBrush
---@field InputActions TArray<FDataTableRowHandle>
---@field EnhancedInputAction UInputAction
---@field ProgressDynamicMaterial UMaterialInstanceDynamic
---@field Icon FSlateBrush
local UCommonActionWidget = {}

---@param NewInputActions TArray<FDataTableRowHandle>
function UCommonActionWidget:SetInputActions(NewInputActions) end
---@param BindingHandle FUIActionBindingHandle
function UCommonActionWidget:SetInputActionBinding(BindingHandle) end
---@param InputActionRow FDataTableRowHandle
function UCommonActionWidget:SetInputAction(InputActionRow) end
---@param InIconRimBrush FSlateBrush
function UCommonActionWidget:SetIconRimBrush(InIconRimBrush) end
---@param InInputAction UInputAction
function UCommonActionWidget:SetEnhancedInputAction(InInputAction) end
---@param bUsingGamepad boolean
function UCommonActionWidget:OnInputMethodChanged__DelegateSignature(bUsingGamepad) end
function UCommonActionWidget:OnInputIconUpdated__DelegateSignature() end
function UCommonActionWidget:OnEnhancedInputMappingsRebuilt() end
function UCommonActionWidget:IsHeldAction() end
function UCommonActionWidget:GetIconDynamicMaterial() end
function UCommonActionWidget:GetIcon() end
function UCommonActionWidget:GetEnhancedInputAction() end
function UCommonActionWidget:GetDisplayText() end


---@class UCommonActivatableWidget : UCommonUserWidget
---@field bIsBackHandler boolean
---@field bIsBackActionDisplayedInActionBar boolean
---@field OverrideBackActionDisplayName FText
---@field bAutoActivate boolean
---@field bSupportsActivationFocus boolean
---@field bIsModal boolean
---@field bAutoRestoreFocus boolean
---@field bOverrideActionDomain boolean
---@field InputMapping UInputMappingContext
---@field InputMappingPriority int32
---@field ActionDomainOverride TSoftObjectPtr<UCommonInputActionDomain>
---@field BP_OnWidgetActivated FCommonActivatableWidgetBP_OnWidgetActivated
---@field BP_OnWidgetDeactivated FCommonActivatableWidgetBP_OnWidgetDeactivated
---@field bIsActive boolean
---@field VisibilityBoundWidgets TArray<TWeakObjectPtr<UCommonActivatableWidget>>
---@field bSetVisibilityOnActivated boolean
---@field ActivatedVisibility ESlateVisibility
---@field bSetVisibilityOnDeactivated boolean
---@field DeactivatedVisibility ESlateVisibility
local UCommonActivatableWidget = {}

---@param OnActivatedVisibility ESlateVisibility
---@param OnDeactivatedVisibility ESlateVisibility
---@param bInAllActive boolean
function UCommonActivatableWidget:SetBindVisibilities(OnActivatedVisibility, OnDeactivatedVisibility, bInAllActive) end
function UCommonActivatableWidget:RequestRefreshFocus() end
function UCommonActivatableWidget:IsActivated() end
function UCommonActivatableWidget:GetDesiredFocusTarget() end
function UCommonActivatableWidget:DeactivateWidget() end
function UCommonActivatableWidget:ClearFocusRestorationTarget() end
function UCommonActivatableWidget:BP_OnHandleBackAction() end
function UCommonActivatableWidget:BP_OnDeactivated() end
function UCommonActivatableWidget:BP_OnActivated() end
function UCommonActivatableWidget:BP_GetDesiredInputConfig() end
function UCommonActivatableWidget:BP_GetDesiredFocusTarget() end
---@param ActivatableWidget UCommonActivatableWidget
function UCommonActivatableWidget:BindVisibilityToActivation(ActivatableWidget) end
function UCommonActivatableWidget:ActivateWidget() end


---@class UCommonActivatableWidgetContainerBase : UWidget
---@field TransitionType ECommonSwitcherTransition
---@field TransitionCurveType ETransitionCurve
---@field TransitionDuration float
---@field bResetPoolWhenReleasingSlateResources boolean
---@field TransitionFallbackStrategy ECommonSwitcherTransitionFallbackStrategy
---@field WidgetList TArray<UCommonActivatableWidget>
---@field DisplayedWidget UCommonActivatableWidget
---@field GeneratedWidgetsPool FUserWidgetPool
local UCommonActivatableWidgetContainerBase = {}

---@param Duration float
function UCommonActivatableWidgetContainerBase:SetTransitionDuration(Duration) end
---@param WidgetToRemove UCommonActivatableWidget
function UCommonActivatableWidgetContainerBase:RemoveWidget(WidgetToRemove) end
function UCommonActivatableWidgetContainerBase:GetTransitionDuration() end
function UCommonActivatableWidgetContainerBase:GetActiveWidget() end
function UCommonActivatableWidgetContainerBase:ClearWidgets() end
---@param ActivatableWidgetClass TSubclassOf<UCommonActivatableWidget>
function UCommonActivatableWidgetContainerBase:BP_AddWidget(ActivatableWidgetClass) end


---@class UCommonActivatableWidgetQueue : UCommonActivatableWidgetContainerBase
local UCommonActivatableWidgetQueue = {}


---@class UCommonActivatableWidgetStack : UCommonActivatableWidgetContainerBase
---@field RootContentWidgetClass TSubclassOf<UCommonActivatableWidget>
---@field RootContentWidget UCommonActivatableWidget
local UCommonActivatableWidgetStack = {}



---@class UCommonActivatableWidgetSwitcher : UCommonAnimatedSwitcher
---@field bClearFocusRestorationTargetOfDeactivatedWidgets boolean
local UCommonActivatableWidgetSwitcher = {}



---@class UCommonAnimatedSwitcher : UWidgetSwitcher
---@field OnActiveWidgetIndexChangedBP FCommonAnimatedSwitcherOnActiveWidgetIndexChangedBP
---@field TransitionType ECommonSwitcherTransition
---@field TransitionCurveType ETransitionCurve
---@field TransitionDuration float
---@field TransitionFallbackStrategy ECommonSwitcherTransitionFallbackStrategy
local UCommonAnimatedSwitcher = {}

---@param bDisableAnimation boolean
function UCommonAnimatedSwitcher:SetDisableTransitionAnimation(bDisableAnimation) end
function UCommonAnimatedSwitcher:IsTransitionPlaying() end
function UCommonAnimatedSwitcher:IsCurrentlySwitching() end
function UCommonAnimatedSwitcher:HasWidgets() end
---@param bCanWrap boolean
function UCommonAnimatedSwitcher:ActivatePreviousWidget(bCanWrap) end
---@param bCanWrap boolean
function UCommonAnimatedSwitcher:ActivateNextWidget(bCanWrap) end


---@class UCommonBorder : UBorder
---@field Style TSubclassOf<UCommonBorderStyle>
---@field bReducePaddingBySafezone boolean
---@field MinimumPadding FMargin
local UCommonBorder = {}

---@param InStyle TSubclassOf<UCommonBorderStyle>
function UCommonBorder:SetStyle(InStyle) end


---@class UCommonBorderStyle : UObject
---@field Background FSlateBrush
local UCommonBorderStyle = {}

---@param Brush FSlateBrush
function UCommonBorderStyle:GetBackgroundBrush(Brush) end


---@class UCommonBoundActionBar : UDynamicEntryBoxBase
---@field ActionButtonClass TSubclassOf<UCommonButtonBase>
---@field bDisplayOwningPlayerActionsOnly boolean
---@field bIgnoreDuplicateActions boolean
---@field OnActionBarUpdated FCommonBoundActionBarOnActionBarUpdated
local UCommonBoundActionBar = {}

---@param bShouldOnlyDisplayOwningPlayerActions boolean
function UCommonBoundActionBar:SetDisplayOwningPlayerActionsOnly(bShouldOnlyDisplayOwningPlayerActions) end
function UCommonBoundActionBar:HandleInputMappingsRebuiltUpdated() end


---@class UCommonBoundActionButton : UCommonButtonBase
---@field Text_ActionName UCommonTextBlock
---@field bLinkRequiresHoldToBindingHold boolean
local UCommonBoundActionButton = {}

function UCommonBoundActionButton:OnUpdateInputAction() end


---@class UCommonButtonBase : UCommonUserWidget
---@field ClickEvent FWidgetEventField
---@field MinWidth int32
---@field MinHeight int32
---@field MaxWidth int32
---@field MaxHeight int32
---@field Style TSubclassOf<UCommonButtonStyle>
---@field bHideInputAction boolean
---@field PressedSlateSoundOverride FSlateSound
---@field ClickedSlateSoundOverride FSlateSound
---@field HoveredSlateSoundOverride FSlateSound
---@field SelectedPressedSlateSoundOverride FSlateSound
---@field SelectedClickedSlateSoundOverride FSlateSound
---@field SelectedHoveredSlateSoundOverride FSlateSound
---@field LockedPressedSlateSoundOverride FSlateSound
---@field LockedClickedSlateSoundOverride FSlateSound
---@field LockedHoveredSlateSoundOverride FSlateSound
---@field bApplyAlphaOnDisable boolean
---@field bLocked boolean
---@field bSelectable boolean
---@field bShouldSelectUponReceivingFocus boolean
---@field bInteractableWhenSelected boolean
---@field bToggleable boolean
---@field bTriggerClickedAfterSelection boolean
---@field bDisplayInputActionWhenNotInteractable boolean
---@field bHideInputActionWithKeyboard boolean
---@field bShouldUseFallbackDefaultInputAction boolean
---@field bRequiresHold boolean
---@field HoldData TSubclassOf<UCommonUIHoldData>
---@field bSimulateHoverOnTouchInput boolean
---@field ClickMethod EButtonClickMethod::Type
---@field TouchMethod EButtonTouchMethod::Type
---@field PressMethod EButtonPressMethod::Type
---@field InputPriority int32
---@field TriggeringInputAction FDataTableRowHandle
---@field TriggeringEnhancedInputAction UInputAction
---@field bNavigateToNextWidgetOnDisable boolean
---@field OnSelectedChangedBase FCommonButtonBaseOnSelectedChangedBase
---@field OnButtonBaseClicked FCommonButtonBaseOnButtonBaseClicked
---@field OnButtonBaseDoubleClicked FCommonButtonBaseOnButtonBaseDoubleClicked
---@field OnButtonBaseHovered FCommonButtonBaseOnButtonBaseHovered
---@field OnButtonBaseUnhovered FCommonButtonBaseOnButtonBaseUnhovered
---@field OnButtonBaseFocused FCommonButtonBaseOnButtonBaseFocused
---@field OnButtonBaseUnfocused FCommonButtonBaseOnButtonBaseUnfocused
---@field OnButtonBaseLockClicked FCommonButtonBaseOnButtonBaseLockClicked
---@field OnButtonBaseLockDoubleClicked FCommonButtonBaseOnButtonBaseLockDoubleClicked
---@field OnButtonBaseSelected FCommonButtonBaseOnButtonBaseSelected
---@field OnButtonBaseUnselected FCommonButtonBaseOnButtonBaseUnselected
---@field OnButtonBaseDragDetected FCommonButtonBaseOnButtonBaseDragDetected
---@field OnButtonBaseDragEnter FCommonButtonBaseOnButtonBaseDragEnter
---@field OnButtonBaseDragLeave FCommonButtonBaseOnButtonBaseDragLeave
---@field OnButtonBaseDragOver FCommonButtonBaseOnButtonBaseDragOver
---@field OnButtonBaseDrop FCommonButtonBaseOnButtonBaseDrop
---@field bIsPersistentBinding boolean
---@field InputModeOverride ECommonInputMode
---@field SingleMaterialStyleMID UMaterialInstanceDynamic
---@field NormalStyle FButtonStyle
---@field SelectedStyle FButtonStyle
---@field DisabledStyle FButtonStyle
---@field LockedStyle FButtonStyle
---@field bStopDoubleClickPropagation boolean
---@field InputActionWidget UCommonActionWidget
local UCommonButtonBase = {}

---@param CurrentInputType ECommonInputType
function UCommonButtonBase:UpdateHoldData(CurrentInputType) end
function UCommonButtonBase:StopDoubleClickPropagation() end
---@param InputActionRow FDataTableRowHandle
function UCommonButtonBase:SetTriggeringInputAction(InputActionRow) end
---@param InInputAction UInputAction
function UCommonButtonBase:SetTriggeringEnhancedInputAction(InInputAction) end
---@param InputActionRow FDataTableRowHandle
function UCommonButtonBase:SetTriggeredInputAction(InputActionRow) end
---@param InTouchMethod EButtonTouchMethod::Type
function UCommonButtonBase:SetTouchMethod(InTouchMethod) end
---@param InStyle TSubclassOf<UCommonButtonStyle>
function UCommonButtonBase:SetStyle(InStyle) end
---@param bInShouldUseFallbackDefaultInputAction boolean
function UCommonButtonBase:SetShouldUseFallbackDefaultInputAction(bInShouldUseFallbackDefaultInputAction) end
---@param bInShouldSelectUponReceivingFocus boolean
function UCommonButtonBase:SetShouldSelectUponReceivingFocus(bInShouldSelectUponReceivingFocus) end
---@param Sound USoundBase
function UCommonButtonBase:SetSelectedPressedSoundOverride(Sound) end
---@param bInSelected boolean
---@param bAllowSound boolean
---@param bBroadcast boolean
function UCommonButtonBase:SetSelectedInternal(bInSelected, bAllowSound, bBroadcast) end
---@param Sound USoundBase
function UCommonButtonBase:SetSelectedHoveredSoundOverride(Sound) end
---@param Sound USoundBase
function UCommonButtonBase:SetSelectedClickedSoundOverride(Sound) end
---@param bInRequiresHold boolean
function UCommonButtonBase:SetRequiresHold(bInRequiresHold) end
---@param InPressMethod EButtonPressMethod::Type
function UCommonButtonBase:SetPressMethod(InPressMethod) end
---@param Sound USoundBase
function UCommonButtonBase:SetPressedSoundOverride(Sound) end
---@param InMinWidth int32
---@param InMinHeight int32
function UCommonButtonBase:SetMinDimensions(InMinWidth, InMinHeight) end
---@param InMaxWidth int32
---@param InMaxHeight int32
function UCommonButtonBase:SetMaxDimensions(InMaxWidth, InMaxHeight) end
---@param Sound USoundBase
function UCommonButtonBase:SetLockedPressedSoundOverride(Sound) end
---@param Sound USoundBase
function UCommonButtonBase:SetLockedHoveredSoundOverride(Sound) end
---@param Sound USoundBase
function UCommonButtonBase:SetLockedClickedSoundOverride(Sound) end
---@param bInIsToggleable boolean
function UCommonButtonBase:SetIsToggleable(bInIsToggleable) end
---@param InSelected boolean
---@param bGiveClickFeedback boolean
function UCommonButtonBase:SetIsSelected(InSelected, bGiveClickFeedback) end
---@param bInIsSelectable boolean
function UCommonButtonBase:SetIsSelectable(bInIsSelectable) end
---@param bInIsLocked boolean
function UCommonButtonBase:SetIsLocked(bInIsLocked) end
---@param bInIsInteractionEnabled boolean
function UCommonButtonBase:SetIsInteractionEnabled(bInIsInteractionEnabled) end
---@param bInInteractableWhenSelected boolean
function UCommonButtonBase:SetIsInteractableWhenSelected(bInInteractableWhenSelected) end
---@param bInIsFocusable boolean
function UCommonButtonBase:SetIsFocusable(bInIsFocusable) end
---@param InProgressMaterialBrush FSlateBrush
---@param InProgressMaterialParam FName
function UCommonButtonBase:SetInputActionProgressMaterial(InProgressMaterialBrush, InProgressMaterialParam) end
---@param Sound USoundBase
function UCommonButtonBase:SetHoveredSoundOverride(Sound) end
---@param bInHideInputActionWithKeyboard boolean
function UCommonButtonBase:SetHideInputActionWithKeyboard(bInHideInputActionWithKeyboard) end
---@param bInHideInputAction boolean
function UCommonButtonBase:SetHideInputAction(bInHideInputAction) end
---@param InClickMethod EButtonClickMethod::Type
function UCommonButtonBase:SetClickMethod(InClickMethod) end
---@param Sound USoundBase
function UCommonButtonBase:SetClickedSoundOverride(Sound) end
---@param bInAllowDragDrop boolean
function UCommonButtonBase:SetAllowDragDrop(bInAllowDragDrop) end
---@param InDisplayName FText
function UCommonButtonBase:SetActionDisplayName(InDisplayName) end
---@param NewTriggeredAction FDataTableRowHandle
function UCommonButtonBase:OnTriggeringInputActionChanged(NewTriggeredAction) end
---@param InInputAction UInputAction
function UCommonButtonBase:OnTriggeringEnhancedInputActionChanged(InInputAction) end
---@param NewTriggeredAction FDataTableRowHandle
function UCommonButtonBase:OnTriggeredInputActionChanged(NewTriggeredAction) end
---@param CurrentInputType ECommonInputType
function UCommonButtonBase:OnInputMethodChanged(CurrentInputType) end
function UCommonButtonBase:OnCurrentTextStyleChanged() end
---@param HeldPercent float
function UCommonButtonBase:OnActionProgress(HeldPercent) end
function UCommonButtonBase:OnActionComplete() end
---@param DeltaTime float
function UCommonButtonBase:NativeOnHoldProgressRollback(DeltaTime) end
---@param DeltaTime float
function UCommonButtonBase:NativeOnHoldProgress(DeltaTime) end
---@param HeldPercent float
function UCommonButtonBase:NativeOnActionProgress(HeldPercent) end
function UCommonButtonBase:NativeOnActionComplete() end
function UCommonButtonBase:IsPressed() end
function UCommonButtonBase:IsInteractionEnabled() end
function UCommonButtonBase:IsHoverSimulationOnTouchAvailable() end
function UCommonButtonBase:HoldReset() end
---@param bPassThrough boolean
function UCommonButtonBase:HandleTriggeringActionCommited(bPassThrough) end
function UCommonButtonBase:HandleFocusReceived() end
function UCommonButtonBase:HandleFocusLost() end
function UCommonButtonBase:HandleButtonReleased() end
function UCommonButtonBase:HandleButtonPressed() end
function UCommonButtonBase:HandleButtonClicked() end
function UCommonButtonBase:GetStyle() end
function UCommonButtonBase:GetSingleMaterialStyleMID() end
function UCommonButtonBase:GetShouldSelectUponReceivingFocus() end
function UCommonButtonBase:GetSelected() end
function UCommonButtonBase:GetRequiresHold() end
function UCommonButtonBase:GetRequiredHoldTime() end
function UCommonButtonBase:GetLocked() end
function UCommonButtonBase:GetIsFocusable() end
---@param InputActionRow FDataTableRowHandle
function UCommonButtonBase:GetInputAction(InputActionRow) end
function UCommonButtonBase:GetEnhancedInputAction() end
function UCommonButtonBase:GetCurrentTextStyleClass() end
function UCommonButtonBase:GetCurrentTextStyle() end
---@param OutCustomPadding FMargin
function UCommonButtonBase:GetCurrentCustomPadding(OutCustomPadding) end
---@param OutButtonPadding FMargin
function UCommonButtonBase:GetCurrentButtonPadding(OutButtonPadding) end
function UCommonButtonBase:GetConvertInputActionToHold() end
---@param DisabledReason FText
function UCommonButtonBase:DisableButtonWithReason(DisabledReason) end
function UCommonButtonBase:ClearSelection() end
function UCommonButtonBase:BP_OnUnhovered() end
function UCommonButtonBase:BP_OnSelected() end
function UCommonButtonBase:BP_OnRequiresHoldChanged() end
function UCommonButtonBase:BP_OnReleased() end
function UCommonButtonBase:BP_OnPressed() end
---@param bIsLocked boolean
function UCommonButtonBase:BP_OnLockedChanged(bIsLocked) end
function UCommonButtonBase:BP_OnLockDoubleClicked() end
function UCommonButtonBase:BP_OnLockClicked() end
---@param CurrentInputType ECommonInputType
function UCommonButtonBase:BP_OnInputMethodChanged(CurrentInputType) end
function UCommonButtonBase:BP_OnInputActionTriggered() end
function UCommonButtonBase:BP_OnHovered() end
function UCommonButtonBase:BP_OnFocusReceived() end
function UCommonButtonBase:BP_OnFocusLost() end
function UCommonButtonBase:BP_OnEnabled() end
function UCommonButtonBase:BP_OnDoubleClicked() end
function UCommonButtonBase:BP_OnDisabled() end
function UCommonButtonBase:BP_OnDeselected() end
function UCommonButtonBase:BP_OnClicked() end


---@class UCommonButtonGroupBase : UCommonWidgetGroupBase
---@field OnSelectedButtonLostSelection FCommonButtonGroupBaseOnSelectedButtonLostSelection
---@field OnSelectedButtonBaseChanged FCommonButtonGroupBaseOnSelectedButtonBaseChanged
---@field OnHoveredButtonBaseChanged FCommonButtonGroupBaseOnHoveredButtonBaseChanged
---@field OnButtonBaseClicked FCommonButtonGroupBaseOnButtonBaseClicked
---@field OnButtonBaseDoubleClicked FCommonButtonGroupBaseOnButtonBaseDoubleClicked
---@field OnSelectionCleared FCommonButtonGroupBaseOnSelectionCleared
---@field OnButtonBaseLockClicked FCommonButtonGroupBaseOnButtonBaseLockClicked
---@field OnButtonBaseLockDoubleClicked FCommonButtonGroupBaseOnButtonBaseLockDoubleClicked
---@field bSelectionRequired boolean
local UCommonButtonGroupBase = {}

---@param bRequireSelection boolean
function UCommonButtonGroupBase:SetSelectionRequired(bRequireSelection) end
---@param bAllowWrap boolean
---@param bAllowSound boolean
function UCommonButtonGroupBase:SelectPreviousButton(bAllowWrap, bAllowSound) end
---@param bAllowWrap boolean
---@param bAllowSound boolean
function UCommonButtonGroupBase:SelectNextButton(bAllowWrap, bAllowSound) end
---@param ButtonIndex int32
---@param bAllowSound boolean
function UCommonButtonGroupBase:SelectButtonAtIndex(ButtonIndex, bAllowSound) end
---@param BaseButton UCommonButtonBase
---@param bIsSelected boolean
function UCommonButtonGroupBase:OnSelectionStateChangedBase(BaseButton, bIsSelected) end
---@param BaseButton UCommonButtonBase
function UCommonButtonGroupBase:OnHandleButtonBaseLockDoubleClicked(BaseButton) end
---@param BaseButton UCommonButtonBase
function UCommonButtonGroupBase:OnHandleButtonBaseLockClicked(BaseButton) end
---@param BaseButton UCommonButtonBase
function UCommonButtonGroupBase:OnHandleButtonBaseDoubleClicked(BaseButton) end
---@param BaseButton UCommonButtonBase
function UCommonButtonGroupBase:OnHandleButtonBaseClicked(BaseButton) end
---@param BaseButton UCommonButtonBase
function UCommonButtonGroupBase:OnButtonBaseUnhovered(BaseButton) end
---@param BaseButton UCommonButtonBase
function UCommonButtonGroupBase:OnButtonBaseHovered(BaseButton) end
function UCommonButtonGroupBase:HasAnyButtons() end
function UCommonButtonGroupBase:GetSelectedButtonIndex() end
function UCommonButtonGroupBase:GetSelectedButtonBase() end
function UCommonButtonGroupBase:GetHoveredButtonIndex() end
function UCommonButtonGroupBase:GetButtonCount() end
---@param Index int32
function UCommonButtonGroupBase:GetButtonBaseAtIndex(Index) end
---@param ButtonToFind UCommonButtonBase
function UCommonButtonGroupBase:FindButtonIndex(ButtonToFind) end
function UCommonButtonGroupBase:DeselectAll() end


---@class UCommonButtonInternalBase : UButton
---@field OnDoubleClicked FCommonButtonInternalBaseOnDoubleClicked
---@field MinWidth int32
---@field MinHeight int32
---@field MaxWidth int32
---@field MaxHeight int32
---@field bButtonEnabled boolean
---@field bInteractionEnabled boolean
local UCommonButtonInternalBase = {}



---@class UCommonButtonStyle : UObject
---@field bSingleMaterial boolean
---@field SingleMaterialBrush FSlateBrush
---@field NormalBase FSlateBrush
---@field NormalHovered FSlateBrush
---@field NormalPressed FSlateBrush
---@field SelectedBase FSlateBrush
---@field SelectedHovered FSlateBrush
---@field SelectedPressed FSlateBrush
---@field Disabled FSlateBrush
---@field ButtonPadding FMargin
---@field CustomPadding FMargin
---@field MinWidth int32
---@field MinHeight int32
---@field MaxWidth int32
---@field MaxHeight int32
---@field NormalTextStyle TSubclassOf<UCommonTextStyle>
---@field NormalHoveredTextStyle TSubclassOf<UCommonTextStyle>
---@field SelectedTextStyle TSubclassOf<UCommonTextStyle>
---@field SelectedHoveredTextStyle TSubclassOf<UCommonTextStyle>
---@field DisabledTextStyle TSubclassOf<UCommonTextStyle>
---@field PressedSlateSound FSlateSound
---@field ClickedSlateSound FSlateSound
---@field SelectedPressedSlateSound FCommonButtonStyleOptionalSlateSound
---@field SelectedClickedSlateSound FCommonButtonStyleOptionalSlateSound
---@field LockedPressedSlateSound FCommonButtonStyleOptionalSlateSound
---@field LockedClickedSlateSound FCommonButtonStyleOptionalSlateSound
---@field HoveredSlateSound FSlateSound
---@field SelectedHoveredSlateSound FCommonButtonStyleOptionalSlateSound
---@field LockedHoveredSlateSound FCommonButtonStyleOptionalSlateSound
local UCommonButtonStyle = {}

function UCommonButtonStyle:GetSelectedTextStyle() end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetSelectedPressedBrush(Brush) end
function UCommonButtonStyle:GetSelectedHoveredTextStyle() end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetSelectedHoveredBrush(Brush) end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetSelectedBaseBrush(Brush) end
function UCommonButtonStyle:GetNormalTextStyle() end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetNormalPressedBrush(Brush) end
function UCommonButtonStyle:GetNormalHoveredTextStyle() end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetNormalHoveredBrush(Brush) end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetNormalBaseBrush(Brush) end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetMaterialBrush(Brush) end
function UCommonButtonStyle:GetDisabledTextStyle() end
---@param Brush FSlateBrush
function UCommonButtonStyle:GetDisabledBrush(Brush) end
---@param OutCustomPadding FMargin
function UCommonButtonStyle:GetCustomPadding(OutCustomPadding) end
---@param OutButtonPadding FMargin
function UCommonButtonStyle:GetButtonPadding(OutButtonPadding) end


---@class UCommonCustomNavigation : UBorder
---@field OnNavigationEvent FCommonCustomNavigationOnNavigationEvent
local UCommonCustomNavigation = {}

---@param NavigationType EUINavigation
function UCommonCustomNavigation:OnCustomNavigationEvent__DelegateSignature(NavigationType) end


---@class UCommonDateTimeTextBlock : UCommonTextBlock
---@field CustomTimespanFormat FText
---@field bCustomTimespanLeadingZeros boolean
local UCommonDateTimeTextBlock = {}

---@param InTimespan FTimespan
function UCommonDateTimeTextBlock:SetTimespanValue(InTimespan) end
---@param InDateTime FDateTime
---@param bShowAsCountdown boolean
---@param InRefreshDelay float
function UCommonDateTimeTextBlock:SetDateTimeValue(InDateTime, bShowAsCountdown, InRefreshDelay) end
---@param InCompletionText FText
function UCommonDateTimeTextBlock:SetCountDownCompletionText(InCompletionText) end
function UCommonDateTimeTextBlock:GetDateTime() end


---@class UCommonGameViewportClient : UGameViewportClient
local UCommonGameViewportClient = {}


---@class UCommonGenericInputActionDataTable : UDataTable
local UCommonGenericInputActionDataTable = {}


---@class UCommonHardwareVisibilityBorder : UCommonBorder
---@field VisibilityQuery FGameplayTagQuery
---@field VisibleType ESlateVisibility
---@field HiddenType ESlateVisibility
local UCommonHardwareVisibilityBorder = {}



---@class UCommonHierarchicalScrollBox : UScrollBox
local UCommonHierarchicalScrollBox = {}


---@class UCommonInputActionDataProcessor : UObject
local UCommonInputActionDataProcessor = {}


---@class UCommonInputMetadata : UObject
---@field NavBarPriority int32
---@field bIsGenericInputAction boolean
local UCommonInputMetadata = {}



---@class UCommonLazyImage : UImage
---@field LoadingBackgroundBrush FSlateBrush
---@field LoadingThrobberBrush FSlateBrush
---@field MaterialTextureParamName FName
---@field BP_OnLoadingStateChanged FCommonLazyImageBP_OnLoadingStateChanged
local UCommonLazyImage = {}

---@param TextureParamName FName
function UCommonLazyImage:SetMaterialTextureParamName(TextureParamName) end
---@param LazyTexture TSoftObjectPtr<UTexture2D>
---@param bMatchSize boolean
function UCommonLazyImage:SetBrushFromLazyTexture(LazyTexture, bMatchSize) end
---@param LazyMaterial TSoftObjectPtr<UMaterialInterface>
function UCommonLazyImage:SetBrushFromLazyMaterial(LazyMaterial) end
---@param LazyObject TSoftObjectPtr<UObject>
---@param bMatchTextureSize boolean
function UCommonLazyImage:SetBrushFromLazyDisplayAsset(LazyObject, bMatchTextureSize) end
function UCommonLazyImage:IsLoading() end


---@class UCommonLazyWidget : UWidget
---@field WidgetClass TSoftClassPtr<UUserWidget>
---@field LoadingThrobberBrush FSlateBrush
---@field LoadingBackgroundBrush FSlateBrush
---@field Content UUserWidget
---@field BP_OnLoadingStateChanged FCommonLazyWidgetBP_OnLoadingStateChanged
local UCommonLazyWidget = {}

---@param SoftWidget TSoftClassPtr<UUserWidget>
---@param OnCreatedCallback FSetLazyContentWithCallbackOnCreatedCallback
function UCommonLazyWidget:SetLazyContentWithCallback(SoftWidget, OnCreatedCallback) end
---@param SoftWidget TSoftClassPtr<UUserWidget>
function UCommonLazyWidget:SetLazyContent(SoftWidget) end
---@param Widget UUserWidget
function UCommonLazyWidget:OnWidgetCreated__DelegateSignature(Widget) end
function UCommonLazyWidget:LoadLazyContent() end
function UCommonLazyWidget:IsLoading() end
function UCommonLazyWidget:GetContent() end


---@class UCommonListView : UListView
local UCommonListView = {}

---@param InEntrySpacing float
function UCommonListView:SetEntrySpacing(InEntrySpacing) end


---@class UCommonLoadGuard : UContentWidget
---@field LoadingBackgroundBrush FSlateBrush
---@field LoadingThrobberBrush FSlateBrush
---@field ThrobberAlignment EHorizontalAlignment
---@field ThrobberPadding FMargin
---@field LoadingText FText
---@field TextStyle TSubclassOf<UCommonTextStyle>
---@field BP_OnLoadingStateChanged FCommonLoadGuardBP_OnLoadingStateChanged
---@field SpinnerMaterialPath FSoftObjectPath
local UCommonLoadGuard = {}

---@param InLoadingText FText
function UCommonLoadGuard:SetLoadingText(InLoadingText) end
---@param bInIsLoading boolean
function UCommonLoadGuard:SetIsLoading(bInIsLoading) end
---@param Object UObject
function UCommonLoadGuard:OnAssetLoaded__DelegateSignature(Object) end
function UCommonLoadGuard:IsLoading() end
---@param InLazyAsset TSoftObjectPtr<UObject>
---@param OnAssetLoaded FBP_GuardAndLoadAssetOnAssetLoaded
function UCommonLoadGuard:BP_GuardAndLoadAsset(InLazyAsset, OnAssetLoaded) end


---@class UCommonMappingContextMetadata : UDataAsset
---@field EnhancedInputMetadata UCommonInputMetadata
---@field PerActionEnhancedInputMetadata TMap<UInputAction, UCommonInputMetadata>
local UCommonMappingContextMetadata = {}



---@class UCommonNumericTextBlock : UCommonTextBlock
---@field OnInterpolationStartedEvent FCommonNumericTextBlockOnInterpolationStartedEvent
---@field OnInterpolationUpdatedEvent FCommonNumericTextBlockOnInterpolationUpdatedEvent
---@field OnOutroEvent FCommonNumericTextBlockOnOutroEvent
---@field OnInterpolationEndedEvent FCommonNumericTextBlockOnInterpolationEndedEvent
---@field CurrentNumericValue float
---@field NumericType ECommonNumericType
---@field FormattingSpecification FCommonNumberFormattingOptions
---@field EaseOutInterpolationExponent float
---@field InterpolationUpdateInterval float
---@field PostInterpolationShrinkDuration float
---@field PerformSizeInterpolation boolean
---@field IsPercentage boolean
local UCommonNumericTextBlock = {}

---@param InNumericType ECommonNumericType
function UCommonNumericTextBlock:SetNumericType(InNumericType) end
---@param NewValue float
function UCommonNumericTextBlock:SetCurrentValue(NewValue) end
---@param NumericTextBlock UCommonNumericTextBlock
function UCommonNumericTextBlock:OnOutro__DelegateSignature(NumericTextBlock) end
---@param NumericTextBlock UCommonNumericTextBlock
---@param LastValue float
---@param NewValue float
function UCommonNumericTextBlock:OnInterpolationUpdated__DelegateSignature(NumericTextBlock, LastValue, NewValue) end
---@param NumericTextBlock UCommonNumericTextBlock
function UCommonNumericTextBlock:OnInterpolationStarted__DelegateSignature(NumericTextBlock) end
---@param NumericTextBlock UCommonNumericTextBlock
---@param HadCompleted boolean
function UCommonNumericTextBlock:OnInterpolationEnded__DelegateSignature(NumericTextBlock, HadCompleted) end
function UCommonNumericTextBlock:IsInterpolatingNumericValue() end
---@param TargetValue float
---@param MaximumInterpolationDuration float
---@param MinimumChangeRate float
---@param OutroOffset float
function UCommonNumericTextBlock:InterpolateToValue(TargetValue, MaximumInterpolationDuration, MinimumChangeRate, OutroOffset) end
function UCommonNumericTextBlock:GetTargetValue() end


---@class UCommonRichTextBlock : URichTextBlock
---@field InlineIconDisplayMode ERichTextInlineIconDisplayMode
---@field bTintInlineIcon boolean
---@field MobileTextBlockScale float
---@field DefaultTextStyleOverrideClass TSubclassOf<UCommonTextStyle>
---@field ScrollStyle TSubclassOf<UCommonTextScrollStyle>
---@field ScrollOrientation EOrientation
---@field bIsScrollingEnabled boolean
---@field bDisplayAllCaps boolean
---@field bAutoCollapseWithEmptyText boolean
local UCommonRichTextBlock = {}

---@param InStyle TSubclassOf<UCommonTextStyle>
function UCommonRichTextBlock:SetStyle(InStyle) end
---@param bInIsScrollingEnabled boolean
function UCommonRichTextBlock:SetScrollingEnabled(bInIsScrollingEnabled) end


---@class UCommonRotator : UCommonButtonBase
---@field OnRotatedWithDirection FCommonRotatorOnRotatedWithDirection
---@field OnRotated FCommonRotatorOnRotated
---@field MyText UCommonTextBlock
local UCommonRotator = {}

function UCommonRotator:ShiftTextRight() end
function UCommonRotator:ShiftTextLeft() end
---@param InValue int32
function UCommonRotator:SetSelectedItem(InValue) end
---@param Labels TArray<FText>
function UCommonRotator:PopulateTextLabels(Labels) end
function UCommonRotator:GetSelectedText() end
function UCommonRotator:GetSelectedIndex() end
---@param Count int32
function UCommonRotator:BP_OnOptionsPopulated(Count) end
---@param Index int32
function UCommonRotator:BP_OnOptionSelected(Index) end


---@class UCommonTabListWidgetBase : UCommonUserWidget
---@field OnTabSelected FCommonTabListWidgetBaseOnTabSelected
---@field OnTabButtonCreation FCommonTabListWidgetBaseOnTabButtonCreation
---@field OnTabButtonRemoval FCommonTabListWidgetBaseOnTabButtonRemoval
---@field OnTabListRebuilt FCommonTabListWidgetBaseOnTabListRebuilt
---@field NextTabInputActionData FDataTableRowHandle
---@field PreviousTabInputActionData FDataTableRowHandle
---@field NextTabEnhancedInputAction UInputAction
---@field PreviousTabEnhancedInputAction UInputAction
---@field bAutoListenForInput boolean
---@field bShouldWrapNavigation boolean
---@field bDeferRebuildingTabList boolean
---@field LinkedSwitcher TWeakObjectPtr<UCommonAnimatedSwitcher>
---@field TabButtonGroup UCommonButtonGroupBase
---@field RegisteredTabsByID TMap<FName, FCommonRegisteredTabInfo>
---@field TabButtonWidgetPool FUserWidgetPool
local UCommonTabListWidgetBase = {}

---@param TabNameID FName
---@param NewVisibility ESlateVisibility
function UCommonTabListWidgetBase:SetTabVisibility(TabNameID, NewVisibility) end
---@param TabNameID FName
---@param bEnable boolean
function UCommonTabListWidgetBase:SetTabInteractionEnabled(TabNameID, bEnable) end
---@param TabNameID FName
---@param bEnable boolean
function UCommonTabListWidgetBase:SetTabEnabled(TabNameID, bEnable) end
---@param bShouldListen boolean
function UCommonTabListWidgetBase:SetListeningForInput(bShouldListen) end
---@param CommonSwitcher UCommonAnimatedSwitcher
function UCommonTabListWidgetBase:SetLinkedSwitcher(CommonSwitcher) end
---@param TabNameID FName
---@param bSuppressClickFeedback boolean
function UCommonTabListWidgetBase:SelectTabByID(TabNameID, bSuppressClickFeedback) end
---@param TabNameID FName
function UCommonTabListWidgetBase:RemoveTab(TabNameID) end
function UCommonTabListWidgetBase:RemoveAllTabs() end
---@param TabNameID FName
---@param ContentWidget UWidget
function UCommonTabListWidgetBase:RegisterTabContentWidget(TabNameID, ContentWidget) end
---@param TabNameID FName
---@param ButtonWidgetType TSubclassOf<UCommonButtonBase>
---@param ContentWidget UWidget
---@param TabIndex int32
function UCommonTabListWidgetBase:RegisterTab(TabNameID, ButtonWidgetType, ContentWidget, TabIndex) end
---@param TabId FName
function UCommonTabListWidgetBase:OnTabSelected__DelegateSignature(TabId) end
function UCommonTabListWidgetBase:OnTabListRebuilt__DelegateSignature() end
---@param TabId FName
---@param TabButton UCommonButtonBase
function UCommonTabListWidgetBase:OnTabButtonRemoval__DelegateSignature(TabId, TabButton) end
---@param TabId FName
---@param TabButton UCommonButtonBase
function UCommonTabListWidgetBase:OnTabButtonCreation__DelegateSignature(TabId, TabButton) end
---@param TabNameID FName
function UCommonTabListWidgetBase:HasTabContentWidget(TabNameID) end
---@param TabNameID FName
---@param TabButton UCommonButtonBase
function UCommonTabListWidgetBase:HandleTabRemoval(TabNameID, TabButton) end
---@param TabNameID FName
---@param TabButton UCommonButtonBase
function UCommonTabListWidgetBase:HandleTabCreation(TabNameID, TabButton) end
---@param SelectedTabButton UCommonButtonBase
---@param ButtonIndex int32
function UCommonTabListWidgetBase:HandleTabButtonSelected(SelectedTabButton, ButtonIndex) end
---@param bPassThrough boolean
function UCommonTabListWidgetBase:HandlePreviousTabInputAction(bPassThrough) end
function UCommonTabListWidgetBase:HandlePreLinkedSwitcherChanged_BP() end
function UCommonTabListWidgetBase:HandlePostLinkedSwitcherChanged_BP() end
---@param bPassThrough boolean
function UCommonTabListWidgetBase:HandleNextTabInputAction(bPassThrough) end
---@param Index int32
function UCommonTabListWidgetBase:GetTabIdAtIndex(Index) end
function UCommonTabListWidgetBase:GetTabCount() end
---@param TabNameID FName
function UCommonTabListWidgetBase:GetTabButtonBaseByID(TabNameID) end
function UCommonTabListWidgetBase:GetSelectedTabId() end
function UCommonTabListWidgetBase:GetLinkedSwitcher() end
function UCommonTabListWidgetBase:GetActiveTab() end
---@param TabNameID FName
---@param Reason FText
function UCommonTabListWidgetBase:DisableTabWithReason(TabNameID, Reason) end


---@class UCommonTextBlock : UTextBlock
---@field MobileFontSizeMultiplier float
---@field bIsScrollingEnabled boolean
---@field bDisplayAllCaps boolean
---@field bAutoCollapseWithEmptyText boolean
---@field Style TSubclassOf<UCommonTextStyle>
---@field ScrollStyle TSubclassOf<UCommonTextScrollStyle>
---@field ScrollOrientation EOrientation
local UCommonTextBlock = {}

---@param InWrapTextAt int32
function UCommonTextBlock:SetWrapTextWidth(InWrapTextAt) end
---@param bUseAllCaps boolean
function UCommonTextBlock:SetTextCase(bUseAllCaps) end
---@param InStyle TSubclassOf<UCommonTextStyle>
function UCommonTextBlock:SetStyle(InStyle) end
---@param InScrollOrientation EOrientation
function UCommonTextBlock:SetScrollOrientation(InScrollOrientation) end
---@param bInIsScrollingEnabled boolean
function UCommonTextBlock:SetScrollingEnabled(bInIsScrollingEnabled) end
---@param InMobileFontSizeMultiplier float
function UCommonTextBlock:SetMobileFontSizeMultiplier(InMobileFontSizeMultiplier) end
---@param InMargin FMargin
function UCommonTextBlock:SetMargin(InMargin) end
---@param InLineHeightPercentage float
function UCommonTextBlock:SetLineHeightPercentage(InLineHeightPercentage) end
---@param InApplyLineHeightToBottomLine boolean
function UCommonTextBlock:SetApplyLineHeightToBottomLine(InApplyLineHeightToBottomLine) end
function UCommonTextBlock:ResetScrollState() end
function UCommonTextBlock:GetMobileFontSizeMultiplier() end
function UCommonTextBlock:GetMargin() end


---@class UCommonTextScrollStyle : UObject
---@field Speed float
---@field StartDelay float
---@field EndDelay float
---@field FadeInDelay float
---@field FadeOutDelay float
---@field Clipping EWidgetClipping
local UCommonTextScrollStyle = {}



---@class UCommonTextStyle : UObject
---@field Font FSlateFontInfo
---@field Color FLinearColor
---@field bUsesDropShadow boolean
---@field ShadowOffset FVector2D
---@field ShadowColor FLinearColor
---@field Margin FMargin
---@field StrikeBrush FSlateBrush
---@field LineHeightPercentage float
---@field ApplyLineHeightToBottomLine boolean
local UCommonTextStyle = {}

---@param OutStrikeBrush FSlateBrush
function UCommonTextStyle:GetStrikeBrush(OutStrikeBrush) end
---@param OutShadowOffset FVector2D
function UCommonTextStyle:GetShadowOffset(OutShadowOffset) end
---@param OutColor FLinearColor
function UCommonTextStyle:GetShadowColor(OutColor) end
---@param OutMargin FMargin
function UCommonTextStyle:GetMargin(OutMargin) end
function UCommonTextStyle:GetLineHeightPercentage() end
---@param OutFont FSlateFontInfo
function UCommonTextStyle:GetFont(OutFont) end
---@param OutColor FLinearColor
function UCommonTextStyle:GetColor(OutColor) end
function UCommonTextStyle:GetApplyLineHeightToBottomLine() end


---@class UCommonTileView : UTileView
local UCommonTileView = {}


---@class UCommonTreeView : UTreeView
local UCommonTreeView = {}


---@class UCommonUIActionRouterBase : ULocalPlayerSubsystem
local UCommonUIActionRouterBase = {}


---@class UCommonUIEditorSettings : UObject
---@field TemplateTextStyle TSoftClassPtr<UCommonTextStyle>
---@field TemplateButtonStyle TSoftClassPtr<UCommonButtonStyle>
---@field TemplateBorderStyle TSoftClassPtr<UCommonBorderStyle>
local UCommonUIEditorSettings = {}



---@class UCommonUIInputSettings : UObject
---@field bLinkCursorToGamepadFocus boolean
---@field UIActionProcessingPriority int32
---@field InputActions TArray<FUIInputAction>
---@field ActionOverrides TArray<FUIInputAction>
---@field AnalogCursorSettings FCommonAnalogCursorSettings
---@field DefaultVirtualPointerClass TSoftClassPtr<UUserWidget>
local UCommonUIInputSettings = {}



---@class UCommonUILibrary : UBlueprintFunctionLibrary
local UCommonUILibrary = {}

---@param ContextWidget UWidget
function UCommonUILibrary:RefreshFocusIfLeafmostDescendant(ContextWidget) end
---@param StartingWidget UWidget
---@param Type TSubclassOf<UWidget>
function UCommonUILibrary:FindParentWidgetOfType(StartingWidget, Type) end
---@param StartingWidget UWidget
---@param Interface TSubclassOf<UInterface>
function UCommonUILibrary:FindParentWidgetImplementingInterface(StartingWidget, Interface) end
---@param InValue FUITag
function UCommonUILibrary:Conv_UITagToGameplayTag(InValue) end
---@param InValue FUIActionTag
function UCommonUILibrary:Conv_UIActionTagToGameplayTag(InValue) end


---@class UCommonUIRichTextData : UObject
---@field InlineIconSet UDataTable
local UCommonUIRichTextData = {}



---@class UCommonUISettings : UObject
---@field bAutoLoadData boolean
---@field DefaultImageResourceObject TSoftObjectPtr<UObject>
---@field DefaultThrobberMaterial TSoftObjectPtr<UMaterialInterface>
---@field DefaultRichTextDataClass TSoftClassPtr<UCommonUIRichTextData>
---@field PlatformTraits TArray<FGameplayTag>
---@field CommonButtonAcceptKeyHandling ECommonButtonAcceptKeyHandling
---@field DefaultImageResourceObjectInstance UObject
---@field DefaultThrobberMaterialInstance UMaterialInterface
---@field DefaultThrobberBrush FSlateBrush
---@field RichTextDataInstance UCommonUIRichTextData
local UCommonUISettings = {}



---@class UCommonUISubsystemBase : UGameInstanceSubsystem
local UCommonUISubsystemBase = {}

---@param InputActionRowHandle FDataTableRowHandle
---@param InputType ECommonInputType
---@param GamepadName FName
function UCommonUISubsystemBase:GetInputActionButtonIcon(InputActionRowHandle, InputType, GamepadName) end
---@param InputAction UInputAction
---@param LocalPlayer ULocalPlayer
function UCommonUISubsystemBase:GetEnhancedInputActionButtonIcon(InputAction, LocalPlayer) end


---@class UCommonUIVisibilitySubsystem : ULocalPlayerSubsystem
local UCommonUIVisibilitySubsystem = {}


---@class UCommonUserWidget : UUserWidget
---@field bDisplayInActionBar boolean
---@field bConsumePointerInput boolean
local UCommonUserWidget = {}

---@param AnalogScrollRecipient UWidget
function UCommonUserWidget:UnregisterScrollRecipientExternal(AnalogScrollRecipient) end
---@param bInConsumePointerInput boolean
function UCommonUserWidget:SetConsumePointerInput(bInConsumePointerInput) end
---@param ActionBinding FUIActionBindingHandle
function UCommonUserWidget:RemoveUIAction(ActionBinding) end
function UCommonUserWidget:RemoveAllUIActionBinding() end
---@param MappingContext UInputMappingContext
---@param ShouldDisplayInActionBar boolean
function UCommonUserWidget:RegisterUIActionsFromMappingContext(MappingContext, ShouldDisplayInActionBar) end
---@param EnhancedInputAction UInputAction
---@param ShouldDisplayInActionBar boolean
function UCommonUserWidget:RegisterUIAction(EnhancedInputAction, ShouldDisplayInActionBar) end
---@param AnalogScrollRecipient UWidget
function UCommonUserWidget:RegisterScrollRecipientExternal(AnalogScrollRecipient) end


---@class UCommonVideoPlayer : UWidget
---@field MediaPlayer UMediaPlayer
---@field SoundComponent UMediaSoundComponent
---@field Video UMediaSource
---@field bMatchSize boolean
---@field MediaTexture UMediaTexture
---@field VideoMaterial UMaterial
---@field VideoBrush FSlateBrush
local UCommonVideoPlayer = {}

---@param NewVideo UMediaSource
function UCommonVideoPlayer:SetVideo(NewVideo) end
---@param bInMatchSize boolean
function UCommonVideoPlayer:SetShouldMatchSize(bInMatchSize) end
---@param PlaybackRate float
function UCommonVideoPlayer:SetPlaybackRate(PlaybackRate) end
---@param bShouldLoopPlayback boolean
function UCommonVideoPlayer:SetLooping(bShouldLoopPlayback) end
---@param bInIsMuted boolean
function UCommonVideoPlayer:SetIsMuted(bInIsMuted) end
---@param PlaybackTime float
function UCommonVideoPlayer:Seek(PlaybackTime) end
function UCommonVideoPlayer:Reverse() end
function UCommonVideoPlayer:PlayFromStart() end
function UCommonVideoPlayer:Play() end
function UCommonVideoPlayer:Pause() end
function UCommonVideoPlayer:IsPlaying() end
function UCommonVideoPlayer:IsPaused() end
function UCommonVideoPlayer:IsMuted() end
function UCommonVideoPlayer:IsLooping() end
function UCommonVideoPlayer:GetVideoDuration() end
function UCommonVideoPlayer:GetPlaybackTime() end
function UCommonVideoPlayer:GetPlaybackRate() end
function UCommonVideoPlayer:Close() end


---@class UCommonVisibilitySwitcher : UOverlay
---@field ShownVisibility ESlateVisibility
---@field ActiveWidgetIndex int32
---@field bAutoActivateSlot boolean
---@field bActivateFirstSlotOnAdding boolean
local UCommonVisibilitySwitcher = {}

---@param Index int32
function UCommonVisibilitySwitcher:SetActiveWidgetIndex(Index) end
---@param Widget UWidget
function UCommonVisibilitySwitcher:SetActiveWidget(Widget) end
function UCommonVisibilitySwitcher:IsCurrentlySwitching() end
---@param bAllowWrapping boolean
function UCommonVisibilitySwitcher:IncrementActiveWidgetIndex(bAllowWrapping) end
function UCommonVisibilitySwitcher:GetActiveWidgetIndex() end
function UCommonVisibilitySwitcher:GetActiveWidget() end
---@param bAllowWrapping boolean
function UCommonVisibilitySwitcher:DecrementActiveWidgetIndex(bAllowWrapping) end
function UCommonVisibilitySwitcher:DeactivateVisibleSlot() end
function UCommonVisibilitySwitcher:ActivateVisibleSlot() end


---@class UCommonVisibilitySwitcherSlot : UOverlaySlot
local UCommonVisibilitySwitcherSlot = {}


---@class UCommonVisualAttachment : USizeBox
---@field ContentAnchor FVector2D
local UCommonVisualAttachment = {}



---@class UCommonWidgetCarousel : UPanelWidget
---@field ActiveWidgetIndex int32
---@field MoveSpeed float
---@field bCacheChildren boolean
---@field OnCurrentPageIndexChanged FCommonWidgetCarouselOnCurrentPageIndexChanged
local UCommonWidgetCarousel = {}

---@param InMoveSpeed float
function UCommonWidgetCarousel:SetMoveSpeed(InMoveSpeed) end
---@param InCacheChildren boolean
function UCommonWidgetCarousel:SetCacheChildren(InCacheChildren) end
---@param Index int32
function UCommonWidgetCarousel:SetActiveWidgetIndex(Index) end
---@param Widget UWidget
function UCommonWidgetCarousel:SetActiveWidget(Widget) end
function UCommonWidgetCarousel:PreviousPage() end
function UCommonWidgetCarousel:NextPage() end
---@param Index int32
function UCommonWidgetCarousel:GetWidgetAtIndex(Index) end
function UCommonWidgetCarousel:GetMoveSpeed() end
function UCommonWidgetCarousel:GetCacheChildren() end
function UCommonWidgetCarousel:GetActiveWidgetIndex() end
function UCommonWidgetCarousel:EndAutoScrolling() end
---@param ScrollInterval float
function UCommonWidgetCarousel:BeginAutoScrolling(ScrollInterval) end


---@class UCommonWidgetCarouselNavBar : UWidget
---@field ButtonWidgetType TSubclassOf<UCommonButtonBase>
---@field ButtonPadding FMargin
---@field LinkedCarousel UCommonWidgetCarousel
---@field ButtonGroup UCommonButtonGroupBase
---@field Buttons TArray<UCommonButtonBase>
local UCommonWidgetCarouselNavBar = {}

---@param CommonCarousel UCommonWidgetCarousel
function UCommonWidgetCarouselNavBar:SetLinkedCarousel(CommonCarousel) end
---@param CommonCarousel UCommonWidgetCarousel
---@param PageIndex int32
function UCommonWidgetCarouselNavBar:HandlePageChanged(CommonCarousel, PageIndex) end
---@param AssociatedButton UCommonButtonBase
---@param ButtonIndex int32
function UCommonWidgetCarouselNavBar:HandleButtonClicked(AssociatedButton, ButtonIndex) end


---@class UCommonWidgetGroupBase : UObject
local UCommonWidgetGroupBase = {}

---@param InWidget UWidget
function UCommonWidgetGroupBase:RemoveWidget(InWidget) end
function UCommonWidgetGroupBase:RemoveAll() end
---@param Widgets TArray<UWidget>
function UCommonWidgetGroupBase:AddWidgets(Widgets) end
---@param InWidget UWidget
function UCommonWidgetGroupBase:AddWidget(InWidget) end


---@class UDEPRECATED_UCommonVisibilityWidgetBase : UCommonBorder
---@field VisibilityControls TMap<FName, boolean>
---@field bShowForGamepad boolean
---@field bShowForMouseAndKeyboard boolean
---@field bShowForTouch boolean
---@field VisibleType ESlateVisibility
---@field HiddenType ESlateVisibility
local UDEPRECATED_UCommonVisibilityWidgetBase = {}

function UDEPRECATED_UCommonVisibilityWidgetBase:GetRegisteredPlatforms() end


---@class ULoadGuardSlot : UPanelSlot
---@field Padding FMargin
---@field HorizontalAlignment EHorizontalAlignment
---@field VerticalAlignment EVerticalAlignment
local ULoadGuardSlot = {}

---@param InVerticalAlignment EVerticalAlignment
function ULoadGuardSlot:SetVerticalAlignment(InVerticalAlignment) end
---@param InPadding FMargin
function ULoadGuardSlot:SetPadding(InPadding) end
---@param InHorizontalAlignment EHorizontalAlignment
function ULoadGuardSlot:SetHorizontalAlignment(InHorizontalAlignment) end


---@class UWidgetLockedStateRegistration : UWidgetBinaryStateRegistration
local UWidgetLockedStateRegistration = {}


