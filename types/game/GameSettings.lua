---@meta

---@class FGameSettingClassExtensions
---@field Extensions TArray<TSoftClassPtr<UGameSettingDetailExtension>>
local FGameSettingClassExtensions = {}



---@class FGameSettingFilterState
---@field bIncludeDisabled boolean
---@field bIncludeHidden boolean
---@field bIncludeResetable boolean
---@field bIncludeNestedPages boolean
---@field SettingRootList TArray<UGameSetting>
---@field SettingAllowList TArray<UGameSetting>
local FGameSettingFilterState = {}



---@class FGameSettingNameExtensions
---@field bIncludeClassDefaultExtensions boolean
---@field Extensions TArray<TSoftClassPtr<UGameSettingDetailExtension>>
local FGameSettingNameExtensions = {}



---@class IGameSettingActionInterface : IInterface
local IGameSettingActionInterface = {}

---@param ActionTag FGameplayTag
---@param InSetting UGameSetting
function IGameSettingActionInterface:ExecuteActionForSetting(ActionTag, InSetting) end


---@class UGameResponsivePanel : UPanelWidget
---@field bCanStackVertically boolean
local UGameResponsivePanel = {}

---@param Content UWidget
function UGameResponsivePanel:AddChildToGameResponsivePanel(Content) end


---@class UGameResponsivePanelSlot : UPanelSlot
local UGameResponsivePanelSlot = {}


---@class UGameSetting : UObject
---@field LocalPlayer ULocalPlayer
---@field SettingParent UGameSetting
---@field OwningRegistry UGameSettingRegistry
local UGameSetting = {}

function UGameSetting:GetWarningRichText() end
function UGameSetting:GetTags() end
function UGameSetting:GetDynamicDetails() end
function UGameSetting:GetDisplayNameVisibility() end
function UGameSetting:GetDisplayName() end
function UGameSetting:GetDevName() end
function UGameSetting:GetDescriptionRichText() end


---@class UGameSettingAction : UGameSetting
local UGameSettingAction = {}


---@class UGameSettingCollection : UGameSetting
---@field Settings TArray<UGameSetting>
local UGameSettingCollection = {}



---@class UGameSettingCollectionPage : UGameSettingCollection
local UGameSettingCollectionPage = {}


---@class UGameSettingDetailExtension : UUserWidget
---@field Setting UGameSetting
local UGameSettingDetailExtension = {}

---@param InSetting UGameSetting
function UGameSettingDetailExtension:OnSettingValueChanged(InSetting) end
---@param InSetting UGameSetting
function UGameSettingDetailExtension:OnSettingAssigned(InSetting) end


---@class UGameSettingDetailView : UUserWidget
---@field VisualData UGameSettingVisualData
---@field ExtensionWidgetPool FUserWidgetPool
---@field CurrentSetting UGameSetting
---@field Text_SettingName UCommonTextBlock
---@field RichText_Description UCommonRichTextBlock
---@field RichText_DynamicDetails UCommonRichTextBlock
---@field RichText_WarningDetails UCommonRichTextBlock
---@field RichText_DisabledDetails UCommonRichTextBlock
---@field Box_DetailsExtension UVerticalBox
local UGameSettingDetailView = {}



---@class UGameSettingListEntryBase : UCommonUserWidget
---@field Setting UGameSetting
---@field Background UUserWidget
local UGameSettingListEntryBase = {}

function UGameSettingListEntryBase:GetPrimaryGamepadFocusWidget() end


---@class UGameSettingListEntrySetting_Action : UGameSettingListEntry_Setting
---@field ActionSetting UGameSettingAction
---@field Button_Action UCommonButtonBase
local UGameSettingListEntrySetting_Action = {}

---@param ActionText FText
function UGameSettingListEntrySetting_Action:OnSettingAssigned(ActionText) end


---@class UGameSettingListEntrySetting_Discrete : UGameSettingListEntry_Setting
---@field DiscreteSetting UGameSettingValueDiscrete
---@field Panel_Value UPanelWidget
---@field Rotator_SettingValue UGameSettingRotator
---@field Button_Decrease UCommonButtonBase
---@field Button_Increase UCommonButtonBase
local UGameSettingListEntrySetting_Discrete = {}



---@class UGameSettingListEntrySetting_Navigation : UGameSettingListEntry_Setting
---@field CollectionSetting UGameSettingCollectionPage
---@field Button_Navigate UCommonButtonBase
local UGameSettingListEntrySetting_Navigation = {}

---@param ActionText FText
function UGameSettingListEntrySetting_Navigation:OnSettingAssigned(ActionText) end


---@class UGameSettingListEntrySetting_Scalar : UGameSettingListEntry_Setting
---@field ScalarSetting UGameSettingValueScalar
---@field Panel_Value UPanelWidget
---@field Slider_SettingValue UAnalogSlider
---@field Text_SettingValue UCommonTextBlock
local UGameSettingListEntrySetting_Scalar = {}

---@param Value float
function UGameSettingListEntrySetting_Scalar:OnValueChanged(Value) end
---@param DefaultValue float
function UGameSettingListEntrySetting_Scalar:OnDefaultValueChanged(DefaultValue) end
---@param Value float
function UGameSettingListEntrySetting_Scalar:HandleSliderValueChanged(Value) end
function UGameSettingListEntrySetting_Scalar:HandleSliderCaptureEnded() end


