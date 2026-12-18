---@meta

---@class FMVVMAvailableBinding
---@field BindingName FMVVMBindingName
---@field bIsReadable boolean
---@field bIsWritable boolean
---@field bHasNotify boolean
local FMVVMAvailableBinding = {}



---@class FMVVMBindingName
---@field BindingName FName
local FMVVMBindingName = {}



---@class FMVVMCompiledBindingLibrary
---@field FieldPaths TArray<FMVVMCompiledLoadedPropertyOrFunctionIndex>
---@field CompiledFields TArray<FMVVMVCompiledFields>
---@field CompiledFieldNames TArray<FName>
local FMVVMCompiledBindingLibrary = {}



---@class FMVVMCompiledLoadedPropertyOrFunctionIndex
---@field Index int16
---@field bIsObjectProperty boolean
---@field bIsScriptStructProperty boolean
---@field bIsProperty boolean
local FMVVMCompiledLoadedPropertyOrFunctionIndex = {}



---@class FMVVMEventField
local FMVVMEventField = {}


---@class FMVVMVCompiledBinding
---@field SourceFieldPath FMVVMVCompiledFieldPath
---@field DestinationFieldPath FMVVMVCompiledFieldPath
---@field ConversionFunctionFieldPath FMVVMVCompiledFieldPath
---@field Type uint8
local FMVVMVCompiledBinding = {}



---@class FMVVMVCompiledFieldId
---@field FieldIdIndex int16
local FMVVMVCompiledFieldId = {}



---@class FMVVMVCompiledFieldPath
---@field StartIndex int16
---@field Num int16
local FMVVMVCompiledFieldPath = {}



---@class FMVVMVCompiledFields
---@field ClassOrScriptStruct UStruct
---@field LibraryStartIndex int16
---@field NumberOfProperties int16
---@field NumberOfFunctions int16
local FMVVMVCompiledFields = {}



---@class FMVVMViewClass_Binding
---@field Binding FMVVMVCompiledBinding
---@field Flags uint8
---@field ExecutionMode EMVVMExecutionMode
---@field SourceBitField uint64
local FMVVMViewClass_Binding = {}



---@class FMVVMViewClass_BindingKey
---@field Index int32
local FMVVMViewClass_BindingKey = {}



---@class FMVVMViewClass_CompiledBinding
---@field FieldId FMVVMVCompiledFieldId
---@field SourcePropertyName FName
---@field Binding FMVVMVCompiledBinding
---@field ExecutionMode EMVVMExecutionMode
---@field EvaluateSourceCreatorIndex int8
---@field Flags uint8
local FMVVMViewClass_CompiledBinding = {}



---@class FMVVMViewClass_CompiledEvent
---@field FieldPath FMVVMVCompiledFieldPath
---@field FunctionName FName
---@field SourceName FName
local FMVVMViewClass_CompiledEvent = {}



---@class FMVVMViewClass_Condition
---@field UserWidgetFunctionName FName
---@field SourceToReevaluate FMVVMViewClass_SourceKey
---@field SourceBitField uint64
local FMVVMViewClass_Condition = {}



---@class FMVVMViewClass_ConditionKey
---@field Index int32
local FMVVMViewClass_ConditionKey = {}



---@class FMVVMViewClass_EvaluateBindingKey
---@field Index int32
local FMVVMViewClass_EvaluateBindingKey = {}



---@class FMVVMViewClass_EvaluateSource
---@field ParentFieldId FFieldNotificationId
---@field ParentSource FMVVMViewClass_SourceKey
---@field ToEvaluate FMVVMViewClass_SourceKey
local FMVVMViewClass_EvaluateSource = {}



---@class FMVVMViewClass_Event
---@field FieldPath FMVVMVCompiledFieldPath
---@field UserWidgetFunctionName FName
---@field SourceToReevaluate FMVVMViewClass_SourceKey
---@field SourceBitField uint64
local FMVVMViewClass_Event = {}



---@class FMVVMViewClass_EventKey
---@field Index int32
local FMVVMViewClass_EventKey = {}



---@class FMVVMViewClass_FieldId
---@field FieldName FName
local FMVVMViewClass_FieldId = {}



---@class FMVVMViewClass_Source
---@field ExpectedSourceType UClass
---@field Resolver UMVVMViewModelContextResolver
---@field GlobalViewModelInstance FMVVMViewModelContext
---@field FieldPath FMVVMVCompiledFieldPath
---@field PropertyName FName
---@field FieldToRegisterTo TArray<FMVVMViewClass_FieldId>
---@field Bindings TArray<FMVVMViewClass_SourceBinding>
---@field Conditions TArray<FMVVMViewClass_SourceCondition>
---@field Flags uint16
local FMVVMViewClass_Source = {}



---@class FMVVMViewClass_SourceBinding
---@field FieldId FFieldNotificationId
---@field BindingKey FMVVMViewClass_BindingKey
---@field Flags uint8
local FMVVMViewClass_SourceBinding = {}



---@class FMVVMViewClass_SourceCondition
---@field FieldId FFieldNotificationId
---@field ConditionKey FMVVMViewClass_ConditionKey
local FMVVMViewClass_SourceCondition = {}



---@class FMVVMViewClass_SourceCreator
---@field ExpectedSourceType UClass
---@field Resolver UMVVMViewModelContextResolver
---@field GlobalViewModelInstance FMVVMViewModelContext
---@field FieldPath FMVVMVCompiledFieldPath
---@field PropertyName FName
---@field ParentSourceName FName
---@field Flags uint8
local FMVVMViewClass_SourceCreator = {}



---@class FMVVMViewClass_SourceKey
---@field Index int32
local FMVVMViewClass_SourceKey = {}



---@class FMVVMViewModelCollection
---@field ViewModelInstances TArray<FMVVMViewModelContextInstance>
local FMVVMViewModelCollection = {}



---@class FMVVMViewModelContext
---@field ContextClass TSubclassOf<UMVVMViewModelBase>
---@field ContextName FName
local FMVVMViewModelContext = {}



---@class FMVVMViewModelContextInstance
---@field Context FMVVMViewModelContext
---@field Instance UMVVMViewModelBase
local FMVVMViewModelContextInstance = {}



---@class FMVVMViewSource
---@field Source UObject
---@field SourceName FName
---@field RegisteredCount int32
---@field bCreatedSource boolean
---@field bBindingsInitialized boolean
---@field bSetManually boolean
---@field bAssignedToUserWidgetProperty boolean
local FMVVMViewSource = {}



---@class FMVVMView_Source
---@field Source UObject
---@field ClassKey FMVVMViewClass_SourceKey
---@field RegisteredCount int32
---@field bSourceInitialized boolean
---@field bBindingsInitialized boolean
---@field bSetManually boolean
---@field bAssignedToUserWidgetProperty boolean
local FMVVMView_Source = {}



---@class FMVVMView_SourceKey
---@field Index int32
local FMVVMView_SourceKey = {}



---@class UDEPRECATED_MVVMViewModelBlueprintGeneratedClass : UBlueprintGeneratedClass
local UDEPRECATED_MVVMViewModelBlueprintGeneratedClass = {}


---@class UDefault__MVVMInstancedViewModelGeneratedClass
local UDefault__MVVMInstancedViewModelGeneratedClass = {}


---@class UDefault__MVVMViewModelBlueprintGeneratedClass
local UDefault__MVVMViewModelBlueprintGeneratedClass = {}


---@class UMVVMBindingSubsystem : UEngineSubsystem
local UMVVMBindingSubsystem = {}


---@class UMVVMBlueprintLibrary : UBlueprintFunctionLibrary
local UMVVMBlueprintLibrary = {}

---@param Widget UUserWidget
---@param ViewModel TScriptInterface<INotifyFieldValueChanged>
function UMVVMBlueprintLibrary:SetViewModelByClass(Widget, ViewModel) end


---@class UMVVMConversionLibrary : UBlueprintFunctionLibrary
local UMVVMConversionLibrary = {}

---@param bIsVisible boolean
---@param TrueVisibility ESlateVisibility
---@param FalseVisibility ESlateVisibility
function UMVVMConversionLibrary:Conv_BoolToSlateVisibility(bIsVisible, TrueVisibility, FalseVisibility) end


---@class UMVVMFontConversionLibrary : UBlueprintFunctionLibrary
local UMVVMFontConversionLibrary = {}