---@class UGameSettingListEntry_Setting : UGameSettingListEntryBase
---@field Text_SettingName UCommonTextBlock
local UGameSettingListEntry_Setting = {}



---@class UGameSettingListView : UListView
---@field VisualData UGameSettingVisualData
local UGameSettingListView = {}



---@class UGameSettingPanel : UCommonUserWidget
---@field Registry UGameSettingRegistry
---@field VisibleSettings TArray<UGameSetting>
---@field LastHoveredOrSelectedSetting UGameSetting
---@field FilterState FGameSettingFilterState
---@field FilterNavigationStack TArray<FGameSettingFilterState>
---@field ListView_Settings UGameSettingListView
---@field Details_Settings UGameSettingDetailView
---@field BP_OnExecuteNamedAction FGameSettingPanelBP_OnExecuteNamedAction
local UGameSettingPanel = {}

---@param Setting UGameSetting
---@param Action FGameplayTag
function UGameSettingPanel:OnExecuteNamedActionBP__DelegateSignature(Setting, Action) end


---@class UGameSettingPressAnyKey : UCommonActivatableWidget
local UGameSettingPressAnyKey = {}


---@class UGameSettingRegistry : UObject
---@field TopLevelSettings TArray<UGameSetting>
---@field RegisteredSettings TArray<UGameSetting>
---@field OwningLocalPlayer ULocalPlayer
local UGameSettingRegistry = {}



---@class UGameSettingRotator : UCommonRotator
local UGameSettingRotator = {}

---@param DefaultOptionIndex int32
function UGameSettingRotator:BP_OnDefaultOptionSpecified(DefaultOptionIndex) end


---@class UGameSettingScreen : UCommonActivatableWidget
---@field Settings_Panel UGameSettingPanel
---@field Registry UGameSettingRegistry
local UGameSettingScreen = {}

---@param bSettingsDirty boolean
function UGameSettingScreen:OnSettingsDirtyStateChanged(bSettingsDirty) end
---@param SettingDevNames TArray<FName>
function UGameSettingScreen:NavigateToSettings(SettingDevNames) end
---@param SettingDevName FName
function UGameSettingScreen:NavigateToSetting(SettingDevName) end
function UGameSettingScreen:HaveSettingsBeenChanged() end
---@param SettingDevName FName
---@param HasAnySettings boolean
function UGameSettingScreen:GetSettingCollection(SettingDevName, HasAnySettings) end
function UGameSettingScreen:CancelChanges() end
function UGameSettingScreen:AttemptToPopNavigation() end
function UGameSettingScreen:ApplyChanges() end


---@class UGameSettingValue : UGameSetting
local UGameSettingValue = {}


---@class UGameSettingValueDiscrete : UGameSettingValue
local UGameSettingValueDiscrete = {}

function UGameSettingValueDiscrete:GetDiscreteOptions() end
function UGameSettingValueDiscrete:GetDiscreteOptionIndex() end
function UGameSettingValueDiscrete:GetDiscreteOptionDefaultIndex() end


---@class UGameSettingValueDiscreteDynamic : UGameSettingValueDiscrete
local UGameSettingValueDiscreteDynamic = {}


---@class UGameSettingValueDiscreteDynamic_Bool : UGameSettingValueDiscreteDynamic
local UGameSettingValueDiscreteDynamic_Bool = {}


---@class UGameSettingValueDiscreteDynamic_Color : UGameSettingValueDiscreteDynamic
local UGameSettingValueDiscreteDynamic_Color = {}


---@class UGameSettingValueDiscreteDynamic_Enum : UGameSettingValueDiscreteDynamic
local UGameSettingValueDiscreteDynamic_Enum = {}


---@class UGameSettingValueDiscreteDynamic_Number : UGameSettingValueDiscreteDynamic
local UGameSettingValueDiscreteDynamic_Number = {}


---@class UGameSettingValueDiscreteDynamic_Vector2D : UGameSettingValueDiscreteDynamic
local UGameSettingValueDiscreteDynamic_Vector2D = {}


---@class UGameSettingValueScalar : UGameSettingValue
local UGameSettingValueScalar = {}


---@class UGameSettingValueScalarDynamic : UGameSettingValueScalar
local UGameSettingValueScalarDynamic = {}


---@class UGameSettingVisualData : UDataAsset
---@field EntryWidgetForClass TMap<TSubclassOf<UGameSetting>, TSubclassOf<UGameSettingListEntryBase>>
---@field EntryWidgetForName TMap<FName, TSubclassOf<UGameSettingListEntryBase>>
---@field ExtensionsForClasses TMap<TSubclassOf<UGameSetting>, FGameSettingClassExtensions>
---@field ExtensionsForName TMap<FName, FGameSettingNameExtensions>
local UGameSettingVisualData = {}



---@class UKeyAlreadyBoundWarning : UGameSettingPressAnyKey
---@field WarningText UTextBlock
---@field CancelText UTextBlock
local UKeyAlreadyBoundWarning = {}