---@param Font FSlateFontInfo
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value FColor
function UMVVMFontConversionLibrary:Conv_SetVectorParameterMID_FColor(Font, Material, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value FLinearColor
function UMVVMFontConversionLibrary:Conv_SetVectorParameterMID(Font, Material, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param ParameterName FName
---@param Value FColor
function UMVVMFontConversionLibrary:Conv_SetVectorParameter_FColor(Font, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param ParameterName FName
---@param Value FLinearColor
function UMVVMFontConversionLibrary:Conv_SetVectorParameter(Font, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value UTexture
function UMVVMFontConversionLibrary:Conv_SetTextureParameterMID(Font, Material, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param ParameterName FName
---@param Value UTexture
function UMVVMFontConversionLibrary:Conv_SetTextureParameter(Font, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value float
function UMVVMFontConversionLibrary:Conv_SetScalarParameterMID(Font, Material, ParameterName, Value) end
---@param Font FSlateFontInfo
---@param ParameterName FName
---@param Value float
function UMVVMFontConversionLibrary:Conv_SetScalarParameter(Font, ParameterName, Value) end


---@class UMVVMGameSubsystem : UGameInstanceSubsystem
---@field ViewModelCollection UMVVMViewModelCollectionObject
local UMVVMGameSubsystem = {}

function UMVVMGameSubsystem:GetViewModelCollection() end


---@class UMVVMInstancedViewModelGeneratedClass : UBlueprintGeneratedClass
---@field OnRepFunctionToLink TArray<UFunction>
local UMVVMInstancedViewModelGeneratedClass = {}



---@class UMVVMPanelWidgetViewExtension : UMVVMViewExtension
---@field OnItemsChanged FMVVMPanelWidgetViewExtensionOnItemsChanged
---@field PanelWidget UPanelWidget
---@field ClassExtension UMVVMViewPanelWidgetClassExtension
local UMVVMPanelWidgetViewExtension = {}

function UMVVMPanelWidgetViewExtension:OnItemsChanged__DelegateSignature() end
---@param InItems TArray<UObject>
function UMVVMPanelWidgetViewExtension:BP_SetItems(InItems) end


---@class UMVVMSlateBrushConversionLibrary : UBlueprintFunctionLibrary
local UMVVMSlateBrushConversionLibrary = {}

---@param Brush FSlateBrush
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value FColor
function UMVVMSlateBrushConversionLibrary:Conv_SetVectorParameterMID_FColor(Brush, Material, ParameterName, Value) end
---@param Brush FSlateBrush
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value FLinearColor
function UMVVMSlateBrushConversionLibrary:Conv_SetVectorParameterMID(Brush, Material, ParameterName, Value) end
---@param Brush FSlateBrush
---@param ParameterName FName
---@param Value FColor
function UMVVMSlateBrushConversionLibrary:Conv_SetVectorParameter_FColor(Brush, ParameterName, Value) end
---@param Brush FSlateBrush
---@param ParameterName FName
---@param Value FLinearColor
function UMVVMSlateBrushConversionLibrary:Conv_SetVectorParameter(Brush, ParameterName, Value) end
---@param Brush FSlateBrush
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value UTexture
function UMVVMSlateBrushConversionLibrary:Conv_SetTextureParameterMID(Brush, Material, ParameterName, Value) end
---@param Brush FSlateBrush
---@param ParameterName FName
---@param Value UTexture
function UMVVMSlateBrushConversionLibrary:Conv_SetTextureParameter(Brush, ParameterName, Value) end
---@param Brush FSlateBrush
---@param Material UMaterialInterface
---@param ParameterName FName
---@param Value float
function UMVVMSlateBrushConversionLibrary:Conv_SetScalarParameterMID(Brush, Material, ParameterName, Value) end
---@param Brush FSlateBrush
---@param ParameterName FName
---@param Value float
function UMVVMSlateBrushConversionLibrary:Conv_SetScalarParameter(Brush, ParameterName, Value) end


---@class UMVVMSubsystem : UEngineSubsystem
local UMVVMSubsystem = {}

---@param UserWidget UUserWidget
function UMVVMSubsystem:K2_GetViewFromUserWidget(UserWidget) end
---@param Class UClass
---@param Accessor UClass
function UMVVMSubsystem:K2_GetAvailableBindings(Class, Accessor) end
---@param Class UClass
---@param BindingName FMVVMBindingName
---@param Accessor UClass
function UMVVMSubsystem:K2_GetAvailableBinding(Class, BindingName, Accessor) end
---@param Operation EMVVMConditionOperation
---@param Value float
---@param CompareValue float
---@param CompareMaxValue float
function UMVVMSubsystem:K2_CompareFloatValues(Operation, Value, CompareValue, CompareMaxValue) end
function UMVVMSubsystem:GetGlobalViewModelCollection() end
---@param WidgetTree UWidgetTree
---@param ViewWidget UWidget
function UMVVMSubsystem:DoesWidgetTreeContainedWidget(WidgetTree, ViewWidget) end


---@class UMVVMView : UUserWidgetExtension
---@field GeneratedViewClass UMVVMViewClass
---@field Sources TArray<FMVVMView_Source>
---@field Extensions TArray<UMVVMViewExtension>
---@field ValidSources uint64
---@field NumberOfSourceWithTickBinding uint8
---@field bLogBinding boolean
---@field bConstructed boolean
---@field bSourcesInitialized boolean
---@field bBindingsInitialized boolean
---@field bEventsInitialized boolean
---@field bHasDefaultTickBinding boolean
local UMVVMView = {}

function UMVVMView:UninitializeSources() end
function UMVVMView:UninitializeEvents() end
function UMVVMView:UninitializeBindings() end
---@param NewValue TScriptInterface<INotifyFieldValueChanged>
function UMVVMView:SetViewModelByClass(NewValue) end
---@param ViewModelName FName
---@param ViewModel TScriptInterface<INotifyFieldValueChanged>
function UMVVMView:SetViewModel(ViewModelName, ViewModel) end
function UMVVMView:InitializeSources() end
function UMVVMView:InitializeEvents() end
function UMVVMView:InitializeBindings() end
---@param ViewModelName FName
function UMVVMView:GetViewModel(ViewModelName) end
---@param ViewModelName FName
function UMVVMView:ExecuteViewModelBindings(ViewModelName) end
---@param EventKey int32
function UMVVMView:AreSourcesValidForEvent(EventKey) end
---@param BindingKey int32
function UMVVMView:AreSourcesValidForBinding(BindingKey) end
function UMVVMView:AreSourcesInitialized() end
function UMVVMView:AreEventsInitialized() end
function UMVVMView:AreBindingsInitialized() end


---@class UMVVMViewClass : UWidgetBlueprintGeneratedClassExtension
---@field Sources TArray<FMVVMViewClass_Source>
---@field Bindings TArray<FMVVMViewClass_Binding>
---@field EvaluateSources TArray<FMVVMViewClass_EvaluateSource>
---@field Events TArray<FMVVMViewClass_Event>
---@field Conditions TArray<FMVVMViewClass_Condition>
---@field ViewClassExtensions TArray<UMVVMViewClassExtension>
---@field BindingLibrary FMVVMCompiledBindingLibrary
---@field OptionalSources uint64
---@field bInitializeSourcesOnConstruct boolean
---@field bInitializeBindingsOnConstruct boolean
---@field bInitializeEventsOnConstruct boolean
---@field bListenToViewModelCollectionChanged boolean
---@field bCreateViewWithoutBindings boolean
local UMVVMViewClass = {}



---@class UMVVMViewClassExtension : UObject
local UMVVMViewClassExtension = {}


---@class UMVVMViewExtension : UObject
local UMVVMViewExtension = {}


---@class UMVVMViewListViewBaseClassExtension : UMVVMViewClassExtension
---@field WidgetName FName
---@field EntryViewModelName FName
---@field WidgetPath FMVVMVCompiledFieldPath
local UMVVMViewListViewBaseClassExtension = {}



---@class UMVVMViewModelBase : UObject
local UMVVMViewModelBase = {}

---@param OldValue int32
---@param NewValue int32
function UMVVMViewModelBase:K2_SetPropertyValue(OldValue, NewValue) end
---@param FieldId FFieldNotificationId
---@param Delegate FK2_RemoveFieldValueChangedDelegateDelegate
function UMVVMViewModelBase:K2_RemoveFieldValueChangedDelegate(FieldId, Delegate) end
---@param FieldId FFieldNotificationId
function UMVVMViewModelBase:K2_BroadcastFieldValueChanged(FieldId) end
---@param FieldId FFieldNotificationId
---@param Delegate FK2_AddFieldValueChangedDelegateDelegate
function UMVVMViewModelBase:K2_AddFieldValueChangedDelegate(FieldId, Delegate) end


---@class UMVVMViewModelCollectionObject : UObject
---@field ViewModelCollection FMVVMViewModelCollection
local UMVVMViewModelCollectionObject = {}

---@param Context FMVVMViewModelContext
function UMVVMViewModelCollectionObject:RemoveViewModel(Context) end
---@param ViewModel UMVVMViewModelBase
function UMVVMViewModelCollectionObject:RemoveAllViewModelInstance(ViewModel) end
---@param Context FMVVMViewModelContext
function UMVVMViewModelCollectionObject:FindViewModelInstance(Context) end
---@param ViewModelClass TSubclassOf<UMVVMViewModelBase>
function UMVVMViewModelCollectionObject:FindFirstViewModelInstanceOfType(ViewModelClass) end
---@param Context FMVVMViewModelContext
---@param ViewModel UMVVMViewModelBase
function UMVVMViewModelCollectionObject:AddViewModelInstance(Context, ViewModel) end


---@class UMVVMViewModelContextResolver : UObject
local UMVVMViewModelContextResolver = {}

---@param ViewModel UObject
---@param View UMVVMView
function UMVVMViewModelContextResolver:K2_DestroyInstance(ViewModel, View) end
---@param ExpectedType UClass
---@param UserWidget UUserWidget
function UMVVMViewModelContextResolver:K2_CreateInstance(ExpectedType, UserWidget) end


---@class UMVVMViewPanelWidgetClassExtension : UMVVMViewClassExtension
---@field WidgetName FName
---@field EntryViewModelName FName
---@field EntryWidgetClass TSubclassOf<UUserWidget>
---@field SlotTemplate UPanelSlot
---@field PanelPropertyName FName
---@field EntryViewModelClass UClass
---@field WidgetPath FMVVMVCompiledFieldPath
local UMVVMViewPanelWidgetClassExtension = {}



