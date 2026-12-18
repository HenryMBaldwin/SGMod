---@meta

---@class APCGBuilderVolume : AVolume
local APCGBuilderVolume = {}


---@class APCGIsolatedActor : AActor
---@field Data FPCGDataCollection
---@field Origin TSoftObjectPtr<AActor>
local APCGIsolatedActor = {}



---@class APCGPartitionActor : APartitionActor
---@field PCGGuid FGuid
---@field LocalToOriginal TMap<UPCGComponent, TSoftObjectPtr<UPCGComponent>>
---@field LoadedPreviewComponents TMap<UPCGComponent, TSoftObjectPtr<UPCGComponent>>
---@field PCGGridSize uint32
---@field bUse2DGrid boolean
---@field RuntimeGridDescriptorHash uint32
local APCGPartitionActor = {}

---@param LocalComponent UPCGComponent
function APCGPartitionActor:GetOriginalComponent(LocalComponent) end
---@param OriginalComponent UPCGComponent
function APCGPartitionActor:GetLocalComponent(OriginalComponent) end
function APCGPartitionActor:BP_GetPCGGridSize() end


---@class APCGUnitTestDummyActor : AActor
---@field IntProperty int32
---@field FloatProperty float
---@field Int64Property int64
---@field DoubleProperty double
---@field BoolProperty boolean
---@field NameProperty FName
---@field StringProperty FString
---@field EnumProperty EPCGUnitTestDummyEnum
---@field VectorProperty FVector
---@field Vector4Property FVector4
---@field TransformProperty FTransform
---@field RotatorProperty FRotator
---@field QuatProperty FQuat
---@field SoftObjectPathProperty FSoftObjectPath
---@field SoftClassPathProperty FSoftClassPath
---@field ClassProperty TSubclassOf<AActor>
---@field ObjectProperty UPCGDummyGetPropertyTest
---@field Vector2Property FVector2D
---@field ColorProperty FColor
---@field LinearColorProperty FLinearColor
---@field PCGColorProperty FPCGTestMyColorStruct
---@field ArrayOfIntsProperty TArray<int32>
---@field ArrayOfVectorsProperty TArray<FVector>
---@field ArrayOfStructsProperty TArray<FPCGTestMyColorStruct>
---@field ArrayOfObjectsProperty TArray<UPCGDummyGetPropertyTest>
---@field DummyStruct FPCGDummyGetPropertyStruct
---@field SetOfIntsProperty TArray<int32>
local APCGUnitTestDummyActor = {}



---@class APCGVolume : AVolume
---@field PCGComponent UPCGComponent
local APCGVolume = {}



---@class APCGWorldActor : AActor
---@field PartitionGridSize uint32
---@field LandscapeCacheObject UPCGLandscapeCache
---@field bTreatPlayerControllersAsGenerationSources boolean
---@field bEnableWorldPartitionGenerationSources boolean
local APCGWorldActor = {}

function APCGWorldActor:BP_GetPCGGridSize() end


---@class FDeterminismTestResult
---@field Index int64
---@field TestResultTitle FName
---@field TestResultName FString
---@field Seed int32
---@field DataTypesTested FPCGDataTypeIdentifier
---@field TestResults TMap<FName, EDeterminismLevel>
---@field AdditionalDetails TArray<FString>
---@field bFlagRaised boolean
local FDeterminismTestResult = {}



---@class FDynamicTrackedKeyInstanceData
---@field SelectionKey FPCGSelectionKey
---@field Settings TSoftObjectPtr<UPCGSettings>
---@field bValue boolean
local FDynamicTrackedKeyInstanceData = {}



---@class FEnumSelector
---@field Class UEnum
---@field Value int64
local FEnumSelector = {}



---@class FPCGActorPropertyOverride
---@field InputSource FPCGAttributePropertyInputSelector
---@field PropertyTarget FString
local FPCGActorPropertyOverride = {}



---@class FPCGActorSelectorSettings
---@field ActorFilter EPCGActorFilter
---@field bMustOverlapSelf boolean
---@field bIncludeChildren boolean
---@field IncludeIsolatedActors EPCGIsolatedActorIncludeFlag
---@field bDisableFilter boolean
---@field ActorSelection EPCGActorSelection
---@field ActorSelectionTag FName
---@field ActorSelectionClass TSubclassOf<AActor>
---@field ActorReferenceSelector FPCGAttributePropertyInputSelector
---@field bSelectMultiple boolean
---@field bIgnoreSelfAndChildren boolean
---@field bShowActorFilter boolean
---@field bShowIncludeChildren boolean
---@field bShowActorSelection boolean
---@field bShowActorSelectionClass boolean
---@field bShowSelectMultiple boolean
---@field bShowIgnoreSelfAndChildren boolean
local FPCGActorSelectorSettings = {}



---@class FPCGAlignPointsAxisSettings
---@field bApplyToAxis boolean
---@field SourceReferential EPCGAlignPointsAxisReferential
---@field TargetReferential EPCGAlignPointsAxisReferential
local FPCGAlignPointsAxisSettings = {}



---@class FPCGAnimBankDataRow : FTableRowBase
---@field Mesh USkeletalMesh
---@field Bank UAnimBank
---@field SequenceIndex uint32
local FPCGAnimBankDataRow = {}



---@class FPCGAssetCachedPins
---@field InputPins TArray<FPCGPinProperties>
---@field OutputPins TArray<FPCGPinProperties>
---@field bHasCachedPins boolean
local FPCGAssetCachedPins = {}



---@class FPCGAssetExporterParameters
---@field bOpenSaveDialog boolean
---@field AssetName FString
---@field AssetPath FString
---@field bSaveOnExportEnded boolean
local FPCGAssetExporterParameters = {}



---@class FPCGAttributeExtractorTestStruct
---@field DepthStruct FPCGAttributeExtractorTestStructDepth1
---@field Object UPCGAttributeExtractorTestObject
local FPCGAttributeExtractorTestStruct = {}



---@class FPCGAttributeExtractorTestStructDepth1
---@field Depth2Struct FPCGAttributeExtractorTestStructDepth2
---@field FloatValue float
local FPCGAttributeExtractorTestStructDepth1 = {}



---@class FPCGAttributeExtractorTestStructDepth2
---@field IntValue int32
local FPCGAttributeExtractorTestStructDepth2 = {}



---@class FPCGAttributeFilterThresholdSettings
---@field bInclusive boolean
---@field bUseConstantThreshold boolean
---@field ThresholdAttribute FPCGAttributePropertyInputSelector
---@field bUseSpatialQuery boolean
---@field bFilterEachInputWithEachFilterDataRespectively boolean
---@field AttributeTypes FPCGMetadataTypesConstantStruct
local FPCGAttributeFilterThresholdSettings = {}



---@class FPCGAttributeIdentifier
---@field Name FName
---@field MetadataDomain FPCGMetadataDomainID
local FPCGAttributeIdentifier = {}



---@class FPCGAttributePropertyInputSelector : FPCGAttributePropertySelector
local FPCGAttributePropertyInputSelector = {}


---@class FPCGAttributePropertyOutputNoSourceSelector : FPCGAttributePropertySelector
local FPCGAttributePropertyOutputNoSourceSelector = {}


---@class FPCGAttributePropertyOutputSelector : FPCGAttributePropertyOutputNoSourceSelector
local FPCGAttributePropertyOutputSelector = {}


---@class FPCGAttributePropertySelector
---@field Selection EPCGAttributePropertySelection
---@field DomainName FName
---@field AttributeName FName
---@field PropertyName FName
---@field ExtraNames TArray<FString>
---@field ExtraProperty EPCGExtraProperties
local FPCGAttributePropertySelector = {}



---@class FPCGBakeMeshAttributesParams
---@field Resolution FIntPoint
---@field Format ETextureRenderTargetFormat
---@field Attribute EPCGMeshAttribute
---@field Padding int32
---@field UVChannelIndex int32
local FPCGBakeMeshAttributesParams = {}



---@class FPCGBlueprintContextHandle
local FPCGBlueprintContextHandle = {}


---@class FPCGCollisionShape
---@field ShapeType EPCGCollisionShapeType
---@field BoxHalfExtent FVector
---@field SphereRadius float
---@field CapsuleRadius float
---@field CapsuleHalfHeight float
---@field ShapeRotation FRotator
local FPCGCollisionShape = {}



---@class FPCGComponentInstanceData : FActorComponentInstanceData
---@field SourceComponent UPCGComponent
local FPCGComponentInstanceData = {}



---@class FPCGComponentSelectorSettings
---@field ComponentSelection EPCGComponentSelection
---@field ComponentSelectionTag FName
---@field ComponentSelectionClass TSubclassOf<UActorComponent>
---@field bShowComponentSelection boolean
---@field bShowComponentSelectionClass boolean
local FPCGComponentSelectorSettings = {}



---@class FPCGComputeGraphs
---@field ComputeGraphs TArray<UPCGComputeGraph>
local FPCGComputeGraphs = {}



---@class FPCGContext
local FPCGContext = {}


---@class FPCGCrc
---@field Value uint32
---@field bValid boolean
local FPCGCrc = {}



---@class FPCGCustomHLSLParsedSource
---@field AttributeFunctions TArray<FPCGParsedAttributeFunction>
local FPCGCustomHLSLParsedSource = {}



---@class FPCGCustomSelectionKey
local FPCGCustomSelectionKey = {}


---@class FPCGDataAssetCachedPins
---@field CachedPins TArray<FPCGPinProperties>
---@field bHasCachedPins boolean
local FPCGDataAssetCachedPins = {}



---@class FPCGDataCollection
---@field TaggedData TArray<FPCGTaggedData>
---@field bCancelExecutionOnEmpty boolean
local FPCGDataCollection = {}



---@class FPCGDataLabels
---@field Labels TArray<FString>
local FPCGDataLabels = {}



---@class FPCGDataLayerReferenceSelector
---@field bAsInput boolean
---@field Attribute FPCGAttributePropertyInputSelector
---@field DataLayers TArray<TSoftObjectPtr<UDataLayerAsset>>
local FPCGDataLayerReferenceSelector = {}



---@class FPCGDataLayerSettings
---@field DataLayerSourceType EPCGDataLayerSource
---@field DataLayerReferenceAttribute FPCGAttributePropertyInputSelector
---@field IncludedDataLayers FPCGDataLayerReferenceSelector
---@field ExcludedDataLayers FPCGDataLayerReferenceSelector
---@field AddDataLayers FPCGDataLayerReferenceSelector
local FPCGDataLayerSettings = {}



---@class FPCGDataPtrWrapper
---@field Data UPCGData
local FPCGDataPtrWrapper = {}



---@class FPCGDataTableRowToParamDataTestStruct
---@field Name FName
---@field String FString
---@field I32 int32
---@field I64 int64
---@field F32 float
---@field F64 double
---@field v2 FVector2D
---@field V3 FVector
---@field V4 FVector4
---@field SoftPath FSoftObjectPath
local FPCGDataTableRowToParamDataTestStruct = {}



---@class FPCGDataToDebug
---@field Data UPCGData
---@field DataPendingInit UPCGData
---@field ProducerSettings TWeakObjectPtr<UPCGSettings>
---@field PinLabel FName
---@field PinLabelAlias FName
---@field Tags TSet<FString>
---@field AdditionalTags TSet<FString>
local FPCGDataToDebug = {}



---@class FPCGDataTypeBaseId
---@field Struct UScriptStruct
local FPCGDataTypeBaseId = {}



---@class FPCGDataTypeIdentifier
---@field Ids TArray<FPCGDataTypeBaseId>
---@field CustomSubtype int32
local FPCGDataTypeIdentifier = {}



---@class FPCGDataTypeInfo
local FPCGDataTypeInfo = {}


---@class FPCGDataTypeInfoComposite : FPCGDataTypeInfoSpatial
local FPCGDataTypeInfoComposite = {}


---@class FPCGDataTypeInfoConcrete : FPCGDataTypeInfoSpatial
local FPCGDataTypeInfoConcrete = {}


---@class FPCGDataTypeInfoDataView : FPCGDataTypeInfo
local FPCGDataTypeInfoDataView = {}


---@class FPCGDataTypeInfoDynamicMesh : FPCGDataTypeInfoConcrete
local FPCGDataTypeInfoDynamicMesh = {}


---@class FPCGDataTypeInfoLandscape : FPCGDataTypeInfoSurface
local FPCGDataTypeInfoLandscape = {}


---@class FPCGDataTypeInfoLandscapeSpline : FPCGDataTypeInfoPolyline
local FPCGDataTypeInfoLandscapeSpline = {}


---@class FPCGDataTypeInfoOther : FPCGDataTypeInfo
local FPCGDataTypeInfoOther = {}


---@class FPCGDataTypeInfoParam : FPCGDataTypeInfo
local FPCGDataTypeInfoParam = {}


---@class FPCGDataTypeInfoPoint : FPCGDataTypeInfoConcrete
local FPCGDataTypeInfoPoint = {}


---@class FPCGDataTypeInfoPolygon2D : FPCGDataTypeInfoPolyline
local FPCGDataTypeInfoPolygon2D = {}


---@class FPCGDataTypeInfoPolyline : FPCGDataTypeInfoConcrete
local FPCGDataTypeInfoPolyline = {}


---@class FPCGDataTypeInfoPrimitive : FPCGDataTypeInfoConcrete
local FPCGDataTypeInfoPrimitive = {}


---@class FPCGDataTypeInfoProxyForGPU : FPCGDataTypeInfo
local FPCGDataTypeInfoProxyForGPU = {}


---@class FPCGDataTypeInfoRawBuffer : FPCGDataTypeInfo
local FPCGDataTypeInfoRawBuffer = {}


---@class FPCGDataTypeInfoRenderTarget2D : FPCGDataTypeInfoTexture2DSingleBase
local FPCGDataTypeInfoRenderTarget2D = {}


---@class FPCGDataTypeInfoResource : FPCGDataTypeInfo
local FPCGDataTypeInfoResource = {}


---@class FPCGDataTypeInfoSettings : FPCGDataTypeInfo
local FPCGDataTypeInfoSettings = {}


---@class FPCGDataTypeInfoSpatial : FPCGDataTypeInfo
local FPCGDataTypeInfoSpatial = {}


---@class FPCGDataTypeInfoSpline : FPCGDataTypeInfoPolyline
local FPCGDataTypeInfoSpline = {}


---@class FPCGDataTypeInfoStaticMeshResource : FPCGDataTypeInfoResource
local FPCGDataTypeInfoStaticMeshResource = {}


---@class FPCGDataTypeInfoSurface : FPCGDataTypeInfoConcrete
local FPCGDataTypeInfoSurface = {}


---@class FPCGDataTypeInfoTexture2D : FPCGDataTypeInfoTexture2DSingleBase
local FPCGDataTypeInfoTexture2D = {}


---@class FPCGDataTypeInfoTexture2DArray : FPCGDataTypeInfoTexture2DBase
local FPCGDataTypeInfoTexture2DArray = {}


---@class FPCGDataTypeInfoTexture2DBase : FPCGDataTypeInfoSurface
local FPCGDataTypeInfoTexture2DBase = {}


---@class FPCGDataTypeInfoTexture2DSingleBase : FPCGDataTypeInfoTexture2DBase
local FPCGDataTypeInfoTexture2DSingleBase = {}


---@class FPCGDataTypeInfoVirtualTexture : FPCGDataTypeInfoSurface
local FPCGDataTypeInfoVirtualTexture = {}


---@class FPCGDataTypeInfoVolume : FPCGDataTypeInfoConcrete
local FPCGDataTypeInfoVolume = {}


---@class FPCGDataView
---@field ViewedData UPCGData
---@field Selection FPCGDataViewSelection
local FPCGDataView = {}



---@class FPCGDataViewCSVOutput
local FPCGDataViewCSVOutput = {}


---@class FPCGDataViewCSVParameters
---@field Output EPCGDataViewCSVOutput
---@field NameValueSeparator FString
---@field ValueDelimiter FString
---@field AttributeDelimiter FString
---@field bOmitDomain boolean
local FPCGDataViewCSVParameters = {}



---@class FPCGDataViewJsonOutput
local FPCGDataViewJsonOutput = {}


---@class FPCGDataViewJsonParameters
---@field AttributeLayout EPCGDataViewAttributeLayout
---@field bPrettyJson boolean
local FPCGDataViewJsonParameters = {}



---@class FPCGDataViewSelection
---@field bAllAttributes boolean
---@field bLimitByDomain boolean
---@field bIgnoreProperties boolean
---@field Attributes TArray<FPCGAttributePropertySelector>
---@field Domain FName
local FPCGDataViewSelection = {}



---@class FPCGDebugVisualizationSettings
---@field PointScale float
---@field ScaleMethod EPCGDebugVisScaleMethod
---@field PointMesh TSoftObjectPtr<UStaticMesh>
---@field MaterialOverride TSoftObjectPtr<UMaterialInterface>
local FPCGDebugVisualizationSettings = {}



---@class FPCGDefaultValueContainer
---@field ActivatedProperties TSet<FName>
---@field PropertyBag FInstancedPropertyBag
local FPCGDefaultValueContainer = {}



---@class FPCGDeltaBase
local FPCGDeltaBase = {}


---@class FPCGDeltaCollection
---@field Settings FPCGDeltaSettings
---@field Deltas TMap<FPCGDeltaKey, FInstancedStruct>
local FPCGDeltaCollection = {}



---@class FPCGDeltaKey
---@field Hash uint64
local FPCGDeltaKey = {}



---@class FPCGDeltaSettings
---@field KeyPolicy EPCGDataOverrideKeyPolicy
---@field AttributeName FName
---@field PinLabel FName
---@field KeyTarget EPCGSpatialKeyTarget
---@field SpatialTolerance double
local FPCGDeltaSettings = {}



---@class FPCGDeterminismSettings
---@field bNativeTests boolean
---@field bUseBlueprintDeterminismTest boolean
---@field DeterminismTestBlueprint TSubclassOf<UPCGDeterminismTestBlueprintBase>
local FPCGDeterminismSettings = {}



---@class FPCGDummyGetPropertyLevel2Struct
---@field DoubleArrayProperty TArray<double>
local FPCGDummyGetPropertyLevel2Struct = {}



---@class FPCGDummyGetPropertyStruct
---@field IntArrayProperty TArray<int32>
---@field FloatProperty float
---@field Level2Struct FPCGDummyGetPropertyLevel2Struct
local FPCGDummyGetPropertyStruct = {}



---@class FPCGDynamicPinContainer
---@field PinProperties TArray<FPCGPinProperties>
local FPCGDynamicPinContainer = {}



---@class FPCGFilterByAttributeThresholdSettings
---@field bUseConstantThreshold boolean
---@field ThresholdAttribute FPCGAttributePropertyInputSelector
---@field AttributeTypes FPCGMetadataTypesConstantStruct
local FPCGFilterByAttributeThresholdSettings = {}



---@class FPCGFilterByAttributeThresholdSettingsRange : FPCGFilterByAttributeThresholdSettings
---@field bInclusive boolean
local FPCGFilterByAttributeThresholdSettingsRange = {}



---@class FPCGGrammarSelection
---@field bGrammarAsAttribute boolean
---@field GrammarString FString
---@field GrammarAttribute FPCGAttributePropertyInputSelector
local FPCGGrammarSelection = {}



---@class FPCGGraphCommentNodeData
local FPCGGraphCommentNodeData = {}


---@class FPCGGraphDocumentInfo
---@field EditedObjectPath FSoftObjectPath
---@field SavedViewOffset FVector2f
---@field SavedZoomAmount float
local FPCGGraphDocumentInfo = {}



---@class FPCGGraphEditorCustomization
---@field bFilterNodesByCategory boolean
---@field NodeFilterType EPCGGraphEditorFiltering
---@field FilteredCategories TSet<FString>
---@field bFilterSubgraphs boolean
---@field SubgraphFilterType EPCGGraphEditorFiltering
---@field FilteredSubgraphTypes TSet<TSoftObjectPtr<UPCGGraph>>
---@field bFilterSettings boolean
---@field SettingsFilterType EPCGGraphEditorFiltering
---@field FilteredSettingsTypes TArray<TSubclassOf<UPCGSettings>>
local FPCGGraphEditorCustomization = {}



---@class FPCGGraphInstanceToolDataOverrides
---@field DisplayName FText
---@field ToolTip FText
---@field bIsPreset boolean
local FPCGGraphInstanceToolDataOverrides = {}



---@class FPCGGraphTask
---@field Inputs TArray<FPCGGraphTaskInput>
---@field ElementSource EPCGElementSource
---@field NodePtr TSoftObjectPtr<UPCGNode>
---@field CookedSettings UPCGSettings
---@field NodeID uint64
---@field CompiledTaskId uint64
---@field ParentID uint64
---@field PinDependency FPCGPinDependencyExpression
---@field StackIndex int32
local FPCGGraphTask = {}



---@class FPCGGraphTaskInput
---@field TaskId uint64
---@field UpstreamPin TOptional<FPCGPinProperties>
---@field DownstreamPin TOptional<FPCGPinProperties>
---@field bProvideData boolean
---@field bIsUsedMultipleTimes boolean
local FPCGGraphTaskInput = {}



---@class FPCGGraphTasks
---@field GraphTasks TArray<FPCGGraphTask>
local FPCGGraphTasks = {}



---@class FPCGGraphToolData
---@field DisplayName FText
---@field ToolTip FText
---@field CompatibleToolTags TArray<FString>
---@field InitialActorClassToSpawn TSubclassOf<AActor>
---@field NewActorLabel FName
---@field bIsPreset boolean
local FPCGGraphToolData = {}



---@class FPCGGridCellDescriptor
---@field Descriptor FPCGGridDescriptor
---@field GridCoords FIntVector
local FPCGGridCellDescriptor = {}



---@class FPCGGridDescriptor
---@field GridSize uint32
---@field bIs2DGrid boolean
---@field bIsRuntime boolean
---@field RuntimeHash uint32
local FPCGGridDescriptor = {}



---@class FPCGHLODSettings
---@field HLODSourceType EPCGHLODSource
---@field HLODLayer UHLODLayer
local FPCGHLODSettings = {}



---@class FPCGInitializeFromDataParams
---@field Source UPCGSpatialData
---@field SourceOverride UPCGSpatialData
---@field bInheritMetadata boolean
---@field bInheritAttributes boolean
---@field bInheritSpatialData boolean
local FPCGInitializeFromDataParams = {}



---@class FPCGInlineConstantState
---@field DefaultValueMap TMap<FName, FPCGPinDefaultValueInfo>
---@field DefaultValues FPCGDefaultValueContainer
local FPCGInlineConstantState = {}



---@class FPCGInteractiveToolDataContainer
---@field ToolData TArray<FInstancedStruct>
local FPCGInteractiveToolDataContainer = {}



---@class FPCGInteractiveToolWorkingBaseData
---@field WorkingDataIdentifier FName
local FPCGInteractiveToolWorkingBaseData = {}



---@class FPCGInteractiveToolWorkingData : FPCGInteractiveToolWorkingBaseData
local FPCGInteractiveToolWorkingData = {}


---@class FPCGInteractiveToolWorkingDataContext
local FPCGInteractiveToolWorkingDataContext = {}


---@class FPCGInteractiveToolWorkingDataGeneratedResources
local FPCGInteractiveToolWorkingDataGeneratedResources = {}


---@class FPCGInteractiveToolWorkingData_Actors : FPCGInteractiveToolWorkingData
---@field SelectedActorsData UPCGParamData
local FPCGInteractiveToolWorkingData_Actors = {}



---@class FPCGInteractiveToolWorkingData_PointArrayData : FPCGInteractiveToolWorkingData
---@field GeneratedPointData UPCGPointArrayData
local FPCGInteractiveToolWorkingData_PointArrayData = {}



---@class FPCGInteractiveToolWorkingData_Spline : FPCGInteractiveToolWorkingData
---@field SplineComponent TSoftObjectPtr<USplineComponent>
local FPCGInteractiveToolWorkingData_Spline = {}



---@class FPCGInteractiveToolWorkingData_SplineSurface : FPCGInteractiveToolWorkingData_Spline
local FPCGInteractiveToolWorkingData_SplineSurface = {}


---@class FPCGInteractiveToolWorkingData_Volume : FPCGInteractiveToolWorkingData
---@field Volume AVolume
---@field BrushComponent TSoftObjectPtr<UBrushComponent>
---@field BoxComponent TSoftObjectPtr<UBoxComponent>
local FPCGInteractiveToolWorkingData_Volume = {}



---@class FPCGKernelAttributeKey
---@field Identifier FPCGAttributeIdentifier
---@field Type EPCGKernelAttributeType
---@field Name FPCGAttributePropertyOutputNoSourceSelector
local FPCGKernelAttributeKey = {}



---@class FPCGKernelAttributeKeyList
---@field Keys TArray<FPCGKernelAttributeKey>
local FPCGKernelAttributeKeyList = {}



---@class FPCGKernelAttributeTable
---@field AttributeTable TArray<FPCGKernelAttributeKey>
local FPCGKernelAttributeTable = {}



---@class FPCGKernelLogEntry
---@field Message FText
---@field Verbosity EPCGKernelLogVerbosity
local FPCGKernelLogEntry = {}



---@class FPCGKernelOverridableParam
---@field Label FName
---@field PropertiesNames TArray<FName>
---@field bRequiresGPUReadback boolean
---@field bIsPropertyOverriddenByPin boolean
---@field UnderlyingType EPCGMetadataTypes
local FPCGKernelOverridableParam = {}



---@class FPCGKernelPin
---@field KernelIndex int32
---@field PinLabel FName
---@field bIsInput boolean
local FPCGKernelPin = {}



---@class FPCGLandscapeDataProps
---@field bGetHeightOnly boolean
---@field bGetLayerWeights boolean
---@field bGetActorReference boolean
---@field bGetPhysicalMaterial boolean
---@field bGetComponentCoordinates boolean
---@field bSampleVirtualTextures boolean
---@field bSampleVirtualTextureNormals boolean
local FPCGLandscapeDataProps = {}



---@class FPCGLandscapeLayerWeight
---@field Name FName
---@field Weight float
local FPCGLandscapeLayerWeight = {}



---@class FPCGManagedResourceContainer
---@field GeneratedResources TArray<UPCGManagedResource>
local FPCGManagedResourceContainer = {}



---@class FPCGMatchAndSetByAttributeEntry
---@field ValueToMatch FPCGMetadataTypesConstantStruct
---@field Value FPCGMetadataTypesConstantStruct
local FPCGMatchAndSetByAttributeEntry = {}



---@class FPCGMatchAndSetWeightedByCategoryEntryList
---@field CategoryValue FPCGMetadataTypesConstantStruct
---@field bIsDefault boolean
---@field WeightedEntries TArray<FPCGMatchAndSetWeightedEntry>
local FPCGMatchAndSetWeightedByCategoryEntryList = {}



---@class FPCGMatchAndSetWeightedEntry
---@field Value FPCGMetadataTypesConstantStruct
---@field Weight int32
local FPCGMatchAndSetWeightedEntry = {}



---@class FPCGMeshInstanceList
---@field Descriptor FPCGSoftISMComponentDescriptor
---@field Instances TArray<FTransform>
---@field PointData TWeakObjectPtr<UPCGBasePointData>
---@field InstancesIndices TArray<int32>
---@field CustomPrimitiveData TArray<float>
local FPCGMeshInstanceList = {}



---@class FPCGMeshSelectorWeightedEntry
---@field Descriptor FPCGSoftISMComponentDescriptor
---@field Weight int32
local FPCGMeshSelectorWeightedEntry = {}



---@class FPCGMetadataAttributeDesc
---@field Name FName
---@field ValueType EPCGMetadataTypes
---@field ContainerTypes TArray<EPCGMetadataAttributeContainerTypes>
---@field ValueTypeObject UObject
---@field KeyType EPCGMetadataTypes
---@field KeyTypeObject UObject
local FPCGMetadataAttributeDesc = {}



---@class FPCGMetadataDomainHandle
local FPCGMetadataDomainHandle = {}


---@class FPCGMetadataDomainID
---@field Flag EPCGMetadataDomainFlag
---@field CustomFlag int32
local FPCGMetadataDomainID = {}



---@class FPCGMetadataTypesConstantStruct
---@field Type EPCGMetadataTypes
---@field StringMode EPCGMetadataTypesConstantStructStringMode
---@field FloatValue float
---@field Int32Value int32
---@field DoubleValue double
---@field IntValue int64
---@field Vector2Value FVector2D
---@field VectorValue FVector
---@field Vector4Value FVector4
---@field QuatValue FQuat
---@field TransformValue FTransform
---@field StringValue FString
---@field BoolValue boolean
---@field RotatorValue FRotator
---@field NameValue FName
---@field SoftClassPathValue FSoftClassPath
---@field SoftObjectPathValue FSoftObjectPath
---@field bAllowsTypeChange boolean
local FPCGMetadataTypesConstantStruct = {}



---@class FPCGObjectPropertyOverrideDescription
---@field InputSource FPCGAttributePropertyInputSelector
---@field PropertyTarget FString
local FPCGObjectPropertyOverrideDescription = {}



---@class FPCGOverrideInstancedPropertyBag
---@field Parameters FInstancedPropertyBag
---@field PropertiesIDsOverridden TSet<FGuid>
local FPCGOverrideInstancedPropertyBag = {}



---@class FPCGPackedCustomData
---@field NumCustomDataFloats int32
---@field CustomData TArray<float>
local FPCGPackedCustomData = {}



---@class FPCGParsedAttributeFunction
---@field PinLabel FString
---@field FunctionName FString
---@field AttributeType int64
---@field AttributeName FString
---@field MatchBeginning int32
local FPCGParsedAttributeFunction = {}



---@class FPCGParsedCopyElementFunction
---@field SourcePin FString
---@field TargetPin FString
local FPCGParsedCopyElementFunction = {}



---@class FPCGPartitionActorRecord
---@field GridGuid FGuid
---@field GridSize uint32
---@field GridCoords FIntVector
local FPCGPartitionActorRecord = {}



---@class FPCGPerExecutionCacheBounds : FPCGPerExecutionCacheData
local FPCGPerExecutionCacheBounds = {}


---@class FPCGPerExecutionCacheData
local FPCGPerExecutionCacheData = {}


---@class FPCGPerExecutionCachePCGData : FPCGPerExecutionCacheData
local FPCGPerExecutionCachePCGData = {}


---@class FPCGPinDataLabels
---@field PinToDataLabels TMap<FName, FPCGDataLabels>
local FPCGPinDataLabels = {}



---@class FPCGPinDefaultValueInfo
---@field CurrentType EPCGMetadataTypes
local FPCGPinDefaultValueInfo = {}



---@class FPCGPinDependencyExpression
---@field Expression TArray<uint64>
local FPCGPinDependencyExpression = {}



---@class FPCGPinProperties
---@field Label FName
---@field Usage EPCGPinUsage
---@field AllowedTypes FPCGDataTypeIdentifier
---@field bAllowMultipleData boolean
---@field PinStatus EPCGPinStatus
---@field bInvisiblePin boolean
---@field bAllowMultipleConnections boolean
local FPCGPinProperties = {}



---@class FPCGPinPropertiesGPU : FPCGPinProperties
---@field PropertiesGPU FPCGPinPropertiesGPUStruct
local FPCGPinPropertiesGPU = {}



---@class FPCGPinPropertiesGPUStruct
---@field InitializationMode EPCGPinInitMode
---@field PinsToInititalizeFrom TArray<FName>
---@field DataCountMode EPCGDataCountMode
---@field DataMultiplicity EPCGDataMultiplicity
---@field DataCount int32
---@field ElementCountMode EPCGElementCountMode
---@field ElementMultiplicity EPCGElementMultiplicity
---@field ElementCount int32
---@field NumElements2D FIntPoint
---@field TextureFormatInheritanceMode EPCGPropertyInheritanceMode
---@field TextureFormat EPCGRenderTargetFormat
---@field bInitializeTextureTransformFromGenerationVolume boolean
---@field TextureTransformInheritanceMode EPCGPropertyInheritanceMode
---@field TextureTransform FTransform
---@field TextureFilterInheritanceMode EPCGPropertyInheritanceMode
---@field TextureFilter EPCGTextureFilter
---@field TextureArraySizeInheritanceMode EPCGPropertyInheritanceMode
---@field TextureArraySize int32
---@field ElementCountMultiplier int32
---@field bInitializeToZero boolean
---@field bAutoInitializeOutput boolean
---@field AttributeInheritanceMode EPCGAttributeInheritanceMode
---@field CreatedKernelAttributeKeys TArray<FPCGKernelAttributeKey>
local FPCGPinPropertiesGPUStruct = {}



---@class FPCGPoint
---@field Transform FTransform
---@field Density float
---@field BoundsMin FVector
---@field BoundsMax FVector
---@field Color FVector4
---@field Steepness float
---@field Seed int32
---@field MetadataEntry int64
local FPCGPoint = {}



---@class FPCGPointArray
local FPCGPointArray = {}


---@class FPCGPointDataCache
---@field CachedPointData UPCGBasePointData
---@field CachedBoundedPointDataBoxes TArray<FBox>
---@field CachedBoundedPointData TArray<UPCGBasePointData>
local FPCGPointDataCache = {}



---@class FPCGPointDeletionDelta : FPCGPointDeltaBase
local FPCGPointDeletionDelta = {}


---@class FPCGPointDeltaBase : FPCGDeltaBase
---@field OriginalTransform FTransform
---@field Bounds FBox
local FPCGPointDeltaBase = {}



---@class FPCGPointInputRange
---@field PointData UPCGBasePointData
---@field RangeStartIndex int32
---@field RangeSize int32
local FPCGPointInputRange = {}



---@class FPCGPointInsertionDelta : FPCGDeltaBase
---@field InsertedPoints TArray<FPCGPoint>
local FPCGPointInsertionDelta = {}



---@class FPCGPointOutputRange
---@field PointData UPCGBasePointData
---@field RangeStartIndex int32
---@field RangeSize int32
local FPCGPointOutputRange = {}



---@class FPCGPointTransformDelta : FPCGPointDeltaBase
---@field TransformOverride FTransform
---@field bOverridePosition boolean
---@field bOverrideRotation boolean
---@field bOverrideScale boolean
local FPCGPointTransformDelta = {}



---@class FPCGPointTransformOffsetDelta : FPCGPointDeltaBase
---@field TransformOffset FTransform
---@field bOffsetPosition boolean
---@field bOffsetRotation boolean
---@field bOffsetScale boolean
local FPCGPointTransformOffsetDelta = {}



---@class FPCGPolygon2DDataDelta : FPCGDeltaBase
---@field OriginalStartTransform FTransform
---@field PolygonOverride UPCGPolygon2DData
local FPCGPolygon2DDataDelta = {}



---@class FPCGPreConfiguredSettingsInfo : FPCGPreconfiguredInfo
local FPCGPreConfiguredSettingsInfo = {}


---@class FPCGPreconfiguredInfo
---@field PreconfiguredIndex int32
---@field Label FText
local FPCGPreconfiguredInfo = {}



---@class FPCGProceduralISMComponentDescriptor : FProceduralISMComponentDescriptor
---@field ComponentTags TArray<FName>
local FPCGProceduralISMComponentDescriptor = {}



---@class FPCGProjectionParams
---@field bProjectPositions boolean
---@field bProjectRotations boolean
---@field bProjectScales boolean
---@field ColorBlendMode EPCGProjectionColorBlendMode
---@field AttributeList FString
---@field AttributeMode EPCGMetadataFilterMode
---@field AttributeMergeOperation EPCGMetadataOp
---@field TagMergeOperation EPCGProjectionTagMergeMode
local FPCGProjectionParams = {}



---@class FPCGPropertyAliases
---@field Aliases TArray<FName>
local FPCGPropertyAliases = {}



---@class FPCGRuntimeGenerationRadii
---@field RadiusUnbounded FPerQualityLevelFloat
---@field Radius400 FPerQualityLevelFloat
---@field Radius800 FPerQualityLevelFloat
---@field Radius1600 FPerQualityLevelFloat
---@field Radius3200 FPerQualityLevelFloat
---@field Radius6400 FPerQualityLevelFloat
---@field Radius12800 FPerQualityLevelFloat
---@field Radius25600 FPerQualityLevelFloat
---@field Radius51200 FPerQualityLevelFloat
---@field Radius102400 FPerQualityLevelFloat
---@field Radius204800 FPerQualityLevelFloat
---@field CleanupRadiusScalar FPerQualityLevelFloat
---@field GenerationRadius double
---@field GenerationRadius400 double
---@field GenerationRadius800 double
---@field GenerationRadius1600 double
---@field GenerationRadius3200 double
---@field GenerationRadius6400 double
---@field GenerationRadius12800 double
---@field GenerationRadius25600 double
---@field GenerationRadius51200 double
---@field GenerationRadius102400 double
---@field GenerationRadius204800 double
---@field CleanupRadiusMultiplier double
local FPCGRuntimeGenerationRadii = {}



---@class FPCGSelectGrammarCriteriaAttributeNames
---@field KeyAttributeName FName
---@field ComparatorAttributeName FName
---@field FirstValueAttributeName FName
---@field SecondValueAttributeName FName
---@field GrammarAttributeName FName
local FPCGSelectGrammarCriteriaAttributeNames = {}



---@class FPCGSelectGrammarCriterion
---@field Key FName
---@field Comparator EPCGSelectGrammarComparator
---@field FirstValue double
---@field SecondValue double
---@field Grammar FString
local FPCGSelectGrammarCriterion = {}



---@class FPCGSelectionKey
---@field ActorFilter EPCGActorFilter
---@field Selection EPCGActorSelection
---@field Tag FName
---@field SelectionClass UClass
---@field ObjectPath FSoftObjectPath
---@field OptionalExtraDependency UClass
---@field CustomKey FInstancedStruct
---@field OptionalBounds TArray<FBox>
local FPCGSelectionKey = {}



---@class FPCGSelfPruningParameters
---@field PruningType EPCGSelfPruningType
---@field ComparisonSource FPCGAttributePropertyInputSelector
---@field RadiusSimilarityFactor float
---@field bRandomizedPruning boolean
---@field bUseCollisionAttribute boolean
---@field CollisionAttribute FPCGAttributePropertyInputSelector
---@field CollisionQueryFlag EPCGCollisionQueryFlag
local FPCGSelfPruningParameters = {}



---@class FPCGSettingsOverridableParam
---@field Label FName
---@field PropertiesNames TArray<FName>
---@field PropertyClass UStruct
---@field MapOfAliases TMap<int32, FPCGPropertyAliases>
---@field bHasNameClash boolean
---@field bSupportsGPU boolean
---@field bRequiresGPUReadback boolean
---@field NumContainers int32
local FPCGSettingsOverridableParam = {}



---@class FPCGSettingsPropertyDefinition
---@field Name FString
---@field FullName FString
---@field ToolTip FString
---@field CPPType FString
local FPCGSettingsPropertyDefinition = {}



---@class FPCGSkinnedMeshInstance
local FPCGSkinnedMeshInstance = {}


---@class FPCGSkinnedMeshInstanceList
---@field Descriptor FPCGSoftSkinnedMeshComponentDescriptor
---@field Instances TArray<FPCGSkinnedMeshInstance>
---@field PointData TWeakObjectPtr<UPCGPointData>
---@field InstancePointIndices TArray<int32>
local FPCGSkinnedMeshInstanceList = {}



---@class FPCGSkinnedMeshPackedCustomData
---@field SequenceIndex int32
---@field NumCustomDataFloats int32
---@field CustomData TArray<float>
local FPCGSkinnedMeshPackedCustomData = {}



---@class FPCGSoftGraphExecutionSource
---@field SoftObjectPtr TSoftObjectPtr<UObject>
local FPCGSoftGraphExecutionSource = {}



---@class FPCGSoftISMComponentDescriptor : FSoftISMComponentDescriptor
---@field ComponentTags TArray<FName>
---@field AdditionalCommaSeparatedTags FString
local FPCGSoftISMComponentDescriptor = {}



---@class FPCGSoftSkinnedMeshComponentDescriptor : FSoftSkinnedMeshComponentDescriptor
---@field ComponentTags TArray<FName>
---@field AdditionalCommaSeparatedTags FString
local FPCGSoftSkinnedMeshComponentDescriptor = {}



---@class FPCGSortAttributeEntry
---@field InputSource FPCGAttributePropertyInputSelector
---@field SortMethod EPCGSortMethod
local FPCGSortAttributeEntry = {}



---@class FPCGSourceDataContainer
---@field DataStorage TMap<FPCGSourceDataStorageKey, FPCGSourceDataStorageValue>
---@field DirtyGeneration uint32
local FPCGSourceDataContainer = {}



---@class FPCGSourceDataStorageKey
---@field Label FName
---@field Hash uint64
local FPCGSourceDataStorageKey = {}



---@class FPCGSourceDataStorageValue
---@field Data FSharedStruct
local FPCGSourceDataStorageValue = {}



---@class FPCGSpawnerPrimitives
local FPCGSpawnerPrimitives = {}


---@class FPCGSplineDataDelta : FPCGDeltaBase
---@field OriginalStartTransform FTransform
---@field SplineOverride UPCGSplineData
local FPCGSplineDataDelta = {}



---@class FPCGSplineMeshParams
---@field ForwardAxis EPCGSplineMeshForwardAxis
---@field bScaleMeshToBounds boolean
---@field bScaleMeshToLandscapeSplineFullWidth boolean
---@field SplineUpDir FVector
---@field NaniteClusterBoundsScale float
---@field SplineBoundaryMin float
---@field SplineBoundaryMax float
---@field bSmoothInterpRollScale boolean
---@field StartOffset FVector2D
---@field EndOffset FVector2D
---@field StartPosition FVector
---@field StartTangent FVector
---@field StartRollDegrees float
---@field StartScale FVector2D
---@field EndPosition FVector
---@field EndTangent FVector
---@field EndRollDegrees float
---@field EndScale FVector2D
local FPCGSplineMeshParams = {}



---@class FPCGSplineSamplerParams
---@field Dimension EPCGSplineSamplingDimension
---@field Mode EPCGSplineSamplingMode
---@field Fill EPCGSplineSamplingFill
---@field SubdivisionsPerSegment int32
---@field DistanceIncrement float
---@field NumSamples int32
---@field NumPlanarSubdivisions int32
---@field NumHeightSubdivisions int32
---@field StartOffset float
---@field EndOffset float
---@field MaxRandomOffsetNormalized float
---@field bFitToCurve boolean
---@field InteriorSampleSpacing float
---@field InteriorBorderSampleSpacing float
---@field bTreatSplineAsPolyline boolean
---@field InteriorOrientation EPCGSplineSamplingInteriorOrientation
---@field bProjectOntoSurface boolean
---@field InteriorDensityFalloffCurve FRuntimeFloatCurve
---@field bComputeDirectionDelta boolean
---@field NextDirectionDeltaAttribute FName
---@field bComputeCurvature boolean
---@field CurvatureAttribute FName
---@field bComputeSegmentIndex boolean
---@field SegmentIndexAttribute FName
---@field bComputeSubsegmentIndex boolean
---@field SubsegmentIndexAttribute FName
---@field bComputeTangents boolean
---@field ArriveTangentAttribute FName
---@field LeaveTangentAttribute FName
---@field bComputeAlpha boolean
---@field AlphaAttribute FName
---@field bComputeDistance boolean
---@field DistanceAttribute FName
---@field bComputeInputKey boolean
---@field InputKeyAttribute FName
---@field bUnbounded boolean
---@field PointSteepness float
---@field SeedingMode EPCGSplineSamplingSeedingMode
---@field bSeedFromLocalPosition boolean
---@field bSeedFrom2DPosition boolean
local FPCGSplineSamplerParams = {}



---@class FPCGSplineStruct
---@field Transform FTransform
---@field DefaultUpVector FVector
---@field ReparamStepsPerSegment int32
---@field bClosedLoop boolean
---@field LocalBounds FBoxSphereBounds
---@field Bounds FBoxSphereBounds
---@field SplineCurves FSplineCurves
---@field ControlPointsEntryKeys TArray<int64>
---@field Spline FSpline
local FPCGSplineStruct = {}



---@class FPCGStack
---@field StackFrames TArray<FPCGStackFrame>
local FPCGStack = {}



---@class FPCGStackContext
---@field Stacks TArray<FPCGStack>
---@field CurrentStackIndex int32
local FPCGStackContext = {}



---@class FPCGStackFrame
---@field Object TSoftObjectPtr<UObject>
---@field LoopIndex int32
local FPCGStackFrame = {}



---@class FPCGStaticMeshSpawnerContext : FPCGContext
local FPCGStaticMeshSpawnerContext = {}


---@class FPCGSubdivisionModuleAttributeNames
---@field SymbolAttributeName FName
---@field SizeAttributeName FName
---@field bProvideScalable boolean
---@field ScalableAttributeName FName
---@field bProvideDebugColor boolean
---@field DebugColorAttributeName FName
local FPCGSubdivisionModuleAttributeNames = {}



---@class FPCGSubdivisionSubmodule
---@field Symbol FName
---@field Size double
---@field bScalable boolean
---@field DebugColor FVector4
local FPCGSubdivisionSubmodule = {}



---@class FPCGTaggedData
---@field Data FPCGDataPtrWrapper
---@field Tags TSet<FString>
---@field Pin FName
---@field bPinlessData boolean
---@field bIsUsedMultipleTimes boolean
local FPCGTaggedData = {}



---@class FPCGTestMyColorStruct
---@field B double
---@field G double
---@field R double
---@field A double
local FPCGTestMyColorStruct = {}



---@class FPCGTrackedKeyInstanceData
---@field SelectionKey FPCGSelectionKey
---@field Settings TSoftObjectPtr<UPCGSettings>
---@field bValue boolean
local FPCGTrackedKeyInstanceData = {}



---@class FPCGVirtualTexturePrimingInfo
---@field VirtualTexture TSoftObjectPtr<URuntimeVirtualTexture>
---@field Grid EPCGHiGenGrid
---@field WorldTexelSize float
local FPCGVirtualTexturePrimingInfo = {}



---@class FPCGWeightedByCategoryEntryList
---@field CategoryEntry FString
---@field IsDefault boolean
---@field WeightedMeshEntries TArray<FPCGMeshSelectorWeightedEntry>
local FPCGWeightedByCategoryEntryList = {}



---@class FPCGWorldCommonQueryParams
---@field bIgnorePCGHits boolean
---@field bIgnoreSelfHits boolean
---@field CollisionChannel ECollisionChannel
---@field bTraceComplex boolean
---@field ActorTagFilter EPCGWorldQueryFilter
---@field ActorTagsList FString
---@field ActorClassFilter EPCGWorldQueryFilter
---@field ActorClass TSubclassOf<AActor>
---@field ActorFilterFromInput EPCGWorldQueryFilter
---@field ActorFilterInputSource FPCGAttributePropertyInputSelector
---@field SelectLandscapeHits EPCGWorldQuerySelectLandscapeHits
---@field bGetReferenceToActorHit boolean
---@field bGetReferenceToPhysicalMaterial boolean
---@field ParsedActorTagsList TSet<FName>
local FPCGWorldCommonQueryParams = {}



---@class FPCGWorldQueryActorFilterCache
---@field FilterActors TArray<TSoftObjectPtr<AActor>>
local FPCGWorldQueryActorFilterCache = {}



---@class FPCGWorldRayHitQueryParams : FPCGWorldRaycastQueryParams
---@field bOverrideDefaultParams boolean
---@field RayOrigin FVector
---@field RayDirection FVector
---@field RayLength double
local FPCGWorldRayHitQueryParams = {}



---@class FPCGWorldRaycastQueryParams : FPCGWorldCommonQueryParams
---@field bIgnoreBackfaceHits boolean
---@field bGetImpact boolean
---@field bGetImpactPoint boolean
---@field bGetImpactNormal boolean
---@field bGetReflection boolean
---@field bGetDistance boolean
---@field bGetLocalImpactPoint boolean
---@field bGetReferenceToRenderMaterial boolean
---@field bGetReferenceToStaticMesh boolean
---@field bGetFaceIndex boolean
---@field bGetUVCoords boolean
---@field bGetElementIndex boolean
---@field bGetSectionIndex boolean
---@field bApplyMetadataFromLandscape boolean
---@field bUseRenderMaterialIndex boolean
---@field RenderMaterialIndex int32
---@field bGetRenderMaterialIndex boolean
---@field UVChannel int32
local FPCGWorldRaycastQueryParams = {}



---@class FPCGWorldVolumetricQueryParams : FPCGWorldCommonQueryParams
---@field bSearchForOverlap boolean
local FPCGWorldVolumetricQueryParams = {}



---@class IPCGBaseSubsystem : IInterface
local IPCGBaseSubsystem = {}


---@class IPCGCodeEditorTextProvider : IInterface
local IPCGCodeEditorTextProvider = {}


---@class IPCGDynamicPinsProvider : IInterface
local IPCGDynamicPinsProvider = {}


---@class IPCGGenSourceBase : IInterface
local IPCGGenSourceBase = {}


---@class IPCGGraphExecutionSource : IInterface
local IPCGGraphExecutionSource = {}


---@class IPCGSettingsDefaultValueProvider : IInterface
local IPCGSettingsDefaultValueProvider = {}


---@class IPCGSettingsInlineConstant : IPCGSettingsDefaultValueProvider
local IPCGSettingsInlineConstant = {}


---@class UDEPRECATED_PCGGenerateGrassMapsSettings : UPCGGenerateLandscapeTexturesSettings
local UDEPRECATED_PCGGenerateGrassMapsSettings = {}


---@class UPCGActorHelpers : UBlueprintFunctionLibrary
local UPCGActorHelpers = {}


---@class UPCGAddAttributeSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field AttributeTypes FPCGMetadataTypesConstantStruct
---@field bCopyAllAttributes boolean
---@field bCopyAllDomains boolean
---@field MetadataDomainsMapping TMap<FName, FName>
local UPCGAddAttributeSettings = {}



---@class UPCGAddComplexConstantSettings : UPCGCreateComplexConstantSettings
local UPCGAddComplexConstantSettings = {}


---@class UPCGAddComponentSettings : UPCGSettings
---@field bUseClassAttribute boolean
---@field ClassAttribute FPCGAttributePropertyInputSelector
---@field TemplateComponentClass TSubclassOf<UActorComponent>
---@field bAllowTemplateComponentEditing boolean
---@field TemplateComponent UActorComponent
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field ComponentReferenceAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
local UPCGAddComponentSettings = {}



---@class UPCGAddTagSettings : UPCGSettings
---@field TagsToAdd FString
---@field Prefix FString
---@field Suffix FString
---@field bIgnoreTagValueParsing boolean
---@field bTokenizeOnWhiteSpace boolean
local UPCGAddTagSettings = {}



---@class UPCGAlignPointsSettings : UPCGSettings
---@field SpatialReferential EPCGAlignPointsSpatialReferential
---@field XAxis FPCGAlignPointsAxisSettings
---@field YAxis FPCGAlignPointsAxisSettings
---@field ZAxis FPCGAlignPointsAxisSettings
local UPCGAlignPointsSettings = {}



---@class UPCGApplyHierarchySettings : UPCGSettings
---@field PointKeyAttributes TArray<FPCGAttributePropertyInputSelector>
---@field ParentKeyAttributes TArray<FPCGAttributePropertyInputSelector>
---@field HierarchyDepthAttribute FPCGAttributePropertyInputSelector
---@field RelativeTransformAttribute FPCGAttributePropertyInputSelector
---@field ApplyParentRotation EPCGApplyHierarchyOption
---@field ApplyParentRotationAttribute FPCGAttributePropertyInputSelector
---@field ApplyParentScale EPCGApplyHierarchyOption
---@field ApplyParentScaleAttribute FPCGAttributePropertyInputSelector
---@field ApplyHierarchy EPCGApplyHierarchyOption
---@field ApplyHierarchyAttribute FPCGAttributePropertyInputSelector
---@field bWarnOnPointsWithInvalidParent boolean
local UPCGApplyHierarchySettings = {}



---@class UPCGApplyOnActorSettings : UPCGSettings
---@field ObjectReferenceAttribute FPCGAttributePropertyInputSelector
---@field TagsToAddOnActors TArray<FName>
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field PostProcessFunctionNames TArray<FName>
---@field bUseOneOverrideDataPerElement boolean
---@field bSilenceErrorOnEmptyObjectPath boolean
---@field bSynchronousLoad boolean
local UPCGApplyOnActorSettings = {}



---@class UPCGApplyScaleToBoundsSettings : UPCGSettings
local UPCGApplyScaleToBoundsSettings = {}


---@class UPCGApplySplineToComponentSettings : UPCGSettings
---@field ComponentReferenceAttribute FPCGAttributePropertyInputSelector
---@field bSilenceWarningOnUnresolvedPath boolean
local UPCGApplySplineToComponentSettings = {}



---@class UPCGAssetExporter : UObject
local UPCGAssetExporter = {}

function UPCGAssetExporter:BP_GetAssetType() end
---@param Asset UPCGDataAsset
function UPCGAssetExporter:BP_ExportToAsset(Asset) end


---@class UPCGAssetExporterUtils : UBlueprintFunctionLibrary
local UPCGAssetExporterUtils = {}

---@param PCGAssets TArray<FAssetData>
---@param Parameters FPCGAssetExporterParameters
function UPCGAssetExporterUtils:UpdateAssets(PCGAssets, Parameters) end
---@param Exporter UPCGAssetExporter
---@param Parameters FPCGAssetExporterParameters
function UPCGAssetExporterUtils:CreateAsset(Exporter, Parameters) end


---@class UPCGAttractSettings : UPCGSettings
---@field Mode EPCGAttractMode
---@field AttractorIndexAttribute FPCGAttributePropertyInputSelector
---@field Distance double
---@field bRemoveUnattractedPoints boolean
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field bUseSourceWeight boolean
---@field SourceWeightAttribute FPCGAttributePropertyInputSelector
---@field bUseTargetWeight boolean
---@field TargetWeightAttribute FPCGAttributePropertyInputSelector
---@field Weight double
---@field SourceAndTargetAttributeMapping TMap<FPCGAttributePropertyInputSelector, FPCGAttributePropertyInputSelector>
---@field bOutputAttractIndex boolean
---@field OutputAttractIndexAttribute FPCGAttributePropertyOutputNoSourceSelector
local UPCGAttractSettings = {}



---@class UPCGAttributeAnalysisKernelBase : UPCGComputeKernel
---@field AttributeName FName
---@field MaxIntValue int32
---@field bEmitPerDataCounts boolean
---@field bOutputRawBuffer boolean
---@field MaxNumUniqueValuesSource EPCGMaxNumUniqueValuesSource
local UPCGAttributeAnalysisKernelBase = {}



---@class UPCGAttributeCastSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputType EPCGMetadataTypes
---@field OutputTarget FPCGAttributePropertyOutputSelector
local UPCGAttributeCastSettings = {}



---@class UPCGAttributeExtractorTestObject : UObject
---@field DoubleValue double
local UPCGAttributeExtractorTestObject = {}



---@class UPCGAttributeFilteringRangeSettings : UPCGSettings
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field MinThreshold FPCGAttributeFilterThresholdSettings
---@field MaxThreshold FPCGAttributeFilterThresholdSettings
---@field bWarnOnDataMissingAttribute boolean
---@field bGenerateOutputDataEvenIfEmpty boolean
---@field bHasSpatialToPointDeprecation boolean
local UPCGAttributeFilteringRangeSettings = {}



---@class UPCGAttributeFilteringSettings : UPCGSettings
---@field Operator EPCGAttributeFilterOperator
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field bUseConstantThreshold boolean
---@field ThresholdAttribute FPCGAttributePropertyInputSelector
---@field bUseSpatialQuery boolean
---@field bFilterEachInputWithEachFilterDataRespectively boolean
---@field AttributeTypes FPCGMetadataTypesConstantStruct
---@field bWarnOnDataMissingAttribute boolean
---@field bGenerateOutputDataEvenIfEmpty boolean
---@field bHasSpatialToPointDeprecation boolean
local UPCGAttributeFilteringSettings = {}



---@class UPCGAttributeGetFromIndexSettings : UPCGSettings
---@field Index int32
local UPCGAttributeGetFromIndexSettings = {}



---@class UPCGAttributeGetFromPointIndexSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field Index int32
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bForceOutputAttributeToBeInElementsDomain boolean
local UPCGAttributeGetFromPointIndexSettings = {}



---@class UPCGAttributeNoiseSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field Mode EPCGAttributeNoiseMode
---@field NoiseMin float
---@field NoiseMax float
---@field bInvertSource boolean
---@field bClampResult boolean
---@field bHasCustomSeedSource boolean
---@field CustomSeedSource FPCGAttributePropertyInputSelector
---@field bHasSpatialToPointDeprecation boolean
local UPCGAttributeNoiseSettings = {}



---@class UPCGAttributePropertySelectorBlueprintHelpers : UBlueprintFunctionLibrary
local UPCGAttributePropertySelectorBlueprintHelpers = {}

---@param Selector FPCGAttributePropertySelector
---@param InPropertyName FName
---@param bResetExtraNames boolean
function UPCGAttributePropertySelectorBlueprintHelpers:SetPropertyName(Selector, InPropertyName, bResetExtraNames) end
---@param Selector FPCGAttributePropertySelector
---@param InPointProperty EPCGPointProperties
---@param bResetExtraNames boolean
function UPCGAttributePropertySelectorBlueprintHelpers:SetPointProperty(Selector, InPointProperty, bResetExtraNames) end
---@param Selector FPCGAttributePropertySelector
---@param InExtraProperty EPCGExtraProperties
---@param bResetExtraNames boolean
function UPCGAttributePropertySelectorBlueprintHelpers:SetExtraProperty(Selector, InExtraProperty, bResetExtraNames) end
---@param Selector FPCGAttributePropertySelector
---@param InDomainName FName
---@param bResetExtraNames boolean
function UPCGAttributePropertySelectorBlueprintHelpers:SetDomainName(Selector, InDomainName, bResetExtraNames) end
---@param Selector FPCGAttributePropertySelector
---@param InAttributeName FName
---@param bResetExtraNames boolean
function UPCGAttributePropertySelectorBlueprintHelpers:SetAttributeName(Selector, InAttributeName, bResetExtraNames) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetSelection(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetPropertyName(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetPointProperty(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetName(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetExtraProperty(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetExtraNames(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetDomainName(Selector) end
---@param Selector FPCGAttributePropertySelector
function UPCGAttributePropertySelectorBlueprintHelpers:GetAttributeName(Selector) end
---@param OutputSelector FPCGAttributePropertyOutputSelector
---@param InputSelector FPCGAttributePropertyInputSelector
---@param InOptionalData UPCGData
function UPCGAttributePropertySelectorBlueprintHelpers:CopyAndFixSource(OutputSelector, InputSelector, InOptionalData) end
---@param Selector FPCGAttributePropertyInputSelector
---@param InData UPCGData
function UPCGAttributePropertySelectorBlueprintHelpers:CopyAndFixLast(Selector, InData) end


---@class UPCGAttributeReduceSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field bWriteToDataDomain boolean
---@field OutputAttributeName FName
---@field Operation EPCGAttributeReduceOperation
---@field JoinDelimiter FString
---@field bMergeOutputAttributes boolean
local UPCGAttributeReduceSettings = {}



---@class UPCGAttributeRemapSettings : UPCGMetadataSettingsBase
---@field Mode EPCGAttributeRemapMode
---@field InputSource FPCGAttributePropertyInputSelector
---@field InRangeMin double
---@field InRangeMax double
---@field OutRangeMin double
---@field OutRangeMax double
---@field bClampToUnitRange boolean
---@field bIgnoreValuesOutsideInputRange boolean
---@field bAllowInverseRange boolean
---@field Curve FRuntimeFloatCurve
local UPCGAttributeRemapSettings = {}



---@class UPCGAttributeRemoveDuplicatesSettings : UPCGSettings
---@field AttributeSelectors TArray<FPCGAttributePropertyInputSelector>
---@field AttributeNamesToRemoveDuplicates FString
local UPCGAttributeRemoveDuplicatesSettings = {}



---@class UPCGAttributeSelectSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputAttributeName FName
---@field Operation EPCGAttributeSelectOperation
---@field Axis EPCGAttributeSelectAxis
---@field CustomAxis FVector4
local UPCGAttributeSelectSettings = {}



---@class UPCGAttributeTransferSettings : UPCGCopyAttributesSettings
local UPCGAttributeTransferSettings = {}


---@class UPCGBadOutputsNodeSettings : UPCGSettings
local UPCGBadOutputsNodeSettings = {}


---@class UPCGBakeStaticMeshAttributesSettings : UPCGSettings
---@field StaticMesh TSoftObjectPtr<UStaticMesh>
---@field BakeParams FPCGBakeMeshAttributesParams
---@field bSynchronousLoad boolean
local UPCGBakeStaticMeshAttributesSettings = {}



---@class UPCGBasePointData : UPCGSpatialData
local UPCGBasePointData = {}

---@param OutputRange FPCGPointOutputRange
---@param Values TArray<FTransform>
function UPCGBasePointData:SetTransformValuesOnRange(OutputRange, Values) end
---@param InTransform FTransform
function UPCGBasePointData:SetTransform(InTransform) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<float>
function UPCGBasePointData:SetSteepnessValuesOnRange(OutputRange, Values) end
---@param InSteepness float
function UPCGBasePointData:SetSteepness(InSteepness) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<int32>
function UPCGBasePointData:SetSeedValuesOnRange(OutputRange, Values) end
---@param InSeed int32
function UPCGBasePointData:SetSeed(InSeed) end
---@param OutputRange FPCGPointOutputRange
---@param Index int32
---@param Point FPCGPoint
function UPCGBasePointData:SetPointOnRange(OutputRange, Index, Point) end
---@param InNumPoints int32
---@param bInitializeValues boolean
function UPCGBasePointData:SetNumPoints(InNumPoints, bInitializeValues) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<int64>
function UPCGBasePointData:SetMetadataEntryValuesOnRange(OutputRange, Values) end
---@param InMetadataEntry int64
function UPCGBasePointData:SetMetadataEntry(InMetadataEntry) end
---@param InLocalCenter FVector
function UPCGBasePointData:SetLocalCenter(InLocalCenter) end
---@param InExtents FVector
function UPCGBasePointData:SetExtents(InExtents) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<float>
function UPCGBasePointData:SetDensityValuesOnRange(OutputRange, Values) end
---@param InDensity float
function UPCGBasePointData:SetDensity(InDensity) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<FVector4>
function UPCGBasePointData:SetColorValuesOnRange(OutputRange, Values) end
---@param InColor FVector4
function UPCGBasePointData:SetColor(InColor) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<FVector>
function UPCGBasePointData:SetBoundsMinValuesOnRange(OutputRange, Values) end
---@param InBoundsMin FVector
function UPCGBasePointData:SetBoundsMin(InBoundsMin) end
---@param OutputRange FPCGPointOutputRange
---@param Values TArray<FVector>
function UPCGBasePointData:SetBoundsMaxValuesOnRange(OutputRange, Values) end
---@param InBoundsMax FVector
function UPCGBasePointData:SetBoundsMax(InBoundsMax) end
function UPCGBasePointData:IsEmpty() end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetTransformValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetTransform(InPointIndex) end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetSteepnessValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetSteepness(InPointIndex) end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetSeedValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetSeed(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetScaledLocalSize(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetScaledExtents(InPointIndex) end
---@param InputRange FPCGPointInputRange
---@param Index int32
function UPCGBasePointData:GetPointFromRange(InputRange, Index) end
function UPCGBasePointData:GetNumPoints() end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetMetadataEntryValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetMetadataEntry(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetLocalSize(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetLocalDensityBounds(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetLocalCenter(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetLocalBounds(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetExtents(InPointIndex) end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetDensityValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetDensityBounds(InPointIndex) end
---@param InPointIndex int32
function UPCGBasePointData:GetDensity(InPointIndex) end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetColorValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetColor(InPointIndex) end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetBoundsMinValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetBoundsMin(InPointIndex) end
---@param InputRange FPCGPointInputRange
function UPCGBasePointData:GetBoundsMaxValuesFromRange(InputRange) end
---@param InPointIndex int32
function UPCGBasePointData:GetBoundsMax(InPointIndex) end
---@param InData UPCGBasePointData
---@param InDataIndices TArray<int32>
function UPCGBasePointData:BP_SetPointsFrom(InData, InDataIndices) end
---@param Properties int32
function UPCGBasePointData:BP_AllocateProperties(Properties) end


---@class UPCGBaseSubgraphNode : UPCGNode
local UPCGBaseSubgraphNode = {}


---@class UPCGBaseSubgraphSettings : UPCGSettings
local UPCGBaseSubgraphSettings = {}

---@param InGraph UPCGGraphInterface
function UPCGBaseSubgraphSettings:SetSubgraph(InGraph) end


---@class UPCGBaseTextureData : UPCGTexture2DBaseData
local UPCGBaseTextureData = {}


---@class UPCGBlueprintBaseElement : UObject
---@field bIsCacheable boolean
---@field bComputeFullDataCrc boolean
---@field bRequiresGameThread boolean
---@field CustomInputPins TArray<FPCGPinProperties>
---@field CustomOutputPins TArray<FPCGPinProperties>
---@field bHasDefaultInPin boolean
---@field bHasDefaultOutPin boolean
---@field bHasDynamicPins boolean
local UPCGBlueprintBaseElement = {}

function UPCGBlueprintBaseElement:NodeTypeOverride() end
function UPCGBlueprintBaseElement:NodeTitleOverride() end
function UPCGBlueprintBaseElement:NodeColorOverride() end
function UPCGBlueprintBaseElement:IsCacheableOverride() end
---@param InContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintBaseElement:GetSeedWithContext(InContextHandle) end
---@param InContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintBaseElement:GetRandomStreamWithContext(InContextHandle) end
function UPCGBlueprintBaseElement:GetOutputPins() end
---@param InPinLabel FName
---@param OutFoundPin FPCGPinProperties
function UPCGBlueprintBaseElement:GetOutputPinByLabel(InPinLabel, OutFoundPin) end
function UPCGBlueprintBaseElement:GetInputPins() end
---@param InPinLabel FName
---@param OutFoundPin FPCGPinProperties
function UPCGBlueprintBaseElement:GetInputPinByLabel(InPinLabel, OutFoundPin) end
function UPCGBlueprintBaseElement:GetContextHandle() end
---@param Input FPCGDataCollection
---@param Output FPCGDataCollection
function UPCGBlueprintBaseElement:Execute(Input, Output) end
---@param InSettings UPCGSettings
---@param InPin UPCGPin
function UPCGBlueprintBaseElement:DynamicPinTypesOverride(InSettings, InPin) end
function UPCGBlueprintBaseElement:CustomOutputLabels() end
function UPCGBlueprintBaseElement:CustomInputLabels() end
---@param InPreconfigureInfo FPCGPreConfiguredSettingsInfo
function UPCGBlueprintBaseElement:ApplyPreconfiguredSettings(InPreconfigureInfo) end


---@class UPCGBlueprintElement : UPCGBlueprintBaseElement
local UPCGBlueprintElement = {}

---@param InContext FPCGContext
---@param InData UPCGPointData
---@param InPoint FPCGPoint
---@param OutMetadata UPCGMetadata
---@param Iteration int64
function UPCGBlueprintElement:VariableLoopBody(InContext, InData, InPoint, OutMetadata, Iteration) end
---@param InContext FPCGContext
---@param InData UPCGPointData
---@param OutData UPCGPointData
---@param OptionalOutData UPCGPointData
---@param bGameThread boolean
function UPCGBlueprintElement:VariableLoop(InContext, InData, OutData, OptionalOutData, bGameThread) end
---@param InContext FPCGContext
---@param InData UPCGPointData
---@param InPoint FPCGPoint
---@param OutPoint FPCGPoint
---@param OutMetadata UPCGMetadata
---@param Iteration int64
function UPCGBlueprintElement:PointLoopBody(InContext, InData, InPoint, OutPoint, OutMetadata, Iteration) end
---@param InContext FPCGContext
---@param InData UPCGPointData
---@param OutData UPCGPointData
---@param OptionalOutData UPCGPointData
---@param bGameThread boolean
function UPCGBlueprintElement:PointLoop(InContext, InData, OutData, OptionalOutData, bGameThread) end
---@param InContext FPCGContext
---@param InOuterData UPCGPointData
---@param InInnerData UPCGPointData
---@param InOuterPoint FPCGPoint
---@param InInnerPoint FPCGPoint
---@param OutPoint FPCGPoint
---@param OutMetadata UPCGMetadata
---@param OuterIteration int64
---@param InnerIteration int64
function UPCGBlueprintElement:NestedLoopBody(InContext, InOuterData, InInnerData, InOuterPoint, InInnerPoint, OutPoint, OutMetadata, OuterIteration, InnerIteration) end
---@param InContext FPCGContext
---@param InOuterData UPCGPointData
---@param InInnerData UPCGPointData
---@param OutData UPCGPointData
---@param OptionalOutData UPCGPointData
---@param bGameThread boolean
function UPCGBlueprintElement:NestedLoop(InContext, InOuterData, InInnerData, OutData, OptionalOutData, bGameThread) end
---@param InContext FPCGContext
---@param Iteration int64
---@param InA UPCGSpatialData
---@param InB UPCGSpatialData
---@param OutPoint FPCGPoint
---@param OutMetadata UPCGMetadata
function UPCGBlueprintElement:IterationLoopBody(InContext, Iteration, InA, InB, OutPoint, OutMetadata) end
---@param InContext FPCGContext
---@param NumIterations int64
---@param OutData UPCGPointData
---@param OptionalA UPCGSpatialData
---@param OptionalB UPCGSpatialData
---@param OptionalOutData UPCGPointData
---@param bGameThread boolean
function UPCGBlueprintElement:IterationLoop(InContext, NumIterations, OutData, OptionalA, OptionalB, OptionalOutData, bGameThread) end
---@param InContext FPCGContext
function UPCGBlueprintElement:GetSeed(InContext) end
---@param InContext FPCGContext
function UPCGBlueprintElement:GetRandomStream(InContext) end
function UPCGBlueprintElement:GetContext() end
---@param InContext FPCGContext
---@param Input FPCGDataCollection
---@param Output FPCGDataCollection
function UPCGBlueprintElement:ExecuteWithContext(InContext, Input, Output) end


---@class UPCGBlueprintHelpers : UBlueprintFunctionLibrary
local UPCGBlueprintHelpers = {}

---@param InPoint FPCGPoint
function UPCGBlueprintHelpers:SetSeedFromPosition(InPoint) end
---@param InPoint FPCGPoint
---@param InLocalCenter FVector
function UPCGBlueprintHelpers:SetLocalCenter(InPoint, InLocalCenter) end
---@param InPoint FPCGPoint
---@param InExtents FVector
function UPCGBlueprintHelpers:SetExtents(InPoint, InExtents) end
---@param InComponent UPCGComponent
---@param bFlushCache boolean
function UPCGBlueprintHelpers:RefreshPCGRuntimeComponent(InComponent, bFlushCache) end
---@param InPoint FPCGPoint
function UPCGBlueprintHelpers:GetTransformedBounds(InPoint) end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintHelpers:GetTaskIdWithContext(ContextHandle) end
---@param Context FPCGContext
function UPCGBlueprintHelpers:GetTaskId(Context) end
---@param ContextHandle FPCGBlueprintContextHandle
---@param SpatialData UPCGSpatialData
function UPCGBlueprintHelpers:GetTargetActorWithContext(ContextHandle, SpatialData) end
---@param Context FPCGContext
---@param SpatialData UPCGSpatialData
function UPCGBlueprintHelpers:GetTargetActor(Context, SpatialData) end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintHelpers:GetSettingsWithContext(ContextHandle) end
---@param Context FPCGContext
function UPCGBlueprintHelpers:GetSettings(Context) end
---@param InPointA FPCGPoint
---@param InPointB FPCGPoint
---@param OptionalSettings UPCGSettings
---@param OptionalComponent UPCGComponent
function UPCGBlueprintHelpers:GetRandomStreamFromTwoPoints(InPointA, InPointB, OptionalSettings, OptionalComponent) end
---@param InPoint FPCGPoint
---@param OptionalSettings UPCGSettings
---@param OptionalComponent UPCGComponent
function UPCGBlueprintHelpers:GetRandomStreamFromPoint(InPoint, OptionalSettings, OptionalComponent) end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintHelpers:GetOriginalComponentWithContext(ContextHandle) end
---@param Context FPCGContext
function UPCGBlueprintHelpers:GetOriginalComponent(Context) end
---@param InPoint FPCGPoint
function UPCGBlueprintHelpers:GetLocalCenter(InPoint) end
---@param WorldContextObject UObject
---@param Location FVector
function UPCGBlueprintHelpers:GetInterpolatedPCGLandscapeLayerWeights(WorldContextObject, Location) end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintHelpers:GetInputDataWithContext(ContextHandle) end
---@param Context FPCGContext
function UPCGBlueprintHelpers:GetInputData(Context) end
---@param InPoint FPCGPoint
function UPCGBlueprintHelpers:GetExtents(InPoint) end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintHelpers:GetComponentWithContext(ContextHandle) end
---@param Context FPCGContext
function UPCGBlueprintHelpers:GetComponent(Context) end
---@param InActor AActor
---@param bIgnorePCGCreatedComponents boolean
function UPCGBlueprintHelpers:GetActorLocalBoundsPCG(InActor, bIgnorePCGCreatedComponents) end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGBlueprintHelpers:GetActorDataWithContext(ContextHandle) end
---@param Context FPCGContext
function UPCGBlueprintHelpers:GetActorData(Context) end
---@param InActor AActor
---@param bIgnorePCGCreatedComponents boolean
function UPCGBlueprintHelpers:GetActorBoundsPCG(InActor, bIgnorePCGCreatedComponents) end
function UPCGBlueprintHelpers:FlushPCGCache() end
---@param Struct int32
---@param PropertyPath FName
---@param OutputAttributeName FName
---@param bExtract boolean
---@param bStrictlySanitizeNames boolean
function UPCGBlueprintHelpers:ExtractStructureAsAttributeSet(Struct, PropertyPath, OutputAttributeName, bExtract, bStrictlySanitizeNames) end
---@param InData UPCGData
---@param ContextHandle FPCGBlueprintContextHandle
---@param bInitializeMetadata boolean
function UPCGBlueprintHelpers:DuplicateDataWithContext(InData, ContextHandle, bInitializeMetadata) end
---@param InData UPCGData
---@param Context FPCGContext
---@param bInitializeMetadata boolean
function UPCGBlueprintHelpers:DuplicateData(InData, Context, bInitializeMetadata) end
---@param InActor AActor
---@param bParseActor boolean
function UPCGBlueprintHelpers:CreatePCGDataFromActor(InActor, bParseActor) end
---@param InPosition FVector
function UPCGBlueprintHelpers:ComputeSeedFromPosition(InPosition) end


---@class UPCGBlueprintPinHelpers : UBlueprintFunctionLibrary
local UPCGBlueprintPinHelpers = {}

---@param Label FName
---@param bAllowMultipleData boolean
---@param bAllowMultipleConnections boolean
---@param bIsAdvancedPin boolean
---@param AllowedType EPCGExclusiveDataType
function UPCGBlueprintPinHelpers:MakePinProperty(Label, bAllowMultipleData, bAllowMultipleConnections, bIsAdvancedPin, AllowedType) end
---@param AllowedTypes int32
---@param TypeToCheck EPCGExclusiveDataType
function UPCGBlueprintPinHelpers:IsOfType(AllowedTypes, TypeToCheck) end
---@param AllowedTypes int32
---@param TypeToCheck EPCGExclusiveDataType
function UPCGBlueprintPinHelpers:IsExactlySameType(AllowedTypes, TypeToCheck) end
---@param InExclusiveDataType EPCGExclusiveDataType
function UPCGBlueprintPinHelpers:GetCorrespondingDataType(InExclusiveDataType) end
---@param PinProperty FPCGPinProperties
---@param Label FName
---@param bAllowMultipleData boolean
---@param bAllowMultipleConnections boolean
---@param bIsAdvancedPin boolean
---@param AllowedType EPCGExclusiveDataType
function UPCGBlueprintPinHelpers:BreakPinProperty(PinProperty, Label, bAllowMultipleData, bAllowMultipleConnections, bIsAdvancedPin, AllowedType) end


---@class UPCGBlueprintPointProcessorElement : UPCGBlueprintBaseElement
local UPCGBlueprintPointProcessorElement = {}

---@param InputPointData UPCGBasePointData
---@param OutputPointData UPCGBasePointData
function UPCGBlueprintPointProcessorElement:PointLoopInitialize(InputPointData, OutputPointData) end
---@param InputRange FPCGPointInputRange
---@param OutputRange FPCGPointOutputRange
function UPCGBlueprintPointProcessorElement:PointLoopBody(InputRange, OutputRange) end
---@param InputPointData UPCGBasePointData
---@param OutputPointData UPCGBasePointData
---@param bGameThread boolean
function UPCGBlueprintPointProcessorElement:PointLoop(InputPointData, OutputPointData, bGameThread) end
---@param NumIterations int32
---@param InputPointDataA UPCGBasePointData
---@param InputPointDataB UPCGBasePointData
---@param OutputPointData UPCGBasePointData
function UPCGBlueprintPointProcessorElement:IterationLoopInitialize(NumIterations, InputPointDataA, InputPointDataB, OutputPointData) end
---@param IterationIndex int32
---@param InputRangeA FPCGPointInputRange
---@param InputRangeB FPCGPointInputRange
---@param OutputRange FPCGPointOutputRange
function UPCGBlueprintPointProcessorElement:IterationLoopBody(IterationIndex, InputRangeA, InputRangeB, OutputRange) end
---@param NumIterations int32
---@param InputPointDataA UPCGBasePointData
---@param InputPointDataB UPCGBasePointData
---@param OutputPointData UPCGBasePointData
---@param bGameThread boolean
function UPCGBlueprintPointProcessorElement:IterationLoop(NumIterations, InputPointDataA, InputPointDataB, OutputPointData, bGameThread) end


---@class UPCGBlueprintPointProcessorSimpleElement : UPCGBlueprintBaseElement
---@field bInheritMetadata boolean
---@field bInheritSpatialData boolean
---@field PropertiesToAllocate int32
local UPCGBlueprintPointProcessorSimpleElement = {}

---@param InputRange FPCGPointInputRange
---@param OutputRange FPCGPointOutputRange
function UPCGBlueprintPointProcessorSimpleElement:RangePointLoopBody(InputRange, OutputRange) end
---@param InPointData UPCGBasePointData
---@param InPoint FPCGPoint
---@param OutPointData UPCGBasePointData
---@param OutPoint FPCGPoint
---@param PointIndex int64
function UPCGBlueprintPointProcessorSimpleElement:PointLoopBody(InPointData, InPoint, OutPointData, OutPoint, PointIndex) end
---@param InputPointData UPCGBasePointData
---@param OutputPointData UPCGBasePointData
function UPCGBlueprintPointProcessorSimpleElement:Initialize(InputPointData, OutputPointData) end


---@class UPCGBlueprintSettings : UPCGSettings
---@field BlueprintElementType TSubclassOf<UPCGBlueprintBaseElement>
---@field BlueprintElementInstance UPCGBlueprintBaseElement
local UPCGBlueprintSettings = {}

---@param InElementType TSubclassOf<UPCGBlueprintElement>
---@param ElementInstance UPCGBlueprintElement
function UPCGBlueprintSettings:SetElementType(InElementType, ElementInstance) end
---@param InElementType TSubclassOf<UPCGBlueprintBaseElement>
---@param ElementInstance UPCGBlueprintBaseElement
function UPCGBlueprintSettings:SetBlueprintElementType(InElementType, ElementInstance) end
function UPCGBlueprintSettings:GetElementType() end


---@class UPCGBlurSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field NumIterations int32
---@field SearchDistance double
---@field BlurMode EPCGBlurElementMode
---@field bUseCustomStandardDeviation boolean
---@field CustomStandardDeviation double
local UPCGBlurSettings = {}



---@class UPCGBooleanSelectSettings : UPCGControlFlowSettings
---@field bUseInputB boolean
local UPCGBooleanSelectSettings = {}



---@class UPCGBoundsFromMeshSettings : UPCGSettings
---@field MeshAttribute FPCGAttributePropertyInputSelector
---@field bSilenceAttributeNotFoundErrors boolean
---@field bSynchronousLoad boolean
local UPCGBoundsFromMeshSettings = {}



---@class UPCGBoundsModifierSettings : UPCGSettings
---@field Mode EPCGBoundsModifierMode
---@field BoundsMin FVector
---@field BoundsMax FVector
---@field bAffectSteepness boolean
---@field Steepness float
local UPCGBoundsModifierSettings = {}



---@class UPCGBranchSettings : UPCGControlFlowSettings
---@field bOutputToB boolean
local UPCGBranchSettings = {}



---@class UPCGCleanSplineSettings : UPCGSettings
---@field bFuseColocatedControlPoints boolean
---@field ColocationDistanceThreshold double
---@field bUseSplineLocalSpace boolean
---@field FuseMode EPCGControlPointFuseMode
---@field bRemoveCollinearControlPoints boolean
---@field CollinearAngleThreshold double
---@field bUseRadians boolean
local UPCGCleanSplineSettings = {}



---@class UPCGClipPathsSettings : UPCGSettings
---@field Operation EPCGClipPathOperation
---@field SplineMaxDiscretizationError double
local UPCGClipPathsSettings = {}



---@class UPCGClusterSettings : UPCGSettings
---@field Algorithm EPCGClusterAlgorithm
---@field NumClusters int32
---@field ClusterAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field MaxIterations int32
---@field Tolerance double
---@field bOutputFinalCentroids boolean
---@field bOutputFinalCentroidElementCount boolean
---@field FinalCentroidElementCountAttribute FPCGAttributePropertyOutputNoSourceSelector
local UPCGClusterSettings = {}



---@class UPCGCollapsePointsSettings : UPCGSettings
---@field DistanceThreshold double
---@field Mode EPCGCollapseMode
---@field ComparisonMode EPCGCollapseComparisonMode
---@field VisitOrder EPCGCollapseVisitOrder
---@field VisitOrderAttribute FPCGAttributePropertyInputSelector
---@field bUseMergeWeightAttribute boolean
---@field MergeWeightAttribute FPCGAttributePropertyInputSelector
---@field AttributesToMerge TArray<FPCGAttributePropertyOutputNoSourceSelector>
local UPCGCollapsePointsSettings = {}



---@class UPCGCollapseSettings : UPCGSettings
---@field bPassThroughEmptyAttributeSets boolean
local UPCGCollapseSettings = {}



---@class UPCGCollisionShapeData : UPCGSpatialDataWithPointCache
---@field Transform FTransform
---@field CachedBounds FBox
---@field CachedStrictBounds FBox
local UPCGCollisionShapeData = {}



---@class UPCGCollisionWrapperData : UPCGSpatialData
---@field PointData UPCGBasePointData
---@field CollisionSelector FPCGAttributePropertyInputSelector
---@field CollisionQueryFlag EPCGCollisionQueryFlag
local UPCGCollisionWrapperData = {}



---@class UPCGCombinePointsSettings : UPCGSettings
---@field bCenterPivot boolean
---@field bUseFirstPointTransform boolean
---@field PointTransform FTransform
local UPCGCombinePointsSettings = {}



---@class UPCGComponent : UActorComponent
---@field Seed int32
---@field bActivated boolean
---@field bIsComponentPartitioned boolean
---@field GenerationTrigger EPCGComponentGenerationTrigger
---@field bGenerateOnDropWhenTriggerOnDemand boolean
---@field bOverrideGenerationRadii boolean
---@field GenerationRadii FPCGRuntimeGenerationRadii
---@field SchedulingPolicyClass TSubclassOf<UPCGSchedulingPolicyBase>
---@field SchedulingPolicy UPCGSchedulingPolicyBase
---@field ToolDataContainer FPCGInteractiveToolDataContainer
---@field OnPCGGraphStartGeneratingExternal FPCGComponentOnPCGGraphStartGeneratingExternal
---@field OnPCGGraphCancelledExternal FPCGComponentOnPCGGraphCancelledExternal
---@field OnPCGGraphGeneratedExternal FPCGComponentOnPCGGraphGeneratedExternal
---@field OnPCGGraphCleanedExternal FPCGComponentOnPCGGraphCleanedExternal
---@field OnPCGLinkClearedExternal FPCGComponentOnPCGLinkClearedExternal
---@field bGenerated boolean
---@field bRuntimeGenerated boolean
---@field PostGenerateFunctionNames TArray<FName>
---@field GraphInstance UPCGGraphInstance
---@field GenerationGridSize uint32
---@field CurrentEditingMode EPCGEditorDirtyMode
---@field SerializedEditingMode EPCGEditorDirtyMode
---@field InputType EPCGComponentInput
---@field bParseActorComponents boolean
---@field RuntimeGridDescriptorHash uint32
---@field CachedPCGData UPCGData
---@field CachedInputData UPCGData
---@field CachedActorData UPCGData
---@field CachedLandscapeData UPCGData
---@field CachedLandscapeHeightData UPCGData
---@field ManagedResourceContainer FPCGManagedResourceContainer
---@field GeneratedResources TArray<UPCGManagedResource>
---@field LastGeneratedBounds FBox
---@field GeneratedGraphOutput FPCGDataCollection
---@field PerPinGeneratedOutput TMap<FString, FPCGDataCollection>
---@field bIsComponentLocal boolean
---@field bProceduralInstancesInUse boolean
---@field bOverrideUseActorComponentlessGeneration boolean
---@field bUseActorComponentlessGeneration boolean
---@field SourceDataContainer FPCGSourceDataContainer
local UPCGComponent = {}

---@param InGraph UPCGGraphInterface
function UPCGComponent:SetGraph(InGraph) end
---@param InEditingMode EPCGEditorDirtyMode
---@param InSerializedEditingMode EPCGEditorDirtyMode
function UPCGComponent:SetEditingMode(InEditingMode, InSerializedEditingMode) end
function UPCGComponent:NotifyPropertiesChangedFromBlueprint() end
function UPCGComponent:GetSerializedEditingMode() end
function UPCGComponent:GetGraph() end
function UPCGComponent:GetGeneratedGraphOutput() end
function UPCGComponent:GetEditingMode() end
---@param bForce boolean
function UPCGComponent:GenerateLocal(bForce) end
---@param bForce boolean
function UPCGComponent:Generate(bForce) end
---@param TemplateActor UClass
function UPCGComponent:ClearPCGLink(TemplateActor) end
---@param bRemoveComponents boolean
function UPCGComponent:CleanupLocal(bRemoveComponents) end
---@param bRemoveComponents boolean
function UPCGComponent:Cleanup(bRemoveComponents) end
---@param InResource UPCGManagedResource
function UPCGComponent:AddToManagedResources(InResource) end
---@param InComponents TArray<UActorComponent>
function UPCGComponent:AddComponentsToManagedResources(InComponents) end
---@param InActors TArray<AActor>
function UPCGComponent:AddActorsToManagedResources(InActors) end


---@class UPCGComputeDataInterface : UComputeDataInterface
---@field GraphBindingIndex int32
---@field OutputPinLabel FName
---@field OutputPinLabelAlias FName
---@field DownstreamInputPinLabelAliases TArray<FName>
---@field bProducedByCPU boolean
---@field ProducerKernel UPCGComputeKernel
---@field ProducerSettings TSoftObjectPtr<UPCGSettings>
local UPCGComputeDataInterface = {}



---@class UPCGComputeDataProvider : UComputeDataProvider
---@field ProducerKernel UPCGComputeKernel
---@field ProducerSettings UPCGSettings
local UPCGComputeDataProvider = {}



---@class UPCGComputeGraph : UComputeGraph
---@field KernelToNode TArray<TSoftObjectPtr<UPCGNode>>
---@field StaticMeshSpawners TArray<UPCGStaticMeshSpawnerKernel>
---@field bLogDataDescriptions boolean
---@field KernelBindingToPinLabel TMap<int32, FName>
---@field DownstreamToUpstreamBinding TMap<int32, int32>
---@field StaticAttributeTable FPCGKernelAttributeTable
---@field StaticDataLabelsTable TMap<int32, FPCGPinDataLabels>
---@field StringTable TArray<FString>
---@field KernelPinToFirstBinding TMap<FPCGKernelPin, int32>
---@field CPUDataBindingToVirtualPinLabel TMap<int32, FName>
---@field KernelPinToVirtualPinLabel TMap<FPCGKernelPin, FName>
---@field VirtualInputPinToType TMap<FName, FPCGDataTypeIdentifier>
local UPCGComputeGraph = {}



---@class UPCGComputeGraphSettings : UPCGSettings
---@field ComputeGraphIndex int32
local UPCGComputeGraphSettings = {}



---@class UPCGComputeKernel : UComputeKernel
---@field PCGKernelFlags EPCGComputeKernelFlags
---@field KernelIndex int32
---@field SettingsPath TSoftObjectPtr<UPCGSettings>
---@field NodePath TSoftObjectPtr<UPCGNode>
---@field bInitialized boolean
---@field StaticLogEntries TArray<FPCGKernelLogEntry>
---@field CachedOverridableParams TArray<FPCGKernelOverridableParam>
local UPCGComputeKernel = {}



---@class UPCGComputeKernelSource : UComputeKernelSource
local UPCGComputeKernelSource = {}


---@class UPCGComputeSource : UComputeSource
local UPCGComputeSource = {}


---@class UPCGControlFlowSettings : UPCGSettings
local UPCGControlFlowSettings = {}


---@class UPCGConvertToAttributeSetSettings : UPCGSettings
---@field PropertiesToConvert TMap<FPCGAttributePropertyInputSelector, FPCGAttributePropertyOutputSelector>
---@field bOverrideExistingAttributes boolean
local UPCGConvertToAttributeSetSettings = {}



---@class UPCGConvertToDataViewSettings : UPCGSettings
---@field bSelectionAsInput boolean
---@field SelectionSources FString
---@field Selection FPCGDataViewSelection
local UPCGConvertToDataViewSettings = {}



---@class UPCGConvertToPointDataSettings : UPCGCollapseSettings
---@field bMatchAttributeNamesWithPropertyNames boolean
---@field AttributeToConvert TMap<FPCGAttributePropertyInputSelector, FPCGAttributePropertyOutputSelector>
---@field bDeleteOriginalRemappedAttribute boolean
local UPCGConvertToPointDataSettings = {}



---@class UPCGConvexHull2DSettings : UPCGSettings
local UPCGConvexHull2DSettings = {}


---@class UPCGCopyAttributesSettings : UPCGSettings
---@field Operation EPCGCopyAttributesOperation
---@field bCopyAllAttributes boolean
---@field bCopyAllDomains boolean
---@field MetadataDomainsMapping TMap<FName, FName>
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
local UPCGCopyAttributesSettings = {}



---@class UPCGCopyPointsAnalysisDataInterface : UPCGKernelParamsDataInterface
local UPCGCopyPointsAnalysisDataInterface = {}


---@class UPCGCopyPointsAnalysisDataProvider : UPCGKernelParamsDataProvider
local UPCGCopyPointsAnalysisDataProvider = {}


---@class UPCGCopyPointsAnalysisKernel : UPCGComputeKernel
local UPCGCopyPointsAnalysisKernel = {}


---@class UPCGCopyPointsDataInterface : UPCGKernelParamsDataInterface
local UPCGCopyPointsDataInterface = {}


---@class UPCGCopyPointsDataProvider : UPCGKernelParamsDataProvider
local UPCGCopyPointsDataProvider = {}


---@class UPCGCopyPointsKernel : UPCGComputeKernel
---@field bMatchBasedOnAttribute boolean
local UPCGCopyPointsKernel = {}



---@class UPCGCopyPointsSettings : UPCGSettings
---@field RotationInheritance EPCGCopyPointsInheritanceMode
---@field bApplyTargetRotationToPositions boolean
---@field ScaleInheritance EPCGCopyPointsInheritanceMode
---@field bApplyTargetScaleToPositions boolean
---@field ColorInheritance EPCGCopyPointsInheritanceMode
---@field SeedInheritance EPCGCopyPointsInheritanceMode
---@field AttributeInheritance EPCGCopyPointsMetadataInheritanceMode
---@field TagInheritance EPCGCopyPointsTagInheritanceMode
---@field bCopyEachSourceOnEveryTarget boolean
---@field bMatchBasedOnAttribute boolean
---@field MatchAttribute FName
local UPCGCopyPointsSettings = {}



---@class UPCGCopyToRenderTargetSettings : UPCGSettings
---@field bOverrideFromInput boolean
---@field RenderTargets TArray<TSoftObjectPtr<UTextureRenderTarget2D>>
---@field RenderTargetAttribute FPCGAttributePropertyInputSelector
---@field bSynchronousLoad boolean
local UPCGCopyToRenderTargetSettings = {}



---@class UPCGCountUniqueAttributeValuesDataInterface : UPCGComputeDataInterface
---@field AttributeToCountName FName
---@field bEmitPerDataCounts boolean
---@field bOutputRawBuffer boolean
local UPCGCountUniqueAttributeValuesDataInterface = {}



---@class UPCGCountUniqueAttributeValuesDataProvider : UPCGComputeDataProvider
local UPCGCountUniqueAttributeValuesDataProvider = {}


---@class UPCGCountUniqueAttributeValuesKernel : UPCGAttributeAnalysisKernelBase
local UPCGCountUniqueAttributeValuesKernel = {}


---@class UPCGCreateAttributeSetSettings : UPCGSettings
---@field AttributeTypes FPCGMetadataTypesConstantStruct
---@field OutputTarget FPCGAttributePropertyOutputNoSourceSelector
local UPCGCreateAttributeSetSettings = {}



---@class UPCGCreateCollisionDataSettings : UPCGSettings
---@field CollisionAttribute FPCGAttributePropertyInputSelector
---@field CollisionQueryFlag EPCGCollisionQueryFlag
---@field bWarnIfAttributeCouldNotBeUsed boolean
---@field bSynchronousLoad boolean
local UPCGCreateCollisionDataSettings = {}



---@class UPCGCreateComplexConstantSettings : UPCGSettings
---@field Properties FInstancedPropertyBag
---@field TargetMetadataDomain FName
local UPCGCreateComplexConstantSettings = {}



---@class UPCGCreatePointsGridSettings : UPCGSettings
---@field GridExtents FVector
---@field CellSize FVector
---@field PointSteepness float
---@field CoordinateSpace EPCGCoordinateSpace
---@field bSetPointsBounds boolean
---@field bCullPointsOutsideVolume boolean
---@field PointPosition EPCGPointPosition
local UPCGCreatePointsGridSettings = {}



---@class UPCGCreatePointsSettings : UPCGSettings
---@field PointsToCreate TArray<FPCGPoint>
---@field CoordinateSpace EPCGCoordinateSpace
---@field bCullPointsOutsideVolume boolean
local UPCGCreatePointsSettings = {}



---@class UPCGCreatePointsSphereSettings : UPCGSettings
---@field SphereGeneration EPCGSphereGeneration
---@field CoordinateSpace EPCGCoordinateSpace
---@field PointOrientation EPCGSpherePointOrientation
---@field Origin FVector
---@field Radius double
---@field GeodesicSubdivisions int32
---@field Theta double
---@field Phi double
---@field LatitudinalSegments int32
---@field LongitudinalSegments int32
---@field SampleCount int32
---@field PoissonDistance double
---@field PoissonMaxAttempts int32
---@field LatitudinalStartAngle double
---@field LatitudinalEndAngle double
---@field LongitudinalStartAngle double
---@field LongitudinalEndAngle double
---@field Jitter double
---@field PointSteepness float
---@field bCullPointsOutsideVolume boolean
---@field PointLimit int32
local UPCGCreatePointsSphereSettings = {}



---@class UPCGCreatePolygon2DSettings : UPCGSettings
---@field InputType EPCGCreatePolygonInputType
---@field bUseHoleAttribute boolean
---@field HoleIndexAttribute FPCGAttributePropertyInputSelector
---@field bUsePolygonWidthAttribute boolean
---@field PolygonWidthAttribute FPCGAttributePropertyInputSelector
---@field OpenPolygonWidth double
---@field SplineMaxDiscretizationError double
---@field DefaultPolygonNormal FVector
---@field DefaultPolygonNormalBehavior EPCGCreatePolygonDefaultNormalBehavior
---@field JoinType EPCGPolygonJoinType
---@field EndType EPCGPolygonEndType
local UPCGCreatePolygon2DSettings = {}



---@class UPCGCreateSplineSettings : UPCGSettings
---@field Mode EPCGCreateSplineMode
---@field bClosedLoop boolean
---@field bLinear boolean
---@field bApplyCustomTangents boolean
---@field ArriveTangentAttribute FName
---@field LeaveTangentAttribute FName
---@field bUseInterpTypeAttribute boolean
---@field InterpTypeAttribute FName
---@field TagsToAddOnComponents TArray<FName>
---@field TargetActor TSoftObjectPtr<AActor>
---@field PostProcessFunctionNames TArray<FName>
local UPCGCreateSplineSettings = {}



---@class UPCGCreateSurfaceFromPolygon2DSettings : UPCGSettings
local UPCGCreateSurfaceFromPolygon2DSettings = {}


---@class UPCGCreateSurfaceFromSplineSettings : UPCGSettings
local UPCGCreateSurfaceFromSplineSettings = {}


---@class UPCGCreateTargetActor : UPCGSettings
---@field TemplateActor AActor
---@field AttachOptions EPCGAttachOptions
---@field RootActor TSoftObjectPtr<AActor>
---@field ActorLabel FString
---@field ActorPivot FTransform
---@field CommaSeparatedActorTags FString
---@field TagsToAddOnActor TArray<FName>
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field PostProcessFunctionNames TArray<FName>
---@field DataLayerSettings FPCGDataLayerSettings
---@field HLODSettings FPCGHLODSettings
---@field bDeleteActorsBeforeGeneration boolean
---@field OverrideTemplateActorClass TSubclassOf<AActor>
---@field TemplateActorClass TSubclassOf<AActor>
---@field bAllowTemplateActorEditing boolean
local UPCGCreateTargetActor = {}



---@class UPCGCullPointsOutsideActorBoundsDataInterface : UPCGComputeDataInterface
local UPCGCullPointsOutsideActorBoundsDataInterface = {}


---@class UPCGCullPointsOutsideActorBoundsDataProvider : UPCGComputeDataProvider
local UPCGCullPointsOutsideActorBoundsDataProvider = {}


---@class UPCGCullPointsOutsideActorBoundsKernel : UPCGComputeKernel
local UPCGCullPointsOutsideActorBoundsKernel = {}


---@class UPCGCullPointsOutsideActorBoundsSettings : UPCGSettings
---@field BoundsExpansion float
---@field Mode EPCGCullPointsMode
local UPCGCullPointsOutsideActorBoundsSettings = {}



---@class UPCGCustomComputeKernelDataProvider : UPCGComputeDataProvider
---@field Kernel UPCGComputeKernel
local UPCGCustomComputeKernelDataProvider = {}



---@class UPCGCustomHLSLDataInterface : UPCGKernelParamsDataInterface
local UPCGCustomHLSLDataInterface = {}


---@class UPCGCustomHLSLDataProvider : UPCGKernelParamsDataProvider
local UPCGCustomHLSLDataProvider = {}


---@class UPCGCustomHLSLKernel : UPCGComputeKernel
---@field ParsedSources TArray<FPCGCustomHLSLParsedSource>
---@field KernelAttributeKeys TArray<FPCGKernelAttributeKey>
---@field PinDataLabels FPCGPinDataLabels
---@field PinCreatedAttributeKeys TMap<FName, FPCGKernelAttributeKeyList>
---@field PinToPropertiesWithSetters TMap<FName, int32>
---@field PinToPropertiesWithSingleConstantSetters TMap<FName, int32>
---@field PinWrittenTransformSetters TMap<FName, int32>
---@field PinsRequiringZeroInitialization TArray<FName>
local UPCGCustomHLSLKernel = {}



---@class UPCGCustomHLSLSettings : UPCGSettings
---@field KernelType EPCGKernelType
---@field NumElements int32
---@field NumElementsX int32
---@field NumElementsY int32
---@field NumElementsZ int32
---@field TextureFormat EPCGRenderTargetFormat
---@field TextureFilter EPCGTextureFilter
---@field bOverrideTextureTransform boolean
---@field TextureTransform FTransform
---@field DispatchThreadCount EPCGDispatchThreadCount
---@field ThreadCountMultiplier int32
---@field FixedThreadCount int32
---@field ThreadCountInputPinLabels TArray<FName>
---@field InputPins TArray<FPCGPinProperties>
---@field OutputPins TArray<FPCGPinPropertiesGPU>
---@field bMuteUnwrittenPinDataErrors boolean
---@field bPerPinAttributeCreationSettings boolean
---@field bUseLegacyDataCollectionAPI boolean
local UPCGCustomHLSLSettings = {}

function UPCGCustomHLSLSettings:DisplayNumElements3D() end
function UPCGCustomHLSLSettings:DisplayNumElements2D() end
function UPCGCustomHLSLSettings:DisplayNumElements1D() end


---@class UPCGCustomKernelDataInterface : UPCGComputeDataInterface
---@field Kernel UPCGComputeKernel
---@field Settings TSoftObjectPtr<UPCGSettings>
local UPCGCustomKernelDataInterface = {}



---@class UPCGData : UObject
---@field UID uint64
---@field MetaData UPCGMetadata
local UPCGData = {}

function UPCGData:MutableMetadata() end
function UPCGData:ConstMetadata() end


---@class UPCGDataAsset : UObject
---@field Data FPCGDataCollection
---@field Name FString
local UPCGDataAsset = {}



---@class UPCGDataAttributesAndTagsSettingsBase : UPCGSettings
---@field AttributesTagsMapping TMap<FString, FPCGAttributePropertyOutputSelector>
---@field bDeleteInputsAfterOperation boolean
local UPCGDataAttributesAndTagsSettingsBase = {}



---@class UPCGDataAttributesToTagsSettings : UPCGDataAttributesAndTagsSettingsBase
---@field bDiscardNonParseableAttributeTypes boolean
---@field bDiscardAttributeValue boolean
---@field bTreatStringAttributesAsTags boolean
local UPCGDataAttributesToTagsSettings = {}



---@class UPCGDataBinding : UObject
---@field Graph UPCGComputeGraph
---@field InputDataCollection FPCGDataCollection
---@field OutputDataCollection FPCGDataCollection
---@field MeshSpawnersToPrimitives TMap<UComputeKernel, FPCGSpawnerPrimitives>
---@field CompletedMeshSpawners TArray<UComputeKernel>
---@field DataToDebug TArray<FPCGDataToDebug>
---@field DataToInspect TArray<FPCGDataToDebug>
---@field AttributeTable FPCGKernelAttributeTable
---@field StringTable TArray<FString>
local UPCGDataBinding = {}



---@class UPCGDataCollectionDataInterface : UPCGExportableDataInterface
---@field bRequiresZeroInitialization boolean
---@field ElementCountMultiplier uint32
---@field bLegacyAllowSettersOnInputs boolean
local UPCGDataCollectionDataInterface = {}



---@class UPCGDataCollectionDataProvider : UPCGExportableDataProvider
local UPCGDataCollectionDataProvider = {}


---@class UPCGDataCollectionExporter : UPCGAssetExporter
---@field Data FPCGDataCollection
local UPCGDataCollectionExporter = {}



---@class UPCGDataFromActorSettings : UPCGSettings
---@field ActorSelector FPCGActorSelectorSettings
---@field ComponentSelector FPCGComponentSelectorSettings
---@field Mode EPCGGetDataFromActorMode
---@field bIgnorePCGGeneratedComponents boolean
---@field bAlsoOutputSinglePointData boolean
---@field bComponentsMustOverlapSelf boolean
---@field bGetDataOnAllGrids boolean
---@field AllowedGrids int32
---@field bMergeSinglePointData boolean
---@field ExpectedPins TArray<FName>
---@field PropertyName FName
---@field bAlwaysRequeryActors boolean
---@field bSilenceSanitizedAttributeNameWarnings boolean
---@field bSilenceReservedAttributeNameWarnings boolean
---@field bDisplayModeSettings boolean
local UPCGDataFromActorSettings = {}



---@class UPCGDataFromTool : UPCGSettings
---@field ToolTag FName
---@field DataInstance FName
local UPCGDataFromTool = {}



---@class UPCGDataFunctionLibrary : UBlueprintFunctionLibrary
local UPCGDataFunctionLibrary = {}

---@param Data UPCGData
---@param Tags TSet<FString>
---@param Pin FName
function UPCGDataFunctionLibrary:MakeTaggedData(Data, Tags, Pin) end
---@param InCollection FPCGDataCollection
---@param InTag FString
---@param OutTaggedData TArray<FPCGTaggedData>
---@param InDataTypeClass TSubclassOf<UPCGData>
function UPCGDataFunctionLibrary:GetTypedInputsByTag(InCollection, InTag, OutTaggedData, InDataTypeClass) end
---@param InCollection FPCGDataCollection
---@param InPinLabel FName
---@param OutTaggedData TArray<FPCGTaggedData>
---@param InDataTypeClass TSubclassOf<UPCGData>
function UPCGDataFunctionLibrary:GetTypedInputsByPinLabel(InCollection, InPinLabel, OutTaggedData, InDataTypeClass) end
---@param InCollection FPCGDataCollection
---@param InPin FPCGPinProperties
---@param OutTaggedData TArray<FPCGTaggedData>
---@param InDataTypeClass TSubclassOf<UPCGData>
function UPCGDataFunctionLibrary:GetTypedInputsByPin(InCollection, InPin, OutTaggedData, InDataTypeClass) end
---@param InCollection FPCGDataCollection
---@param OutTaggedData TArray<FPCGTaggedData>
---@param InDataTypeClass TSubclassOf<UPCGData>
function UPCGDataFunctionLibrary:GetTypedInputs(InCollection, OutTaggedData, InDataTypeClass) end
---@param InCollection FPCGDataCollection
---@param InTag FString
function UPCGDataFunctionLibrary:GetParamsByTag(InCollection, InTag) end
---@param InCollection FPCGDataCollection
---@param InPinLabel FName
function UPCGDataFunctionLibrary:GetParamsByPinLabel(InCollection, InPinLabel) end
---@param InCollection FPCGDataCollection
function UPCGDataFunctionLibrary:GetParams(InCollection) end
---@param InCollection FPCGDataCollection
---@param InTag FString
function UPCGDataFunctionLibrary:GetInputsByTag(InCollection, InTag) end
---@param InCollection FPCGDataCollection
---@param InPinLabel FName
function UPCGDataFunctionLibrary:GetInputsByPinLabel(InCollection, InPinLabel) end
---@param InCollection FPCGDataCollection
function UPCGDataFunctionLibrary:GetInputs(InCollection) end
---@param InCollection FPCGDataCollection
function UPCGDataFunctionLibrary:GetAllSettings(InCollection) end
---@param TaggedData FPCGTaggedData
---@param Data UPCGData
---@param Tags TSet<FString>
---@param Pin FName
---@param bIsUsedMultipleTimes boolean
function UPCGDataFunctionLibrary:BreakTaggedData(TaggedData, Data, Tags, Pin, bIsUsedMultipleTimes) end
---@param InCollection FPCGDataCollection
---@param InData UPCGData
---@param InPinLabel FName
---@param InTags TArray<FString>
function UPCGDataFunctionLibrary:AddToCollection(InCollection, InData, InPinLabel, InTags) end


---@class UPCGDataLabelResolverDataInterface : UPCGComputeDataInterface
---@field PinLabel FName
---@field bIsInput boolean
---@field Kernel UPCGComputeKernel
local UPCGDataLabelResolverDataInterface = {}



---@class UPCGDataLabelResolverDataProvider : UPCGComputeDataProvider
---@field Kernel UPCGComputeKernel
---@field PinLabel FName
---@field bIsInput boolean
local UPCGDataLabelResolverDataProvider = {}



---@class UPCGDataNumDataInterface : UPCGComputeDataInterface
local UPCGDataNumDataInterface = {}


---@class UPCGDataNumDataProvider : UPCGComputeDataProvider
local UPCGDataNumDataProvider = {}


---@class UPCGDataNumKernel : UPCGComputeKernel
---@field OutCountAttributeKey FPCGKernelAttributeKey
local UPCGDataNumKernel = {}



---@class UPCGDataNumSettings : UPCGSettings
---@field OutputAttributeName FName
local UPCGDataNumSettings = {}



---@class UPCGDataTableRowToParamDataSettings : UPCGSettings
---@field RowName FName
---@field DataTable TSoftObjectPtr<UDataTable>
---@field bSynchronousLoad boolean
local UPCGDataTableRowToParamDataSettings = {}



---@class UPCGDataTypeIdentifierHelpers : UBlueprintFunctionLibrary
local UPCGDataTypeIdentifierHelpers = {}

---@param This FPCGDataTypeIdentifier
function UPCGDataTypeIdentifierHelpers:IsValid(This) end
---@param This FPCGDataTypeIdentifier
---@param Other FPCGDataTypeIdentifier
function UPCGDataTypeIdentifierHelpers:IsSameType(This, Other) end
---@param This FPCGDataTypeIdentifier
---@param Other FPCGDataTypeIdentifier
function UPCGDataTypeIdentifierHelpers:IsIdentical(This, Other) end
---@param This FPCGDataTypeIdentifier
function UPCGDataTypeIdentifierHelpers:IsComposition(This) end
---@param LegacyDataType EPCGExclusiveDataType
function UPCGDataTypeIdentifierHelpers:GetIdentifierFromLegacyType(LegacyDataType) end
---@param Class TSubclassOf<UPCGData>
function UPCGDataTypeIdentifierHelpers:GetIdentifierFromClass(Class) end


---@class UPCGDataViewCSVConverter : UPCGDataViewConverterBase
local UPCGDataViewCSVConverter = {}


---@class UPCGDataViewConverterBase : UObject
local UPCGDataViewConverterBase = {}


---@class UPCGDataViewData : UPCGData
---@field DataView FPCGDataView
local UPCGDataViewData = {}



---@class UPCGDataViewJsonConverter : UPCGDataViewConverterBase
local UPCGDataViewJsonConverter = {}


---@class UPCGDataViewToStringSettings : UPCGSettings
---@field ConverterClass TSubclassOf<UPCGDataViewConverterBase>
---@field ConverterParameters FInstancedStruct
local UPCGDataViewToStringSettings = {}



---@class UPCGDebugDataInterface : UPCGComputeDataInterface
---@field DebugBufferSizeFloats uint32
local UPCGDebugDataInterface = {}



---@class UPCGDebugDataProvider : UPCGComputeDataProvider
local UPCGDebugDataProvider = {}


---@class UPCGDebugDrawComponent : UDebugDrawComponent
local UPCGDebugDrawComponent = {}


---@class UPCGDebugSettings : UPCGSettings
---@field TargetActor TSoftObjectPtr<AActor>
local UPCGDebugSettings = {}



---@class UPCGDefaultActorExecutionSource : UPCGDefaultWorldObjectExecutionSource
local UPCGDefaultActorExecutionSource = {}


---@class UPCGDefaultExecutionSource : UObject
---@field GraphInterface UPCGGraphInterface
local UPCGDefaultExecutionSource = {}



---@class UPCGDefaultWorldObjectExecutionSource : UPCGDefaultExecutionSource
---@field ManagedResourceContainer FPCGManagedResourceContainer
local UPCGDefaultWorldObjectExecutionSource = {}



---@class UPCGDeleteAttributesSettings : UPCGSettings
---@field Operation EPCGAttributeFilterOperation
---@field Operator EPCGStringMatchingOperator
---@field SelectedAttributes FString
---@field bTokenizeOnWhiteSpace boolean
---@field MetadataDomain FName
local UPCGDeleteAttributesSettings = {}



---@class UPCGDeleteTagsSettings : UPCGSettings
---@field Operation EPCGTagFilterOperation
---@field Operator EPCGStringMatchingOperator
---@field SelectedTags FString
---@field bTokenizeOnWhiteSpace boolean
local UPCGDeleteTagsSettings = {}



---@class UPCGDensityFilterSettings : UPCGSettings
---@field LowerBound float
---@field UpperBound float
---@field bInvertFilter boolean
---@field bNormalizeOutputDensity boolean
local UPCGDensityFilterSettings = {}



---@class UPCGDensityRemapSettings : UPCGSettings
---@field InRangeMin float
---@field InRangeMax float
---@field OutRangeMin float
---@field OutRangeMax float
---@field bExcludeValuesOutsideInputRange boolean
local UPCGDensityRemapSettings = {}



---@class UPCGDeterminismTestBlueprintBase : UObject
local UPCGDeterminismTestBlueprintBase = {}

---@param InPCGNode UPCGNode
---@param InOutTestResult FDeterminismTestResult
function UPCGDeterminismTestBlueprintBase:ExecuteTest(InPCGNode, InOutTestResult) end


---@class UPCGDifferenceData : UPCGSpatialDataWithPointCache
---@field bDiffMetadata boolean
---@field Source UPCGSpatialData
---@field Difference UPCGSpatialData
---@field DifferencesUnion UPCGUnionData
---@field DensityFunction EPCGDifferenceDensityFunction
local UPCGDifferenceData = {}

---@param InDensityFunction EPCGDifferenceDensityFunction
function UPCGDifferenceData:SetDensityFunction(InDensityFunction) end
---@param InDifference UPCGSpatialData
function UPCGDifferenceData:K2_AddDifference(InDifference) end
---@param InData UPCGSpatialData
function UPCGDifferenceData:Initialize(InData) end


---@class UPCGDifferenceSettings : UPCGSettings
---@field DensityFunction EPCGDifferenceDensityFunction
---@field Mode EPCGDifferenceMode
---@field bDiffMetadata boolean
---@field bKeepZeroDensityPoints boolean
local UPCGDifferenceSettings = {}



---@class UPCGDistanceSettings : UPCGSettings
---@field bOutputToAttribute boolean
---@field OutputAttribute FPCGAttributePropertySelector
---@field bOutputDistanceVector boolean
---@field bSetDensity boolean
---@field MaximumDistance double
---@field SourceShape PCGDistanceShape
---@field TargetShape PCGDistanceShape
---@field bCheckSourceAgainstRespectiveTarget boolean
local UPCGDistanceSettings = {}



---@class UPCGDownloadFromGPUSettings : UPCGSettings
local UPCGDownloadFromGPUSettings = {}


---@class UPCGDownsampleTextureSettings : UPCGSettings
---@field Mode EPCGTextureDownsampleMode
---@field bPadResolutionToSquare boolean
---@field bPadResolutionToNextPowerOfTwo boolean
local UPCGDownsampleTextureSettings = {}



---@class UPCGDummyGetPropertyTest : UObject
---@field Int64Property int64
---@field DoubleProperty double
local UPCGDummyGetPropertyTest = {}



---@class UPCGDuplicateCrossSectionsSettings : UPCGSubdivisionBaseSettings
---@field bExtrudeVectorAsAttribute boolean
---@field ExtrudeVector FVector
---@field ExtrudeVectorAttribute FPCGAttributePropertyInputSelector
---@field bExtraOutputAttributesOnDataDomain boolean
---@field bOutputSplineIndexAttribute boolean
---@field SplineIndexAttributeName FName
---@field bSilenceGrammarDoesNotFitErrors boolean
local UPCGDuplicateCrossSectionsSettings = {}



---@class UPCGDuplicatePointSettings : UPCGSettings
---@field Iterations int32
---@field Direction FVector
---@field bDirectionAppliedInRelativeSpace boolean
---@field bOutputSourcePoint boolean
---@field PointTransform FTransform
local UPCGDuplicatePointSettings = {}



---@class UPCGDynamicMeshData : UPCGSpatialData
---@field DynamicMesh UDynamicMesh
---@field Materials TArray<UMaterialInterface>
local UPCGDynamicMeshData = {}

---@param InMaterials TArray<UMaterialInterface>
function UPCGDynamicMeshData:SetMaterials(InMaterials) end
---@param InMesh UDynamicMesh
---@param InMaterials TArray<UMaterialInterface>
---@param bCanTakeOwnership boolean
function UPCGDynamicMeshData:K2_Initialize(InMesh, InMaterials, bCanTakeOwnership) end


---@class UPCGEdge : UObject
---@field InboundLabel FName
---@field InboundNode UPCGNode
---@field OutboundLabel FName
---@field OutboundNode UPCGNode
---@field InputPin UPCGPin
---@field OutputPin UPCGPin
local UPCGEdge = {}

function UPCGEdge:GetOutputPinLabel() end
function UPCGEdge:GetOutputNode() end
function UPCGEdge:GetInputPinLabel() end
function UPCGEdge:GetInputNode() end


---@class UPCGEditPointsSettings : UPCGSettings
local UPCGEditPointsSettings = {}


---@class UPCGElevationIsolinesSettings : UPCGSettings
---@field ElevationStart double
---@field ElevationEnd double
---@field ElevationIncrement double
---@field Resolution double
---@field bAddTagOnOutputForSameElevation boolean
---@field bProjectSurfaceNormal boolean
---@field bOutputAsSpline boolean
---@field bLinearSpline boolean
local UPCGElevationIsolinesSettings = {}



---@class UPCGEngineSettings : UDeveloperSettingsBackedByCVars
---@field VolumeScale FVector
---@field bGenerateOnDrop boolean
---@field bDisplayCullingStateWhenDebugging boolean
local UPCGEngineSettings = {}



---@class UPCGEngineSubsystem : UEngineSubsystem
local UPCGEngineSubsystem = {}


---@class UPCGExportSelectedAttributesSettings : UPCGSettings
---@field Format EPCGExportAttributesFormat
---@field Layout EPCGExportAttributesLayout
---@field Path FDirectoryPath
---@field Filename FString
---@field bExportAllAttributes boolean
---@field AttributeSelectors TArray<FPCGAttributePropertyInputSelector>
---@field bAddCustomDataVersion boolean
---@field CustomVersion int32
local UPCGExportSelectedAttributesSettings = {}



---@class UPCGExportToRayTracingDataInterface : UPCGRawBufferDataInterface
---@field InputPointsPinLabel FName
local UPCGExportToRayTracingDataInterface = {}



---@class UPCGExportToRayTracingDataProvider : UPCGRawBufferDataProvider
local UPCGExportToRayTracingDataProvider = {}


---@class UPCGExportableDataInterface : UPCGComputeDataInterface
---@field bRequiresExport boolean
local UPCGExportableDataInterface = {}



---@class UPCGExportableDataProvider : UPCGComputeDataProvider
local UPCGExportableDataProvider = {}


---@class UPCGExternalDataSettings : UPCGSettings
---@field AttributeMapping TMap<FString, FPCGAttributePropertyInputSelector>
local UPCGExternalDataSettings = {}



---@class UPCGExtractAttributeSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field Index int32
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bForceOutputAttributeToBeInElementsDomain boolean
local UPCGExtractAttributeSettings = {}



---@class UPCGExtractMemberFromStructSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field bExtractAll boolean
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bDeleteSourceAttribute boolean
local UPCGExtractMemberFromStructSettings = {}



---@class UPCGFilterByAttributeSettings : UPCGFilterDataBaseSettings
---@field FilterMode EPCGFilterByAttributeMode
---@field Attribute FName
---@field MetadataDomain FName
---@field Operator EPCGStringMatchingOperator
---@field bIgnoreProperties boolean
---@field FilterByValueMode EPCGFilterByAttributeValueMode
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field FilterOperator EPCGAttributeFilterOperator
---@field Threshold FPCGFilterByAttributeThresholdSettings
---@field MinThreshold FPCGFilterByAttributeThresholdSettingsRange
---@field MaxThreshold FPCGFilterByAttributeThresholdSettingsRange
local UPCGFilterByAttributeSettings = {}



---@class UPCGFilterByIndexSettings : UPCGFilterDataBaseSettings
---@field bInvertFilter boolean
---@field SelectedIndices FString
local UPCGFilterByIndexSettings = {}



---@class UPCGFilterByTagSettings : UPCGFilterDataBaseSettings
---@field Operation EPCGFilterByTagOperation
---@field Operator EPCGStringMatchingOperator
---@field SelectedTags FString
---@field bTokenizeOnWhiteSpace boolean
local UPCGFilterByTagSettings = {}



---@class UPCGFilterByTypeSettings : UPCGFilterDataBaseSettings
---@field TargetType FPCGDataTypeIdentifier
---@field bShowOutsideFilter boolean
local UPCGFilterByTypeSettings = {}



---@class UPCGFilterDataBaseSettings : UPCGSettings
local UPCGFilterDataBaseSettings = {}


---@class UPCGFilterElementsByIndexSettings : UPCGSettings
---@field bSelectIndicesByInput boolean
---@field IndexSelectionAttribute FPCGAttributePropertyInputSelector
---@field SelectedIndices FString
---@field bOutputDiscardedElements boolean
---@field bInvertFilter boolean
local UPCGFilterElementsByIndexSettings = {}



---@class UPCGFunctionPrototypes : UBlueprintFunctionLibrary
local UPCGFunctionPrototypes = {}

---@param Point FPCGPoint
---@param MetaData UPCGMetadata
function UPCGFunctionPrototypes:PrototypeWithPointAndMetadata(Point, MetaData) end
function UPCGFunctionPrototypes:PrototypeWithNoParams() end


---@class UPCGGatherSettings : UPCGSettingsWithDynamicInputs
local UPCGGatherSettings = {}


---@class UPCGGenSourceComponent : UActorComponent
local UPCGGenSourceComponent = {}


---@class UPCGGenSourceEditorCamera : UObject
local UPCGGenSourceEditorCamera = {}


---@class UPCGGenSourcePlayer : UObject
local UPCGGenSourcePlayer = {}


---@class UPCGGenSourceWPStreamingSource : UObject
local UPCGGenSourceWPStreamingSource = {}


---@class UPCGGenerateGraphAsync : UBlueprintAsyncActionBase
---@field OnCompleted FPCGGenerateGraphAsyncOnCompleted
---@field Graph UPCGGraphInterface
---@field Seed int32
local UPCGGenerateGraphAsync = {}

---@param Graph UPCGGraphInterface
---@param Seed int32
function UPCGGenerateGraphAsync:GenerateGraphAsync(Graph, Seed) end


---@class UPCGGenerateLandscapeTexturesSettings : UPCGSettings
---@field SelectedGrassTypes TArray<FName>
---@field bOverrideFromInput boolean
---@field GrassTypesAttribute FPCGAttributePropertyInputSelector
---@field bExcludeSelectedGrassTypes boolean
---@field bOutputDataForEachSelectedGrassType boolean
---@field bGenerateHeightMap boolean
---@field bOutputTextureArray boolean
---@field NumLandscapeComponentsGeneratedPerFrame int32
---@field bTagDataWithLandscapeGrassTypeAssetNames boolean
---@field bSkipReadbackToCPU boolean
local UPCGGenerateLandscapeTexturesSettings = {}



---@class UPCGGenerateSeedSettings : UPCGSettings
---@field GenerationSource EPCGGenerateSeedSource
---@field SourceString FString
---@field SeedSource FPCGAttributePropertyInputSelector
---@field bResetSeedPerInput boolean
---@field OutputTarget FPCGAttributePropertyOutputSelector
local UPCGGenerateSeedSettings = {}



---@class UPCGGenericUserParameterGetSettings : UPCGSettings
---@field PropertyPath FString
---@field bSanitizeOutputAttributeName boolean
---@field OutputAttributeName FName
---@field Source EPCGUserParameterSource
---@field bQuiet boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local UPCGGenericUserParameterGetSettings = {}



---@class UPCGGetActorDataLayersSettings : UPCGSettings
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field DataLayerReferenceAttribute FPCGAttributePropertyOutputSelector
local UPCGGetActorDataLayersSettings = {}



---@class UPCGGetActorPropertySettings : UPCGSettings
---@field ActorSelector FPCGActorSelectorSettings
---@field bSelectComponent boolean
---@field ComponentClass TSubclassOf<UActorComponent>
---@field bProcessAllComponents boolean
---@field bOutputComponentReference boolean
---@field PropertyName FName
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bSanitizeOutputAttributeName boolean
---@field bOutputActorReference boolean
---@field bAlwaysRequeryActors boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local UPCGGetActorPropertySettings = {}



---@class UPCGGetAssetListSettings : UPCGSettings
---@field AssetListSource EPCGAssetListSource
---@field Directory FDirectoryPath
---@field Collection FName
---@field bGetClassPath boolean
---@field bQuiet boolean
local UPCGGetAssetListSettings = {}



---@class UPCGGetAttributesSettings : UPCGSettings
---@field bGetType boolean
---@field bGetDefaultValue boolean
local UPCGGetAttributesSettings = {}



---@class UPCGGetBoundsSettings : UPCGSettings
local UPCGGetBoundsSettings = {}


---@class UPCGGetClassFromAttributeSettings : UPCGSettings
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field bAlsoOutputClassPath boolean
---@field ClassPathOutputTarget FPCGAttributePropertyOutputSelector
---@field bSilenceClassNotFoundWarnings boolean
local UPCGGetClassFromAttributeSettings = {}



---@class UPCGGetConsoleVariableSettings : UPCGSettings
---@field ConsoleVariableName FName
---@field OutputAttributeName FName
local UPCGGetConsoleVariableSettings = {}



---@class UPCGGetEditorCamerasSettings : UPCGSettings
local UPCGGetEditorCamerasSettings = {}


---@class UPCGGetEditorSelectionSettings : UPCGSettings
---@field bSilenceSanitizedAttributeNameWarnings boolean
local UPCGGetEditorSelectionSettings = {}



---@class UPCGGetExecutionContextSettings : UPCGSettings
---@field Mode EPCGGetExecutionContextMode
local UPCGGetExecutionContextSettings = {}



---@class UPCGGetLandscapeSettings : UPCGDataFromActorSettings
---@field SamplingProperties FPCGLandscapeDataProps
local UPCGGetLandscapeSettings = {}



---@class UPCGGetLoopIndexSettings : UPCGSettings
---@field bWarnIfCalledOutsideOfLoop boolean
local UPCGGetLoopIndexSettings = {}



---@class UPCGGetPCGComponentSettings : UPCGDataFromActorSettings
local UPCGGetPCGComponentSettings = {}


---@class UPCGGetPrimitiveSettings : UPCGDataFromActorSettings
local UPCGGetPrimitiveSettings = {}


---@class UPCGGetPropertyFromObjectPathSettings : UPCGSettings
---@field ObjectPathsToExtract TArray<FSoftObjectPath>
---@field InputSource FPCGAttributePropertyInputSelector
---@field PropertyName FName
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bSanitizeOutputAttributeName boolean
---@field bSynchronousLoad boolean
---@field bPersistAllData boolean
---@field bSilenceErrorOnEmptyObjectPath boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local UPCGGetPropertyFromObjectPathSettings = {}



---@class UPCGGetResourcePath : UPCGSettings
local UPCGGetResourcePath = {}


---@class UPCGGetSegmentSettings : UPCGSettings
---@field bUseInputSegmentData boolean
---@field bUseInputHoleData boolean
---@field bOutputSplineData boolean
---@field SegmentIndexAttribute FPCGAttributePropertyInputSelector
---@field SegmentIndex int32
---@field HoleIndexAttribute FPCGAttributePropertyInputSelector
---@field HoleIndex int32
local UPCGGetSegmentSettings = {}



---@class UPCGGetSplineControlPointsSettings : UPCGSettings
---@field ArriveTangentAttributeName FName
---@field LeaveTangentAttributeName FName
---@field InterpTypeAttributeName FName
local UPCGGetSplineControlPointsSettings = {}



---@class UPCGGetSplineSettings : UPCGDataFromActorSettings
local UPCGGetSplineSettings = {}


---@class UPCGGetStaticMeshResourceDataSettings : UPCGSettings
---@field StaticMeshes TArray<TSoftObjectPtr<UStaticMesh>>
---@field bOverrideFromInput boolean
---@field MeshAttribute FPCGAttributePropertyInputSelector
local UPCGGetStaticMeshResourceDataSettings = {}



---@class UPCGGetSubgraphDepthSettings : UPCGSettings
---@field Mode EPCGSubgraphDepthMode
---@field DistanceRelativeToUpstreamGraph int32
---@field bQuietInvalidDepthQueries boolean
local UPCGGetSubgraphDepthSettings = {}



---@class UPCGGetTagsSettings : UPCGSettings
---@field bExtractTagValues boolean
---@field bExtractFullTagStrings boolean
local UPCGGetTagsSettings = {}



---@class UPCGGetTexture2DArrayDataSettings : UPCGSettings
---@field Texture TSoftObjectPtr<UTexture>
---@field Filter EPCGTextureFilter
---@field bSynchronousLoad boolean
local UPCGGetTexture2DArrayDataSettings = {}



---@class UPCGGetTextureInfoSettings : UPCGSettings
---@field bOutputWidth boolean
---@field WidthAttributeName FName
---@field bOutputHeight boolean
---@field HeightAttributeName FName
---@field bOutputNumMips boolean
---@field NumMipsAttributeName FName
---@field bOutputArraySize boolean
---@field ArraySizeAttributeName FName
---@field bOutputFormat boolean
---@field FormatAttributeName FName
---@field bOutputFormatIndex boolean
---@field FormatIndexAttributeName FName
---@field bOutputComputeFormat boolean
---@field ComputeFormatAttributeName FName
---@field bOutputComputeFormatIndex boolean
---@field ComputeFormatIndexAttributeName FName
local UPCGGetTextureInfoSettings = {}



---@class UPCGGetVirtualTextureSettings : UPCGDataFromActorSettings
local UPCGGetVirtualTextureSettings = {}


---@class UPCGGetVolumeSettings : UPCGDataFromActorSettings
local UPCGGetVolumeSettings = {}


---@class UPCGGraph : UPCGGraphInterface
---@field bLandscapeUsesMetadata boolean
---@field Nodes TArray<UPCGNode>
---@field InputNode UPCGNode
---@field OutputNode UPCGNode
---@field UserParameters FInstancedPropertyBag
---@field EmbeddedSubgraphs TArray<UPCGGraph>
---@field bUseHierarchicalGeneration boolean
---@field HiGenGridSize EPCGHiGenGrid
---@field HiGenGridSizeMultiplier double
---@field bUse2DGrid boolean
---@field bHasDefaultConstructedInputs boolean
---@field ShouldCook FPerPlatformBool
---@field CookedCompilationData UPCGGraphCompilationData
---@field GenerationRadii FPCGRuntimeGenerationRadii
---@field bUseActorComponentlessGeneration boolean
---@field ConsoleVariablesTriggeringRefresh TArray<FString>
---@field bAutoRefreshOnRenderStateRefresh boolean
---@field bAutoRefreshOnQualitySettingsChanged boolean
---@field bIsEditorOnly boolean
---@field HiGenExponential uint32
local UPCGGraph = {}

---@param InNodes TArray<UPCGNode>
function UPCGGraph:RemoveNodes(InNodes) end
---@param InNode UPCGNode
function UPCGGraph:RemoveNode(InNode) end
---@param From UPCGNode
---@param FromLabel FName
---@param To UPCGNode
---@param ToLabel FName
function UPCGGraph:RemoveEdge(From, FromLabel, To, ToLabel) end
function UPCGGraph:IsEmbeddedSubgraph() end
function UPCGGraph:GetOutputNode() end
function UPCGGraph:GetInputNode() end
function UPCGGraph:GetAllEdges() end
---@param InSettingsClass TSubclassOf<UPCGSettings>
---@param DefaultNodeSettings UPCGSettings
function UPCGGraph:AddNodeOfType(InSettingsClass, DefaultNodeSettings) end
---@param InSettings UPCGSettings
function UPCGGraph:AddNodeInstance(InSettings) end
---@param InSettings UPCGSettings
---@param DefaultNodeSettings UPCGSettings
function UPCGGraph:AddNodeCopy(InSettings, DefaultNodeSettings) end
---@param From UPCGNode
---@param FromPinLabel FName
---@param To UPCGNode
---@param ToPinLabel FName
function UPCGGraph:AddEdge(From, FromPinLabel, To, ToPinLabel) end


---@class UPCGGraphAuthoringTestHelperSettings : UPCGSettings
local UPCGGraphAuthoringTestHelperSettings = {}


---@class UPCGGraphCompilationData : UObject
---@field Tasks TMap<uint32, FPCGGraphTasks>
---@field StackContexts TMap<uint32, FPCGStackContext>
---@field ComputeGraphs TMap<uint32, FPCGComputeGraphs>
local UPCGGraphCompilationData = {}



---@class UPCGGraphInputOutputSettings : UPCGSettings
---@field Pins TArray<FPCGPinProperties>
---@field PinLabels TSet<FName>
---@field CustomPins TArray<FPCGPinProperties>
---@field bHasAddedDefaultPin boolean
local UPCGGraphInputOutputSettings = {}



---@class UPCGGraphInstance : UPCGGraphInterface
---@field Graph UPCGGraphInterface
---@field ParametersOverrides FPCGOverrideInstancedPropertyBag
local UPCGGraphInstance = {}

---@param AssetData FAssetData
function UPCGGraphInstance:GraphAssetFilter(AssetData) end


---@class UPCGGraphInterface : UObject
local UPCGGraphInterface = {}

function UPCGGraphInterface:GetMutablePCGGraph() end
function UPCGGraphInterface:GetConstPCGGraph() end


---@class UPCGGraphParametersHelpers : UBlueprintFunctionLibrary
local UPCGGraphParametersHelpers = {}

---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FVector
function UPCGGraphParametersHelpers:SetVectorParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FVector4
function UPCGGraphParametersHelpers:SetVector4Parameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FVector2D
function UPCGGraphParametersHelpers:SetVector2DParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FTransform
function UPCGGraphParametersHelpers:SetTransformParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FString
function UPCGGraphParametersHelpers:SetStringParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FSoftObjectPath
function UPCGGraphParametersHelpers:SetSoftObjectPathParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value TSoftObjectPtr<UObject>
function UPCGGraphParametersHelpers:SetSoftObjectParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value TSoftClassPtr<UObject>
function UPCGGraphParametersHelpers:SetSoftClassParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FRotator
function UPCGGraphParametersHelpers:SetRotatorParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FQuat
function UPCGGraphParametersHelpers:SetQuaternionParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value UObject
function UPCGGraphParametersHelpers:SetObjectParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value FName
function UPCGGraphParametersHelpers:SetNameParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value int64
function UPCGGraphParametersHelpers:SetInt64Parameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value int32
function UPCGGraphParametersHelpers:SetInt32Parameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value float
function UPCGGraphParametersHelpers:SetFloatParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value uint8
---@param Enum UEnum
function UPCGGraphParametersHelpers:SetEnumParameter(GraphInterface, Name, Value, Enum) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value double
function UPCGGraphParametersHelpers:SetDoubleParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value UClass
function UPCGGraphParametersHelpers:SetClassParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param Value uint8
function UPCGGraphParametersHelpers:SetByteParameter(GraphInterface, Name, Value) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
---@param bValue boolean
function UPCGGraphParametersHelpers:SetBoolParameter(GraphInterface, Name, bValue) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:IsOverridden(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetVectorParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetVector4Parameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetVector2DParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetTransformParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetStringParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetSoftObjectPathParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetSoftObjectParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetSoftClassParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetRotatorParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetQuaternionParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetObjectParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetNameParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetInt64Parameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetInt32Parameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetFloatParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetEnumParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetDoubleParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetClassParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetByteParameter(GraphInterface, Name) end
---@param GraphInterface UPCGGraphInterface
---@param Name FName
function UPCGGraphParametersHelpers:GetBoolParameter(GraphInterface, Name) end


---@class UPCGGridLinkageSettings : UPCGSettings
---@field FromGrid uint32
---@field ToGrid uint32
---@field GenerationGrid uint32
---@field ResourceKey FString
---@field UpstreamPin TSoftObjectPtr<UPCGPin>
local UPCGGridLinkageSettings = {}



---@class UPCGHashAttributeSettings : UPCGMetadataSettingsBase
---@field InputSource1 FPCGAttributePropertyInputSelector
local UPCGHashAttributeSettings = {}



---@class UPCGHiGenGridSizeSettings : UPCGSettings
---@field HiGenGridSize EPCGHiGenGrid
---@field bShowInputPin boolean
local UPCGHiGenGridSizeSettings = {}



---@class UPCGIndirectionSettings : UPCGSettings
---@field ProxyInterfaceMode EPCGProxyInterfaceMode
---@field SettingsClass TSubclassOf<UPCGSettings>
---@field BlueprintElementClass TSubclassOf<UPCGBlueprintBaseElement>
---@field Settings UPCGSettings
---@field bTagOutputsBasedOnOutputPins boolean
local UPCGIndirectionSettings = {}



---@class UPCGInnerIntersectionSettings : UPCGSettings
---@field DensityFunction EPCGIntersectionDensityFunction
---@field bKeepZeroDensityPoints boolean
local UPCGInnerIntersectionSettings = {}



---@class UPCGInstanceDataInterface : UPCGComputeDataInterface
---@field InputPinProvidingData FName
---@field CullingCellExtent int32
local UPCGInstanceDataInterface = {}



---@class UPCGInstanceDataPackerBase : UObject
local UPCGInstanceDataPackerBase = {}

---@param Context FPCGContext
---@param InSpatialData UPCGSpatialData
---@param InstanceList FPCGMeshInstanceList
---@param OutPackedCustomData FPCGPackedCustomData
function UPCGInstanceDataPackerBase:PackInstances(Context, InSpatialData, InstanceList, OutPackedCustomData) end
---@param InstanceList FPCGMeshInstanceList
---@param MetaData UPCGMetadata
---@param AttributeNames TArray<FName>
---@param OutPackedCustomData FPCGPackedCustomData
function UPCGInstanceDataPackerBase:PackCustomDataFromAttributes(InstanceList, MetaData, AttributeNames, OutPackedCustomData) end
---@param TypeID int32
---@param OutPackedCustomData FPCGPackedCustomData
function UPCGInstanceDataPackerBase:AddTypeToPacking(TypeID, OutPackedCustomData) end


---@class UPCGInstanceDataPackerByAttribute : UPCGInstanceDataPackerBase
---@field AttributeSelectors TArray<FPCGAttributePropertyInputSelector>
local UPCGInstanceDataPackerByAttribute = {}



---@class UPCGInstanceDataPackerByRegex : UPCGInstanceDataPackerBase
---@field RegexPatterns TArray<FString>
local UPCGInstanceDataPackerByRegex = {}



---@class UPCGInstanceDataProvider : UPCGComputeDataProvider
local UPCGInstanceDataProvider = {}


---@class UPCGIntersectionData : UPCGSpatialDataWithPointCache
---@field DensityFunction EPCGIntersectionDensityFunction
---@field A UPCGSpatialData
---@field B UPCGSpatialData
---@field CachedBounds FBox
---@field CachedStrictBounds FBox
local UPCGIntersectionData = {}

---@param InA UPCGSpatialData
---@param InB UPCGSpatialData
function UPCGIntersectionData:Initialize(InA, InB) end


---@class UPCGKernelParamsDataInterface : UPCGComputeDataInterface
local UPCGKernelParamsDataInterface = {}


---@class UPCGKernelParamsDataProvider : UPCGComputeDataProvider
local UPCGKernelParamsDataProvider = {}


---@class UPCGLandscapeCache : UObject
---@field SerializationMode EPCGLandscapeCacheSerializationMode
---@field CookedSerializedContents EPCGLandscapeCacheSerializationContents
---@field CachedLayerNames TSet<FName>
local UPCGLandscapeCache = {}

function UPCGLandscapeCache:PrimeCache() end
function UPCGLandscapeCache:ClearCache() end


---@class UPCGLandscapeData : UPCGSurfaceData
---@field Landscapes TArray<TSoftObjectPtr<ALandscapeProxy>>
---@field Bounds FBox
---@field DataProps FPCGLandscapeDataProps
local UPCGLandscapeData = {}



---@class UPCGLandscapeDataInterface : UPCGComputeDataInterface
local UPCGLandscapeDataInterface = {}


---@class UPCGLandscapeDataProvider : UPCGComputeDataProvider
---@field BaseColorVirtualTexture URuntimeVirtualTexture
---@field HeightVirtualTexture URuntimeVirtualTexture
---@field NormalVirtualTexture URuntimeVirtualTexture
local UPCGLandscapeDataProvider = {}



---@class UPCGLandscapeSplineData : UPCGPolyLineData
---@field Spline TWeakObjectPtr<ULandscapeSplinesComponent>
local UPCGLandscapeSplineData = {}



---@class UPCGLoadDataAssetSettings : UPCGSettings
---@field Asset TSoftObjectPtr<UPCGDataAsset>
---@field Pins TArray<FPCGPinProperties>
---@field AssetName FString
---@field bLoadFromInput boolean
---@field AssetReferenceSelector FPCGAttributePropertyInputSelector
---@field InputIndexTag FName
---@field DataIndexTag FName
---@field bSetDefaultAttributeOverridesFromInput boolean
---@field DefaultAttributeOverrides TArray<FString>
---@field CommaSeparatedDefaultAttributeOverrides FString
---@field bWarnIfNoAsset boolean
---@field bTagOutputsBasedOnOutputPins boolean
---@field bSynchronousLoad boolean
local UPCGLoadDataAssetSettings = {}



---@class UPCGLoadDataTableSettings : UPCGExternalDataSettings
---@field DataTable TSoftObjectPtr<UDataTable>
---@field OutputType EPCGExclusiveDataType
---@field bSynchronousLoad boolean
local UPCGLoadDataTableSettings = {}



---@class UPCGLoopSettings : UPCGSubgraphSettings
---@field bUseGraphDefaultPinUsage boolean
---@field LoopPins FString
---@field FeedbackPins FString
---@field bTokenizeOnWhiteSpace boolean
local UPCGLoopSettings = {}



---@class UPCGMakeConcreteSettings : UPCGSettings
local UPCGMakeConcreteSettings = {}


---@class UPCGManagedActors : UPCGManagedResource
---@field bSupportsReset boolean
---@field GeneratedActors TSet<TSoftObjectPtr<AActor>>
---@field GeneratedActorsArray TArray<TSoftObjectPtr<AActor>>
local UPCGManagedActors = {}



---@class UPCGManagedComponent : UPCGManagedComponentBase
---@field GeneratedComponent TSoftObjectPtr<UActorComponent>
local UPCGManagedComponent = {}

---@param InGeneratedComponent TSoftObjectPtr<UActorComponent>
function UPCGManagedComponent:SetGeneratedComponentFromBP(InGeneratedComponent) end


---@class UPCGManagedComponentBase : UPCGManagedResource
local UPCGManagedComponentBase = {}


---@class UPCGManagedComponentDefaultList : UPCGManagedComponentList
local UPCGManagedComponentDefaultList = {}


---@class UPCGManagedComponentList : UPCGManagedComponentBase
---@field GeneratedComponents TArray<TSoftObjectPtr<UActorComponent>>
local UPCGManagedComponentList = {}

---@param InGeneratedComponent TArray<TSoftObjectPtr<UActorComponent>>
function UPCGManagedComponentList:SetGeneratedComponentsFromBP(InGeneratedComponent) end


---@class UPCGManagedDebugDrawComponent : UPCGManagedComponent
local UPCGManagedDebugDrawComponent = {}


---@class UPCGManagedDebugStringMessageKey : UPCGManagedResource
---@field HashKey uint64
local UPCGManagedDebugStringMessageKey = {}



---@class UPCGManagedISKMComponent : UPCGManagedComponent
---@field bHasDescriptor boolean
---@field Descriptor FSkinnedMeshComponentDescriptor
---@field bHasRootLocation boolean
---@field RootLocation FVector
---@field SettingsCrc FPCGCrc
local UPCGManagedISKMComponent = {}



---@class UPCGManagedISMComponent : UPCGManagedComponent
---@field bHasDescriptor boolean
---@field Descriptor FISMComponentDescriptor
---@field bHasRootLocation boolean
---@field RootLocation FVector
---@field SettingsCrc FPCGCrc
---@field DataCrc FPCGCrc
---@field CrcReuseCount int32
---@field DataCrcReuseCount int32
local UPCGManagedISMComponent = {}



---@class UPCGManagedProceduralISMComponent : UPCGManagedComponent
---@field Descriptor FPCGProceduralISMComponentDescriptor
---@field bHasRootLocation boolean
---@field RootLocation FVector
---@field SettingsUID uint64
local UPCGManagedProceduralISMComponent = {}



---@class UPCGManagedResource : UObject
---@field Crc FPCGCrc
---@field bIsMarkedUnused boolean
local UPCGManagedResource = {}



---@class UPCGManagedSplineMeshComponent : UPCGManagedComponent
---@field Descriptor FSplineMeshComponentDescriptor
---@field SplineMeshParams FPCGSplineMeshParams
---@field SettingsCrc FPCGCrc
---@field CachedGeneratedComponent TWeakObjectPtr<USplineMeshComponent>
local UPCGManagedSplineMeshComponent = {}



---@class UPCGMatchAndSetAttributesSettings : UPCGSettings
---@field bMatchAttributes boolean
---@field InputAttribute FPCGAttributePropertyInputSelector
---@field MatchAttribute FPCGAttributePropertyInputSelector
---@field bKeepUnmatched boolean
---@field bFindNearest boolean
---@field MaxDistanceMode EPCGMatchMaxDistanceMode
---@field MaxDistanceForNearestMatch FPCGMetadataTypesConstantStruct
---@field MaxDistanceInputAttribute FPCGAttributePropertyInputSelector
---@field bUseInputWeightAttribute boolean
---@field InputWeightAttribute FPCGAttributePropertyInputSelector
---@field bUseWeightAttribute boolean
---@field WeightAttribute FPCGAttributePropertyInputSelector
---@field bWarnIfNoMatchData boolean
---@field bWarnOnAttributeCast boolean
local UPCGMatchAndSetAttributesSettings = {}



---@class UPCGMatchAndSetBase : UObject
---@field Type EPCGMetadataTypes
---@field StringMode EPCGMetadataTypesConstantStructStringMode
local UPCGMatchAndSetBase = {}

---@param InPointData UPCGPointData
function UPCGMatchAndSetBase:ValidatePreconditions(InPointData) end
---@param Context FPCGContext
---@param InSettings UPCGPointMatchAndSetSettings
---@param InPointData UPCGPointData
---@param OutPointData UPCGPointData
function UPCGMatchAndSetBase:MatchAndSet(Context, InSettings, InPointData, OutPointData) end


---@class UPCGMatchAndSetByAttribute : UPCGMatchAndSetBase
---@field MatchSourceAttribute FName
---@field MatchSourceType EPCGMetadataTypes
---@field MatchSourceStringMode EPCGMetadataTypesConstantStructStringMode
---@field Entries TArray<FPCGMatchAndSetByAttributeEntry>
local UPCGMatchAndSetByAttribute = {}



---@class UPCGMatchAndSetWeighted : UPCGMatchAndSetBase
---@field Entries TArray<FPCGMatchAndSetWeightedEntry>
---@field bShouldMutateSeed boolean
local UPCGMatchAndSetWeighted = {}



---@class UPCGMatchAndSetWeightedByCategory : UPCGMatchAndSetBase
---@field CategoryAttribute FName
---@field CategoryType EPCGMetadataTypes
---@field CategoryStringMode EPCGMetadataTypesConstantStructStringMode
---@field Categories TArray<FPCGMatchAndSetWeightedByCategoryEntryList>
---@field bShouldMutateSeed boolean
local UPCGMatchAndSetWeightedByCategory = {}



---@class UPCGMergeAttributesSettings : UPCGSettingsWithDynamicInputs
---@field MergeTagsMode EPCGMergeTagsMode
local UPCGMergeAttributesSettings = {}



---@class UPCGMergeSettings : UPCGSettingsWithDynamicInputs
---@field bMergeMetadata boolean
---@field MergeTagsMode EPCGMergeTagsMode
local UPCGMergeSettings = {}



---@class UPCGMeshSelectorBase : UObject
local UPCGMeshSelectorBase = {}


---@class UPCGMeshSelectorByAttribute : UPCGMeshSelectorBase
---@field AttributeName FName
---@field TemplateDescriptor FPCGSoftISMComponentDescriptor
---@field bUseAttributeMaterialOverrides boolean
---@field MaterialOverrideAttributes TArray<FName>
local UPCGMeshSelectorByAttribute = {}



---@class UPCGMeshSelectorPrimitiveData : UPCGMeshSelectorBase
---@field TemplateDescriptor FPCGSoftISMComponentDescriptor
---@field PrimitiveIndexAttribute FName
---@field MeshAttribute FName
---@field MaterialOverrideAttributes TArray<FName>
---@field PrimitiveOverrideAttributes TArray<FPCGObjectPropertyOverrideDescription>
---@field CustomPrimitiveDataAttributes TArray<FPCGAttributePropertyInputSelector>
local UPCGMeshSelectorPrimitiveData = {}



---@class UPCGMeshSelectorWeighted : UPCGMeshSelectorBase
---@field MeshEntries TArray<FPCGMeshSelectorWeightedEntry>
---@field bUseAttributeMaterialOverrides boolean
---@field MaterialOverrideAttributes TArray<FName>
local UPCGMeshSelectorWeighted = {}



---@class UPCGMeshSelectorWeightedByCategory : UPCGMeshSelectorBase
---@field CategoryAttribute FName
---@field Entries TArray<FPCGWeightedByCategoryEntryList>
---@field bUseAttributeMaterialOverrides boolean
---@field MaterialOverrideAttributes TArray<FName>
local UPCGMeshSelectorWeightedByCategory = {}



---@class UPCGMetaDataPartitionDataProvider : UPCGComputeDataProvider
local UPCGMetaDataPartitionDataProvider = {}


---@class UPCGMetadata : UObject
---@field Parent UPCGMetadata
local UPCGMetadata = {}

---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param OutPoint FPCGPoint
function UPCGMetadata:SetPointAttributes(Point, MetaData, OutPoint) end
---@param Key int64
---@param InMetaData UPCGMetadata
---@param TargetKey int64
---@param OutKey int64
function UPCGMetadata:SetAttributesByKey(Key, InMetaData, TargetKey, OutKey) end
---@param TargetKey int64
---@param OutKey int64
function UPCGMetadata:ResetWeightedAttributesByKey(TargetKey, OutKey) end
---@param OutPoint FPCGPoint
function UPCGMetadata:ResetPointWeightedAttributes(OutPoint) end
---@param PointA FPCGPoint
---@param MetadataA UPCGMetadata
---@param PointB FPCGPoint
---@param MetadataB UPCGMetadata
---@param TargetPoint FPCGPoint
---@param Op EPCGMetadataOp
function UPCGMetadata:MergePointAttributes(PointA, MetadataA, PointB, MetadataB, TargetPoint, Op) end
---@param KeyA int64
---@param MetadataA UPCGMetadata
---@param KeyB int64
---@param MetadataB UPCGMetadata
---@param TargetKey int64
---@param Op EPCGMetadataOp
---@param OutKey int64
function UPCGMetadata:MergeAttributesByKey(KeyA, MetadataA, KeyB, MetadataB, TargetKey, Op, OutKey) end
---@param InMetadataToCopy UPCGMetadata
---@param InFilteredAttributes TSet<FName>
---@param InOptionalEntriesToCopy TArray<int64>
---@param InFilterMode EPCGMetadataFilterMode
---@param InMatchOperator EPCGStringMatchingOperator
function UPCGMetadata:K2_InitializeAsCopyWithAttributeFilter(InMetadataToCopy, InFilteredAttributes, InOptionalEntriesToCopy, InFilterMode, InMatchOperator) end
---@param InMetadataToCopy UPCGMetadata
---@param InOptionalEntriesToCopy TArray<int64>
function UPCGMetadata:K2_InitializeAsCopy(InMetadataToCopy, InOptionalEntriesToCopy) end
---@param InParent UPCGMetadata
---@param InFilteredAttributes TSet<FName>
---@param InFilterMode EPCGMetadataFilterMode
---@param InMatchOperator EPCGStringMatchingOperator
function UPCGMetadata:InitializeWithAttributeFilter(InParent, InFilteredAttributes, InFilterMode, InMatchOperator) end
---@param InParent UPCGMetadata
function UPCGMetadata:Initialize(InParent) end
---@param InMetaData UPCGMetadata
function UPCGMetadata:HasCommonAttributes(InMetaData) end
function UPCGMetadata:GetItemCountForChild() end
---@param AttributeNames TArray<FName>
---@param AttributeTypes TArray<EPCGMetadataTypes>
function UPCGMetadata:GetAttributes(AttributeNames, AttributeTypes) end
function UPCGMetadata:GetAttributeCount() end
function UPCGMetadata:Flatten() end
---@param AttributeName FName
---@param DefaultValue FVector
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateVectorAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FVector4
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateVector4Attribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FVector2D
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateVector2Attribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FTransform
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateTransformAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FString
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateStringAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FSoftObjectPath
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateSoftObjectPathAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FSoftClassPath
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateSoftClassPathAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FRotator
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateRotatorAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FQuat
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateQuatAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue FName
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateNameAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue int64
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateInteger64Attribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue int32
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateInteger32Attribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue float
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateFloatAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue double
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateDoubleAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param AttributeName FName
---@param DefaultValue boolean
---@param bAllowsInterpolation boolean
---@param bOverrideParent boolean
function UPCGMetadata:CreateBoolAttribute(AttributeName, DefaultValue, bAllowsInterpolation, bOverrideParent) end
---@param InOther UPCGMetadata
function UPCGMetadata:CopyAttributes(InOther) end
---@param AttributeToRename FName
---@param NewAttributeName FName
function UPCGMetadata:BP_RenameAttribute(AttributeToRename, NewAttributeName) end
---@param AttributeName FName
function UPCGMetadata:BP_HasAttribute(AttributeName) end
---@param InMetadataDomainID FPCGMetadataDomainID
function UPCGMetadata:BP_GetMetadataDomain(InMetadataDomainID) end
---@param InMetadataDomainID FPCGMetadataDomainID
function UPCGMetadata:BP_GetConstMetadataDomain(InMetadataDomainID) end
---@param AttributeName FName
function UPCGMetadata:BP_DeleteAttribute(AttributeName) end
---@param AttributeToCopy FName
---@param NewAttributeName FName
---@param bKeepParent boolean
function UPCGMetadata:BP_CopyExistingAttribute(AttributeToCopy, NewAttributeName, bKeepParent) end
---@param InOther UPCGMetadata
---@param AttributeToCopy FName
---@param NewAttributeName FName
function UPCGMetadata:BP_CopyAttribute(InOther, AttributeToCopy, NewAttributeName) end
---@param AttributeToClear FName
function UPCGMetadata:BP_ClearAttribute(AttributeToClear) end
---@param InOther UPCGMetadata
---@param AttributeName FName
function UPCGMetadata:BP_AddAttribute(InOther, AttributeName) end
---@param ParentEntryKey int64
function UPCGMetadata:AddEntry(ParentEntryKey) end
---@param InOther UPCGMetadata
---@param InFilteredAttributes TSet<FName>
---@param InFilterMode EPCGMetadataFilterMode
---@param InMatchOperator EPCGStringMatchingOperator
function UPCGMetadata:AddAttributesFiltered(InOther, InFilteredAttributes, InFilterMode, InMatchOperator) end
---@param InOther UPCGMetadata
function UPCGMetadata:AddAttributes(InOther) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param Weight float
---@param bSetNonInterpolableAttributes boolean
---@param TargetKey int64
---@param OutKey int64
function UPCGMetadata:AccumulateWeightedAttributesByKey(Key, MetaData, Weight, bSetNonInterpolableAttributes, TargetKey, OutKey) end
---@param InPoint FPCGPoint
---@param InMetaData UPCGMetadata
---@param Weight float
---@param bSetNonInterpolableAttributes boolean
---@param OutPoint FPCGPoint
function UPCGMetadata:AccumulatePointWeightedAttributes(InPoint, InMetaData, Weight, bSetNonInterpolableAttributes, OutPoint) end


---@class UPCGMetadataAccessorHelpers : UBlueprintFunctionLibrary
local UPCGMetadataAccessorHelpers = {}

---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FVector
function UPCGMetadataAccessorHelpers:SetVectorAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FVector
function UPCGMetadataAccessorHelpers:SetVectorAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FVector4
function UPCGMetadataAccessorHelpers:SetVector4AttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FVector4
function UPCGMetadataAccessorHelpers:SetVector4Attribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FVector2D
function UPCGMetadataAccessorHelpers:SetVector2AttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FVector2D
function UPCGMetadataAccessorHelpers:SetVector2Attribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FTransform
function UPCGMetadataAccessorHelpers:SetTransformAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FTransform
function UPCGMetadataAccessorHelpers:SetTransformAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FString
function UPCGMetadataAccessorHelpers:SetStringAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FString
function UPCGMetadataAccessorHelpers:SetStringAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FSoftObjectPath
function UPCGMetadataAccessorHelpers:SetSoftObjectPathAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FSoftObjectPath
function UPCGMetadataAccessorHelpers:SetSoftObjectPathAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FSoftClassPath
function UPCGMetadataAccessorHelpers:SetSoftClassPathAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FSoftClassPath
function UPCGMetadataAccessorHelpers:SetSoftClassPathAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FRotator
function UPCGMetadataAccessorHelpers:SetRotatorAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FRotator
function UPCGMetadataAccessorHelpers:SetRotatorAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FQuat
function UPCGMetadataAccessorHelpers:SetQuatAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FQuat
function UPCGMetadataAccessorHelpers:SetQuatAttribute(Point, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value FName
function UPCGMetadataAccessorHelpers:SetNameAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value int64
function UPCGMetadataAccessorHelpers:SetInteger64AttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value int64
function UPCGMetadataAccessorHelpers:SetInteger64Attribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:SetInteger32AttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:SetInteger32Attribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value float
function UPCGMetadataAccessorHelpers:SetFloatAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value float
function UPCGMetadataAccessorHelpers:SetFloatAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value double
function UPCGMetadataAccessorHelpers:SetDoubleAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value double
function UPCGMetadataAccessorHelpers:SetDoubleAttribute(Point, MetaData, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value boolean
function UPCGMetadataAccessorHelpers:SetBoolAttributeByMetadataKey(Key, MetaData, AttributeName, Value) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Value boolean
function UPCGMetadataAccessorHelpers:SetBoolAttribute(Point, MetaData, AttributeName, Value) end
---@param MetadataDomain FPCGMetadataDomainHandle
---@param Key int64
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:SetAttributeValueByMetadataKeyOnDomain(MetadataDomain, Key, AttributeName, Value) end
---@param MetaData UPCGMetadata
---@param Key int64
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:SetAttributeValueByMetadataKey(MetaData, Key, AttributeName, Value) end
---@param MetaData UPCGMetadata
---@param Point FPCGPoint
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:SetAttributeValue(MetaData, Point, AttributeName, Value) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
---@param Object UObject
---@param PropertyName FName
function UPCGMetadataAccessorHelpers:SetAttributeFromPropertyByMetadataKey(Key, MetaData, AttributeName, Object, PropertyName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param ParentPoint FPCGPoint
---@param ParentMetadata UPCGMetadata
function UPCGMetadataAccessorHelpers:InitializeMetadata(Point, MetaData, ParentPoint, ParentMetadata) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:HasAttributeSetByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:HasAttributeSet(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetVectorAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetVectorAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetVector4AttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetVector4Attribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetVector2AttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetVector2Attribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetTransformAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetTransformAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetStringAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetStringAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetSoftObjectPathAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetSoftObjectPathAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetSoftClassPathAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetSoftClassPathAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetRotatorAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetRotatorAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetQuatAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetQuatAttribute(Point, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetNameAttribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetInteger64AttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetInteger64Attribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetInteger32AttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetInteger32Attribute(Point, MetaData, AttributeName) end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetFloatAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetFloatAttribute(Point, MetaData, AttributeName) end
function UPCGMetadataAccessorHelpers:GetElementsDomainID() end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetDoubleAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetDoubleAttribute(Point, MetaData, AttributeName) end
function UPCGMetadataAccessorHelpers:GetDefaultDomainID() end
function UPCGMetadataAccessorHelpers:GetDataDomainID() end
---@param Key int64
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetBoolAttributeByMetadataKey(Key, MetaData, AttributeName) end
---@param Point FPCGPoint
---@param MetaData UPCGMetadata
---@param AttributeName FName
function UPCGMetadataAccessorHelpers:GetBoolAttribute(Point, MetaData, AttributeName) end
---@param MetadataDomain FPCGMetadataDomainHandle
---@param Key int64
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:GetAttributeValueByMetadataKeyOnDomain(MetadataDomain, Key, AttributeName, Value) end
---@param MetaData UPCGMetadata
---@param Key int64
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:GetAttributeValueByMetadataKey(MetaData, Key, AttributeName, Value) end
---@param MetaData UPCGMetadata
---@param Point FPCGPoint
---@param AttributeName FName
---@param Value int32
function UPCGMetadataAccessorHelpers:GetAttributeValue(MetaData, Point, AttributeName, Value) end
---@param InPoint FPCGPoint
---@param OutPoint FPCGPoint
---@param bCopyMetadata boolean
---@param InMetaData UPCGMetadata
---@param OutMetadata UPCGMetadata
function UPCGMetadataAccessorHelpers:CopyPoint(InPoint, OutPoint, bCopyMetadata, InMetaData, OutMetadata) end


---@class UPCGMetadataArrayOperationSettings : UPCGSettings
---@field Operation EPCGMetadataArrayOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field DefaultValues FPCGDefaultValueContainer
local UPCGMetadataArrayOperationSettings = {}

function UPCGMetadataArrayOperationSettings:GetNumOperands() end


---@class UPCGMetadataBitwiseSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataBitwiseOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
local UPCGMetadataBitwiseSettings = {}



---@class UPCGMetadataBooleanSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataBooleanOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
local UPCGMetadataBooleanSettings = {}



---@class UPCGMetadataBreakTransformSettings : UPCGMetadataSettingsBase
---@field InputSource FPCGAttributePropertyInputSelector
local UPCGMetadataBreakTransformSettings = {}



---@class UPCGMetadataBreakVectorSettings : UPCGMetadataSettingsBase
---@field InputSource FPCGAttributePropertyInputSelector
local UPCGMetadataBreakVectorSettings = {}



---@class UPCGMetadataCompareSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataCompareOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field Tolerance double
local UPCGMetadataCompareSettings = {}



---@class UPCGMetadataDomainLibrary : UBlueprintFunctionLibrary
local UPCGMetadataDomainLibrary = {}

---@param Domain FPCGMetadataDomainHandle
---@param AttributeName FName
---@param DefaultValue int32
---@param bAllowsInterpolation boolean
function UPCGMetadataDomainLibrary:CreateAttributeFromValue(Domain, AttributeName, DefaultValue, bAllowsInterpolation) end


---@class UPCGMetadataMakeRotatorSettings : UPCGMetadataSettingsBase
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field Operation EPCGMetadataMakeRotatorOp
local UPCGMetadataMakeRotatorSettings = {}



---@class UPCGMetadataMakeTransformSettings : UPCGMetadataSettingsBase
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
local UPCGMetadataMakeTransformSettings = {}



---@class UPCGMetadataMakeVectorSettings : UPCGMetadataSettingsBase
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field InputSource4 FPCGAttributePropertyInputSelector
---@field OutputType EPCGMetadataTypes
---@field MakeVector3Op EPCGMetadataMakeVector3
---@field MakeVector4Op EPCGMetadataMakeVector4
local UPCGMetadataMakeVectorSettings = {}



---@class UPCGMetadataMathsSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataMathsOperation
---@field bForceRoundingOpToInt boolean
---@field bForceOpToDouble boolean
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
local UPCGMetadataMathsSettings = {}



---@class UPCGMetadataOperationSettings : UPCGCopyAttributesSettings
local UPCGMetadataOperationSettings = {}


---@class UPCGMetadataPartitionDataInterface : UPCGComputeDataInterface
local UPCGMetadataPartitionDataInterface = {}


---@class UPCGMetadataPartitionKernel : UPCGComputeKernel
local UPCGMetadataPartitionKernel = {}


---@class UPCGMetadataPartitionSettings : UPCGSettings
---@field PartitionAttributeSelectors TArray<FPCGAttributePropertyInputSelector>
---@field PartitionAttributeNames FString
---@field bTokenizeOnWhiteSpace boolean
---@field bAssignIndexPartition boolean
---@field bDoNotPartition boolean
---@field PartitionIndexAttributeName FName
local UPCGMetadataPartitionSettings = {}



---@class UPCGMetadataRenameSettings : UPCGSettings
---@field AttributeToRename FPCGAttributePropertyInputSelector
---@field NewAttributeName FName
local UPCGMetadataRenameSettings = {}



---@class UPCGMetadataRotatorSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataRotatorOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
local UPCGMetadataRotatorSettings = {}



---@class UPCGMetadataSettingsBase : UPCGSettings
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local UPCGMetadataSettingsBase = {}

function UPCGMetadataSettingsBase:GetOutputDataFromPinOptions() end


---@class UPCGMetadataStringOpSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataStringOperation
---@field SearchCase ESearchCase::Type
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTypeAsString boolean
local UPCGMetadataStringOpSettings = {}

function UPCGMetadataStringOpSettings:OutputsBool() end
function UPCGMetadataStringOpSettings:HasTwoOperands() end
function UPCGMetadataStringOpSettings:HasThreeOperands() end


---@class UPCGMetadataTransformSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataTransformOperation
---@field TransformLerpMode EPCGTransformLerpMode
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
local UPCGMetadataTransformSettings = {}



---@class UPCGMetadataTrigSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataTrigOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
local UPCGMetadataTrigSettings = {}



---@class UPCGMetadataVectorSettings : UPCGMetadataSettingsBase
---@field Operation EPCGMetadataVectorOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
local UPCGMetadataVectorSettings = {}



---@class UPCGMultiSelectSettings : UPCGControlFlowSettings
---@field SelectionMode EPCGControlFlowSelectionMode
---@field IntegerSelection int32
---@field IntOptions TArray<int32>
---@field StringSelection FString
---@field StringOptions TArray<FString>
---@field EnumSelection FEnumSelector
---@field EnumValueToPinLabelMapping TMap<int64, FName>
---@field CachedPinLabels TArray<FName>
local UPCGMultiSelectSettings = {}



---@class UPCGMutateSeedSettings : UPCGSettings
local UPCGMutateSeedSettings = {}


---@class UPCGNamedRerouteBaseSettings : UPCGRerouteSettings
local UPCGNamedRerouteBaseSettings = {}


---@class UPCGNamedRerouteDeclarationSettings : UPCGNamedRerouteBaseSettings
local UPCGNamedRerouteDeclarationSettings = {}


---@class UPCGNamedRerouteUsageSettings : UPCGNamedRerouteBaseSettings
---@field Declaration UPCGNamedRerouteDeclarationSettings
local UPCGNamedRerouteUsageSettings = {}



---@class UPCGNode : UObject
---@field NodeTitle FName
---@field SettingsInterface UPCGSettingsInterface
---@field OutboundNodes TArray<UPCGNode>
---@field InboundEdges TArray<UPCGEdge>
---@field OutboundEdges TArray<UPCGEdge>
---@field InputPins TArray<UPCGPin>
---@field OutputPins TArray<UPCGPin>
local UPCGNode = {}

---@param FromPinLable FName
---@param To UPCGNode
---@param ToPinLabel FName
function UPCGNode:RemoveEdgeTo(FromPinLable, To, ToPinLabel) end
function UPCGNode:GetSettings() end
function UPCGNode:GetGraph() end
---@param FromPinLabel FName
---@param To UPCGNode
---@param ToPinLabel FName
function UPCGNode:AddEdgeTo(FromPinLabel, To, ToPinLabel) end


---@class UPCGNormalToDensityDataInterface : UPCGComputeDataInterface
local UPCGNormalToDensityDataInterface = {}


---@class UPCGNormalToDensityKernel : UPCGComputeKernel
local UPCGNormalToDensityKernel = {}


---@class UPCGNormalToDensityProvider : UPCGComputeDataProvider
local UPCGNormalToDensityProvider = {}


---@class UPCGNormalToDensitySettings : UPCGSettings
---@field Normal FVector
---@field Offset double
---@field Strength double
---@field DensityMode PCGNormalToDensityMode
local UPCGNormalToDensitySettings = {}



---@class UPCGNumberOfElementsSettings : UPCGSettings
---@field OutputAttributeName FName
local UPCGNumberOfElementsSettings = {}



---@class UPCGOctreeQueries : UBlueprintFunctionLibrary
local UPCGOctreeQueries = {}

---@param InPointData UPCGPointData
---@param InCenter FVector
---@param InRadius double
function UPCGOctreeQueries:GetPointsInsideSphere(InPointData, InCenter, InRadius) end
---@param InPointData UPCGPointData
---@param InBounds FBox
function UPCGOctreeQueries:GetPointsInsideBounds(InPointData, InBounds) end
---@param InPointData UPCGPointData
---@param InPointIndex int32
---@param bOutFound boolean
---@param OutPoint FPCGPoint
---@param InSearchDistance double
function UPCGOctreeQueries:GetFarthestPointFromOtherPoint(InPointData, InPointIndex, bOutFound, OutPoint, InSearchDistance) end
---@param InPointData UPCGPointData
---@param InCenter FVector
---@param bOutFound boolean
---@param OutPoint FPCGPoint
---@param InSearchDistance double
function UPCGOctreeQueries:GetFarthestPoint(InPointData, InCenter, bOutFound, OutPoint, InSearchDistance) end
---@param InPointData UPCGPointData
---@param InPointIndex int32
---@param bOutFound boolean
---@param OutPoint FPCGPoint
---@param InSearchDistance double
function UPCGOctreeQueries:GetClosestPointFromOtherPoint(InPointData, InPointIndex, bOutFound, OutPoint, InSearchDistance) end
---@param InPointData UPCGPointData
---@param InCenter FVector
---@param bInDiscardCenter boolean
---@param bOutFound boolean
---@param OutPoint FPCGPoint
---@param InSearchDistance double
function UPCGOctreeQueries:GetClosestPoint(InPointData, InCenter, bInDiscardCenter, bOutFound, OutPoint, InSearchDistance) end


---@class UPCGOffsetPolygon2DSettings : UPCGSettings
---@field Operation EPCGPolygonOffsetOperation
---@field bInheritMetadata boolean
---@field bUseOffsetFromInput boolean
---@field OffsetAttribute FPCGAttributePropertyInputSelector
---@field Offset double
---@field JoinType EPCGPolygonJoinType
local UPCGOffsetPolygon2DSettings = {}



---@class UPCGOffsetSplineSettings : UPCGSettings
---@field DirectionAttribute FPCGAttributePropertyInputSelector
---@field MagnitudeAttribute FPCGAttributePropertyInputSelector
local UPCGOffsetSplineSettings = {}



---@class UPCGOuterIntersectionSettings : UPCGSettingsWithDynamicInputs
---@field DensityFunction EPCGIntersectionDensityFunction
---@field bIgnorePinsWithNoInput boolean
---@field bKeepZeroDensityPoints boolean
local UPCGOuterIntersectionSettings = {}



---@class UPCGParamData : UPCGData
---@field NameMap TMap<FName, int64>
---@field bHasCachedLastSelector boolean
---@field CachedLastSelector FPCGAttributePropertyInputSelector
local UPCGParamData = {}

---@param InName FName
function UPCGParamData:K2_FilterParamsByName(InName) end
---@param InKey int64
function UPCGParamData:K2_FilterParamsByKey(InKey) end
---@param InName FName
function UPCGParamData:FindOrAddMetadataKey(InName) end
---@param InName FName
function UPCGParamData:FindMetadataKey(InName) end


---@class UPCGParseStringSettings : UPCGMetadataSettingsBase
---@field InputSource FPCGAttributePropertyInputSelector
---@field TargetType EPCGMetadataTypes
local UPCGParseStringSettings = {}



---@class UPCGPartitionByActorDataLayersSettings : UPCGSettings
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field DataLayerReferenceAttribute FPCGAttributePropertyOutputSelector
---@field IncludedDataLayers FPCGDataLayerReferenceSelector
---@field ExcludedDataLayers FPCGDataLayerReferenceSelector
local UPCGPartitionByActorDataLayersSettings = {}



---@class UPCGPathfindingSettings : UPCGSettings
---@field SearchDistance double
---@field bStartLocationsAsInput boolean
---@field StartLocationAttribute FPCGAttributePropertyInputSelector
---@field Start FVector
---@field bGoalLocationsAsInput boolean
---@field GoalLocationAttribute FPCGAttributePropertyInputSelector
---@field Goal FVector
---@field GoalMappingMode EPCGPathfindingGoalMappingMode
---@field HeuristicWeight double
---@field CostFunctionMode EPCGPathfindingCostFunctionMode
---@field CostAttribute FPCGAttributePropertyInputSelector
---@field MaximumFitnessPenaltyFactor double
---@field bUsePathTraces boolean
---@field PathTraceParams FPCGWorldRaycastQueryParams
---@field bAcceptPartialPath boolean
---@field bOutputAsSpline boolean
---@field SplineMode EPCGPathfindingSplineMode
---@field bCopyOriginatingPoints boolean
local UPCGPathfindingSettings = {}



---@class UPCGPin : UObject
---@field Node UPCGNode
---@field Label FName
---@field Edges TArray<UPCGEdge>
---@field Properties FPCGPinProperties
local UPCGPin = {}

---@param InTooltip FText
function UPCGPin:SetToolTip(InTooltip) end
function UPCGPin:IsOutputPin() end
function UPCGPin:IsConnected() end
function UPCGPin:GetTooltip() end


---@class UPCGPinPropertiesBlueprintHelpers : UBlueprintFunctionLibrary
local UPCGPinPropertiesBlueprintHelpers = {}

---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:SetRequiredPin(PinProperties) end
---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:SetNormalPin(PinProperties) end
---@param PinProperties FPCGPinProperties
---@param bAllowMultipleConnections boolean
function UPCGPinPropertiesBlueprintHelpers:SetAllowMultipleConnections(PinProperties, bAllowMultipleConnections) end
---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:SetAdvancedPin(PinProperties) end
---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:IsRequiredPin(PinProperties) end
---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:IsNormalPin(PinProperties) end
---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:IsAdvancedPin(PinProperties) end
---@param PinProperties FPCGPinProperties
function UPCGPinPropertiesBlueprintHelpers:AllowsMultipleConnections(PinProperties) end


---@class UPCGPlatformSwitchSettings : UPCGPlatformSwitchSettingsBase
---@field PlatformOutputs TArray<FName>
---@field CookedPlatform FName
---@field CookedPlatformGroup FName
local UPCGPlatformSwitchSettings = {}



---@class UPCGPlatformSwitchSettingsBase : UPCGControlFlowSettings
local UPCGPlatformSwitchSettingsBase = {}


---@class UPCGPointArrayData : UPCGBasePointData
---@field PointArray FPCGPointArray
---@field ParentData UPCGPointArrayData
---@field InheritedProperties uint32
local UPCGPointArrayData = {}



---@class UPCGPointData : UPCGBasePointData
---@field Points TArray<FPCGPoint>
local UPCGPointData = {}

---@param InPoints TArray<FPCGPoint>
function UPCGPointData:SetPoints(InPoints) end
function UPCGPointData:GetPointsCopy() end
function UPCGPointData:GetPoints() end
---@param Index int32
function UPCGPointData:GetPoint(Index) end


---@class UPCGPointExtentsModifierSettings : UPCGSettings
---@field Extents FVector
---@field Mode EPCGPointExtentsModifierMode
local UPCGPointExtentsModifierSettings = {}



---@class UPCGPointFromMeshSettings : UPCGSettings
---@field Mesh TSoftObjectPtr<UObject>
---@field MeshPathAttributeName FName
---@field bSynchronousLoad boolean
local UPCGPointFromMeshSettings = {}



---@class UPCGPointMatchAndSetSettings : UPCGSettings
---@field MatchAndSetType TSubclassOf<UPCGMatchAndSetBase>
---@field MatchAndSetInstance UPCGMatchAndSetBase
---@field SetTarget FPCGAttributePropertyOutputSelector
---@field SetTargetType EPCGMetadataTypes
local UPCGPointMatchAndSetSettings = {}

---@param InMatchAndSetType TSubclassOf<UPCGMatchAndSetBase>
function UPCGPointMatchAndSetSettings:SetMatchAndSetType(InMatchAndSetType) end


---@class UPCGPointNeighborhoodSettings : UPCGSettings
---@field SearchDistance double
---@field bSetDistanceToAttribute boolean
---@field DistanceAttribute FName
---@field bSetAveragePositionToAttribute boolean
---@field AveragePositionAttribute FName
---@field SetDensity EPCGPointNeighborhoodDensityMode
---@field bSetAveragePosition boolean
---@field bSetAverageColor boolean
---@field bWeightedAverage boolean
local UPCGPointNeighborhoodSettings = {}



---@class UPCGPolyLineData : UPCGSpatialDataWithPointCache
local UPCGPolyLineData = {}

---@param InputKey float
---@param OutPoint FPCGPoint
---@param OutMetadata UPCGMetadata
function UPCGPolyLineData:WriteMetadataToPoint(InputKey, OutPoint, OutMetadata) end
---@param SegmentIndex int32
---@param Distance double
---@param OutBounds FBox
---@param bWorldSpace boolean
function UPCGPolyLineData:K2_GetTransformAtDistance(SegmentIndex, Distance, OutBounds, bWorldSpace) end
function UPCGPolyLineData:IsClosed() end
---@param Alpha float
function UPCGPolyLineData:GetTransformAtAlpha(Alpha) end
function UPCGPolyLineData:GetTransform() end
---@param SegmentIndex int32
---@param OutArriveTangent FVector
---@param OutLeaveTangent FVector
function UPCGPolyLineData:GetTangentsAtSegmentStart(SegmentIndex, OutArriveTangent, OutLeaveTangent) end
---@param SegmentIndex int32
function UPCGPolyLineData:GetSegmentLength(SegmentIndex) end
function UPCGPolyLineData:GetNumVertices() end
function UPCGPolyLineData:GetNumSegments() end
---@param SegmentIndex int32
---@param Distance double
---@param bWorldSpace boolean
function UPCGPolyLineData:GetLocationAtDistance(SegmentIndex, Distance, bWorldSpace) end
---@param Alpha float
function UPCGPolyLineData:GetLocationAtAlpha(Alpha) end
function UPCGPolyLineData:GetLength() end
---@param SegmentIndex int32
---@param Distance double
function UPCGPolyLineData:GetInputKeyAtDistance(SegmentIndex, Distance) end
---@param Alpha float
function UPCGPolyLineData:GetInputKeyAtAlpha(Alpha) end
---@param SegmentIndex int32
function UPCGPolyLineData:GetDistanceAtSegmentStart(SegmentIndex) end
---@param SegmentIndex int32
---@param Distance double
function UPCGPolyLineData:GetCurvatureAtDistance(SegmentIndex, Distance) end
---@param SegmentIndex int32
---@param Distance double
function UPCGPolyLineData:GetAlphaAtDistance(SegmentIndex, Distance) end


---@class UPCGPolygon2DData : UPCGPolyLineData
---@field VertexEntryKeys TArray<int64>
---@field Transform FTransform
local UPCGPolygon2DData = {}



---@class UPCGPolygon2DInteriorSurfaceData : UPCGSurfaceData
---@field Polygon UPCGPolygon2DData
local UPCGPolygon2DInteriorSurfaceData = {}



---@class UPCGPolygon2DOperationSettings : UPCGSettings
---@field Operation EPCGPolygonOperation
---@field MetadataMode EPCGPolygonOperationMetadataMode
---@field SplineMaxDiscretizationError double
---@field bQuiet boolean
local UPCGPolygon2DOperationSettings = {}



---@class UPCGPostRayTraceDataInterface : UPCGComputeDataInterface
local UPCGPostRayTraceDataInterface = {}


---@class UPCGPostRayTraceDataProvider : UPCGComputeDataProvider
local UPCGPostRayTraceDataProvider = {}


---@class UPCGPostRayTraceKernel : UPCGComputeKernel
local UPCGPostRayTraceKernel = {}


---@class UPCGPreRayTraceKernel : UPCGComputeKernel
local UPCGPreRayTraceKernel = {}


---@class UPCGPrimitiveData : UPCGSpatialDataWithPointCache
---@field VoxelSize FVector
---@field Primitive TWeakObjectPtr<UPrimitiveComponent>
---@field CachedBounds FBox
---@field CachedStrictBounds FBox
local UPCGPrimitiveData = {}



---@class UPCGPrintElementSettings : UPCGSettings
---@field PrintString FString
---@field Verbosity EPCGPrintVerbosity
---@field CustomPrefix FString
---@field bDisplayOnNode boolean
---@field bPrintPerComponent boolean
---@field bPrefixWithOwner boolean
---@field bPrefixWithComponent boolean
---@field bPrefixWithGraph boolean
---@field bPrefixWithNode boolean
---@field bEnablePrint boolean
local UPCGPrintElementSettings = {}



---@class UPCGPrintGrammarSettings : UPCGSettings
---@field Grammar FString
local UPCGPrintGrammarSettings = {}



---@class UPCGProceduralISMComponent : UStaticMeshComponent
---@field NumInstances int32
---@field NumCustomDataFloats int32
---@field WorldBounds FBox
---@field InstanceMinDrawDistance int32
---@field InstanceStartCullDistance int32
---@field InstanceEndCullDistance int32
---@field LocalBounds FBox
local UPCGProceduralISMComponent = {}

---@param InNumInstances int32
function UPCGProceduralISMComponent:SetNumInstances(InNumInstances) end
---@param InNumCustomDataFloats int32
function UPCGProceduralISMComponent:SetNumCustomDataFloats(InNumCustomDataFloats) end
---@param InMinDrawDistance int32
function UPCGProceduralISMComponent:SetMinDrawDistance(InMinDrawDistance) end
---@param InWorldBounds FBox
function UPCGProceduralISMComponent:SetLocalBounds(InWorldBounds) end
---@param InStartCullDistance int32
---@param InEndCullDistance int32
function UPCGProceduralISMComponent:SetCullDistances(InStartCullDistance, InEndCullDistance) end
---@param InWorldBounds FBox
function UPCGProceduralISMComponent:SetBounds(InWorldBounds) end
function UPCGProceduralISMComponent:GetNumInstances() end
function UPCGProceduralISMComponent:GetNumCustomDataFloats() end
---@param OutMinDrawDistance int32
function UPCGProceduralISMComponent:GetMinDrawDistance(OutMinDrawDistance) end
---@param OutStartCullDistance int32
---@param OutEndCullDistance int32
function UPCGProceduralISMComponent:GetCullDistances(OutStartCullDistance, OutEndCullDistance) end
---@param OutWorldBounds FBox
function UPCGProceduralISMComponent:GetBounds(OutWorldBounds) end
function UPCGProceduralISMComponent:ClearInstances() end


---@class UPCGProjectionData : UPCGSpatialDataWithPointCache
---@field Source UPCGSpatialData
---@field Target UPCGSpatialData
---@field CachedBounds FBox
---@field CachedStrictBounds FBox
---@field ProjectionParams FPCGProjectionParams
local UPCGProjectionData = {}



---@class UPCGProjectionSettings : UPCGSettings
---@field ProjectionParams FPCGProjectionParams
---@field bForceCollapseToPoint boolean
---@field bKeepZeroDensityPoints boolean
local UPCGProjectionSettings = {}



---@class UPCGProxyForGPUData : UPCGData
---@field DataIndexInCollection int32
local UPCGProxyForGPUData = {}



---@class UPCGQualityBranchSettings : UPCGControlFlowSettings
---@field bUseLowPin boolean
---@field bUseMediumPin boolean
---@field bUseHighPin boolean
---@field bUseEpicPin boolean
---@field bUseCinematicPin boolean
local UPCGQualityBranchSettings = {}



---@class UPCGQualitySelectSettings : UPCGControlFlowSettings
---@field bUseLowPin boolean
---@field bUseMediumPin boolean
---@field bUseHighPin boolean
---@field bUseEpicPin boolean
---@field bUseCinematicPin boolean
local UPCGQualitySelectSettings = {}



---@class UPCGRandomChoiceSettings : UPCGSettings
---@field bFixedMode boolean
---@field FixedNumber int32
---@field Ratio float
---@field bOutputDiscardedEntries boolean
---@field bHasCustomSeedSource boolean
---@field CustomSeedSource FPCGAttributePropertyInputSelector
---@field bUseFirstAttributeOnly boolean
local UPCGRandomChoiceSettings = {}



---@class UPCGRawBufferData : UPCGData
---@field Data TArray<uint32>
local UPCGRawBufferData = {}



---@class UPCGRawBufferDataInterface : UPCGExportableDataInterface
---@field bRequiresZeroInitialization boolean
local UPCGRawBufferDataInterface = {}



---@class UPCGRawBufferDataProvider : UPCGExportableDataProvider
---@field DataToUpload UPCGRawBufferData
local UPCGRawBufferDataProvider = {}



---@class UPCGRemoveActorsFromWorldSettings : UPCGSettings
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field bSilenceActorNotFoundWarnings boolean
local UPCGRemoveActorsFromWorldSettings = {}



---@class UPCGRemoveEmptyDataSettings : UPCGSettings
local UPCGRemoveEmptyDataSettings = {}


---@class UPCGRenderTargetData : UPCGTexture2DSingleBaseData
---@field RenderTarget UTextureRenderTarget2D
---@field bOwnsRenderTarget boolean
local UPCGRenderTargetData = {}

---@param InRenderTarget UTextureRenderTarget2D
---@param InTransform FTransform
---@param bInReadbackToCPU boolean
---@param bInTakeOwnershipOfRenderTarget boolean
function UPCGRenderTargetData:K2_Initialize(InRenderTarget, InTransform, bInReadbackToCPU, bInTakeOwnershipOfRenderTarget) end
---@param InRenderTarget UTextureRenderTarget2D
---@param InTransform FTransform
---@param bInSkipReadbackToCPU boolean
---@param bInTakeOwnershipOfRenderTarget boolean
function UPCGRenderTargetData:Initialize(InRenderTarget, InTransform, bInSkipReadbackToCPU, bInTakeOwnershipOfRenderTarget) end


---@class UPCGReplaceDataByTagSettings : UPCGSettings
---@field Tags TArray<FString>
local UPCGReplaceDataByTagSettings = {}



---@class UPCGReplaceTagsSettings : UPCGSettings
---@field SelectedTags FString
---@field ReplacedTags FString
---@field bTokenizeOnWhiteSpace boolean
local UPCGReplaceTagsSettings = {}



---@class UPCGRerouteSettings : UPCGSettings
local UPCGRerouteSettings = {}


---@class UPCGResetPointCenterSettings : UPCGSettings
---@field PointCenterLocation FVector
local UPCGResetPointCenterSettings = {}



---@class UPCGResourceData : UPCGData
local UPCGResourceData = {}


---@class UPCGReverseSplineSettings : UPCGSettings
---@field Operation EPCGReverseSplineOperation
---@field bFlipClockwiseComputationResult boolean
local UPCGReverseSplineSettings = {}



---@class UPCGRuntimeGenExecutionSource : UObject
---@field LocalSources TSet<UPCGRuntimeGenExecutionSource>
---@field PerPinGeneratedOutput TMap<FString, FPCGDataCollection>
---@field ManagedResourceContainer FPCGManagedResourceContainer
---@field SelfData UPCGData
local UPCGRuntimeGenExecutionSource = {}



---@class UPCGSMSpawnerAnalysisDataInterface : UPCGCountUniqueAttributeValuesDataInterface
---@field BucketingCellExtent int32
---@field MeshAttributeName FName
local UPCGSMSpawnerAnalysisDataInterface = {}



---@class UPCGSMSpawnerAnalysisDataProvider : UPCGCountUniqueAttributeValuesDataProvider
local UPCGSMSpawnerAnalysisDataProvider = {}


---@class UPCGSMSpawnerAnalysisKernel : UPCGAttributeAnalysisKernelBase
---@field MeshAttributeName FName
---@field CullingCellExtent int32
local UPCGSMSpawnerAnalysisKernel = {}



---@class UPCGSampleTextureSettings : UPCGSettings
---@field TextureMappingMethod EPCGTextureMappingMethod
---@field UVCoordinatesAttribute FPCGAttributePropertyInputSelector
---@field TilingMode EPCGTextureAddressMode
---@field DensityMergeFunction EPCGDensityMergeOperation
---@field bClampOutputDensity boolean
local UPCGSampleTextureSettings = {}



---@class UPCGSanityCheckPointDataSettings : UPCGSettings
---@field MinPointCount int32
---@field MaxPointCount int32
local UPCGSanityCheckPointDataSettings = {}



---@class UPCGSaveDataAssetSettings : UPCGSettings
---@field Pins TArray<FPCGPinProperties>
---@field CustomDataCollectionExporterClass TSubclassOf<UPCGDataCollectionExporter>
---@field Params FPCGAssetExporterParameters
---@field AssetDescription FString
---@field AssetColor FLinearColor
local UPCGSaveDataAssetSettings = {}



---@class UPCGSaveDataViewSettings : UPCGSettings
---@field ConverterClass TSubclassOf<UPCGDataViewConverterBase>
---@field ConverterParameters FInstancedStruct
---@field FilePath FFilePath
---@field bOverwriteExistingFile boolean
local UPCGSaveDataViewSettings = {}



---@class UPCGSaveTextureToAssetSettings : UPCGSettings
---@field ExporterParams FPCGAssetExporterParameters
local UPCGSaveTextureToAssetSettings = {}



---@class UPCGSceneCaptureSettings : UPCGSettings
---@field PixelFormat ETextureRenderTargetFormat
---@field CaptureSource ESceneCaptureSource
---@field bOnlyCaptureContentMatchingIncludedTags boolean
---@field IncludedTags TArray<FName>
---@field ExcludedTags TArray<FName>
---@field bExcludePCGContent boolean
---@field OrientationMode EPCGSceneCaptureOrientationMode
---@field CaptureLocation FVector
---@field CaptureRotation FQuat
---@field CaptureHalfExtents FVector
---@field bCaptureFromTopOfExtents boolean
---@field TexelSize float
---@field Filter EPCGTextureFilter
---@field bSkipReadbackToCPU boolean
local UPCGSceneCaptureSettings = {}



---@class UPCGSchedulingPolicyBase : UObject
---@field GridStreamingDependencyMode EPCGGridStreamingDependencyMode
---@field GridsDependentOnWorldStreaming TArray<EPCGHiGenGrid>
---@field WorldPartitionTargetGrids TSet<FName>
local UPCGSchedulingPolicyBase = {}



---@class UPCGSchedulingPolicyDistanceAndDirection : UPCGSchedulingPolicyBase
---@field bUseDistance boolean
---@field bUseDirection boolean
---@field DirectionWeight float
---@field bUseFrustumCulling boolean
---@field GenerateBoundsModifier float
---@field CleanupBoundsModifier float
---@field NetworkMode EPCGSchedulingPolicyNetworkMode
---@field DistanceWeight float
local UPCGSchedulingPolicyDistanceAndDirection = {}

---@param Value float
function UPCGSchedulingPolicyDistanceAndDirection:SetDistanceWeight_DEPRECATED(Value) end
function UPCGSchedulingPolicyDistanceAndDirection:GetDistanceWeight_DEPRECATED() end


---@class UPCGSelectGrammarSettings : UPCGSettings
---@field bKeyAsAttribute boolean
---@field Key FName
---@field KeyAttribute FPCGAttributePropertyInputSelector
---@field ComparedValueAttribute FPCGAttributePropertyInputSelector
---@field bCriteriaAsInput boolean
---@field Criteria TArray<FPCGSelectGrammarCriterion>
---@field bCopyKeyForUnselectedGrammar boolean
---@field bRemapCriteriaAttributeNames boolean
---@field CriteriaAttributeNames FPCGSelectGrammarCriteriaAttributeNames
---@field OutputGrammarAttribute FPCGAttributePropertyOutputSelector
local UPCGSelectGrammarSettings = {}



---@class UPCGSelectPointsSettings : UPCGSettings
---@field Ratio float
local UPCGSelectPointsSettings = {}



---@class UPCGSelfPruningSettings : UPCGSettings
---@field Parameters FPCGSelfPruningParameters
local UPCGSelfPruningSettings = {}



---@class UPCGSettings : UPCGSettingsInterface
---@field Seed int32
---@field bExecutionDependencyRequired boolean
---@field bUseSeed boolean
---@field CachedOverridableParams TArray<FPCGSettingsOverridableParam>
---@field OverriddenSettingsPropertyBag UPropertyBag
---@field bExecuteOnGPU boolean
---@field bDumpCookedHLSL boolean
---@field bDumpDataDescriptions boolean
---@field bPrintShaderDebugValues boolean
---@field DebugBufferSize int32
local UPCGSettings = {}

function UPCGSettings:UseSeed() end
---@param PinLabel FName
function UPCGSettings:GetTypeUnionIDOfIncidentEdges(PinLabel) end
---@param PinLabel FName
function UPCGSettings:BP_GetTypeUnionOfIncidentEdges(PinLabel) end


---@class UPCGSettingsHelpers : UBlueprintFunctionLibrary
local UPCGSettingsHelpers = {}

---@param InSettingsClass TSubclassOf<UPCGSettings>
function UPCGSettingsHelpers:GetCommonlyUsedProperties(InSettingsClass) end


---@class UPCGSettingsInstance : UPCGSettingsInterface
---@field Settings UPCGSettings
local UPCGSettingsInstance = {}



---@class UPCGSettingsInterface : UPCGData
---@field bEnabled boolean
---@field bDebug boolean
local UPCGSettingsInterface = {}

function UPCGSettingsInterface:CanBeDisabled() end


---@class UPCGSettingsWithDynamicInputs : UPCGSettings
---@field DynamicInputPinProperties TArray<FPCGPinProperties>
local UPCGSettingsWithDynamicInputs = {}



---@class UPCGShaderFeatureLevelSwitchSettings : UPCGPlatformSwitchSettingsBase
---@field RHIFeatureLevelOutputs TArray<FName>
---@field CookedFeatureLevel int32
local UPCGShaderFeatureLevelSwitchSettings = {}



---@class UPCGSkinnedMeshInstanceDataPackerBase : UObject
local UPCGSkinnedMeshInstanceDataPackerBase = {}

---@param Context FPCGContext
---@param InSpatialData UPCGSpatialData
---@param InstanceList FPCGSkinnedMeshInstanceList
---@param OutPackedCustomData FPCGSkinnedMeshPackedCustomData
function UPCGSkinnedMeshInstanceDataPackerBase:PackInstances(Context, InSpatialData, InstanceList, OutPackedCustomData) end
---@param InstanceList FPCGSkinnedMeshInstanceList
---@param MetaData UPCGMetadata
---@param AttributeNames TArray<FName>
---@param OutPackedCustomData FPCGSkinnedMeshPackedCustomData
function UPCGSkinnedMeshInstanceDataPackerBase:PackCustomDataFromAttributes(InstanceList, MetaData, AttributeNames, OutPackedCustomData) end
---@param TypeID int32
---@param OutPackedCustomData FPCGSkinnedMeshPackedCustomData
function UPCGSkinnedMeshInstanceDataPackerBase:AddTypeToPacking(TypeID, OutPackedCustomData) end


---@class UPCGSkinnedMeshInstanceDataPackerByAttribute : UPCGSkinnedMeshInstanceDataPackerBase
---@field AttributeSelectors TArray<FPCGAttributePropertyInputSelector>
local UPCGSkinnedMeshInstanceDataPackerByAttribute = {}



---@class UPCGSkinnedMeshInstanceDataPackerByRegex : UPCGSkinnedMeshInstanceDataPackerBase
---@field RegexPatterns TArray<FString>
local UPCGSkinnedMeshInstanceDataPackerByRegex = {}



---@class UPCGSkinnedMeshSelector : UObject
---@field MeshAttribute FPCGAttributePropertyInputSelector
---@field TemplateDescriptor FPCGSoftSkinnedMeshComponentDescriptor
---@field bUseAttributeMaterialOverrides boolean
---@field MaterialOverrideAttributes TArray<FName>
local UPCGSkinnedMeshSelector = {}



---@class UPCGSkinnedMeshSpawnerDataInterface : UPCGComputeDataInterface
local UPCGSkinnedMeshSpawnerDataInterface = {}


---@class UPCGSkinnedMeshSpawnerDataProvider : UPCGComputeDataProvider
---@field AttributeIdOffsetStrides TArray<FUintVector4>
---@field PrimitiveStringKeys TArray<int32>
---@field PrimitiveMeshBounds TArray<FBox>
---@field PrimitiveSelectionCDF TArray<float>
---@field SelectorAttributeId int32
---@field NumInputPoints int32
local UPCGSkinnedMeshSpawnerDataProvider = {}



---@class UPCGSkinnedMeshSpawnerKernel : UPCGComputeKernel
---@field bProduceOutputPoints boolean
local UPCGSkinnedMeshSpawnerKernel = {}



---@class UPCGSkinnedMeshSpawnerSettings : UPCGSettings
---@field MeshSelectorParameters UPCGSkinnedMeshSelector
---@field InstanceDataPackerType TSubclassOf<UPCGSkinnedMeshInstanceDataPackerBase>
---@field InstanceDataPackerParameters UPCGSkinnedMeshInstanceDataPackerBase
---@field SkinnedMeshComponentPropertyOverrides TArray<FPCGObjectPropertyOverrideDescription>
---@field bApplyMeshBoundsToPoints boolean
---@field TargetActor TSoftObjectPtr<AActor>
---@field PostProcessFunctionNames TArray<FName>
---@field bSynchronousLoad boolean
---@field bSilenceOverrideAttributeNotFoundErrors boolean
---@field bWarnOnIdenticalSpawn boolean
local UPCGSkinnedMeshSpawnerSettings = {}

---@param InInstancePackerType TSubclassOf<UPCGSkinnedMeshInstanceDataPackerBase>
function UPCGSkinnedMeshSpawnerSettings:SetInstancePackerType(InInstancePackerType) end


---@class UPCGSortAttributesSettings : UPCGSettings
---@field SortAttributes TArray<FPCGSortAttributeEntry>
---@field bUseStableSort boolean
local UPCGSortAttributesSettings = {}



---@class UPCGSortTagsSettings : UPCGSettings
---@field Tag FName
---@field SortMethod EPCGSortMethod
local UPCGSortTagsSettings = {}



---@class UPCGSpatialData : UPCGData
---@field TargetActor TWeakObjectPtr<AActor>
---@field bKeepZeroDensityPoints boolean
---@field bHasCachedLastSelector boolean
---@field CachedLastSelector FPCGAttributePropertyInputSelector
local UPCGSpatialData = {}

---@param Context FPCGContext
function UPCGSpatialData:ToPointDataWithContext(Context) end
function UPCGSpatialData:ToPointData() end
---@param ContextHandle FPCGBlueprintContextHandle
function UPCGSpatialData:ToBasePointDataWithContext(ContextHandle) end
---@param InOther UPCGSpatialData
function UPCGSpatialData:K2_UnionWith(InOther) end
---@param InOther UPCGSpatialData
function UPCGSpatialData:K2_Subtract(InOther) end
---@param Transform FTransform
---@param Bounds FBox
---@param OutPoint FPCGPoint
---@param OutMetadata UPCGMetadata
function UPCGSpatialData:K2_SamplePoint(Transform, Bounds, OutPoint, OutMetadata) end
---@param InTransform FTransform
---@param InBounds FBox
---@param InParams FPCGProjectionParams
---@param OutPoint FPCGPoint
---@param OutMetadata UPCGMetadata
function UPCGSpatialData:K2_ProjectPoint(InTransform, InBounds, InParams, OutPoint, OutMetadata) end
---@param InOther UPCGSpatialData
---@param InParams FPCGProjectionParams
function UPCGSpatialData:K2_ProjectOn(InOther, InParams) end
---@param InOther UPCGSpatialData
function UPCGSpatialData:K2_IntersectWith(InOther) end
---@param InParams FPCGInitializeFromDataParams
function UPCGSpatialData:InitializeFromDataWithParams(InParams) end
---@param InSource UPCGSpatialData
---@param InMetadataParentOverride UPCGMetadata
---@param bInheritMetadata boolean
---@param bInheritAttributes boolean
function UPCGSpatialData:InitializeFromData(InSource, InMetadataParentOverride, bInheritMetadata, bInheritAttributes) end
function UPCGSpatialData:HasNonTrivialTransform() end
function UPCGSpatialData:GetStrictBounds() end
function UPCGSpatialData:GetNormal() end
function UPCGSpatialData:GetDimension() end
---@param InPosition FVector
function UPCGSpatialData:GetDensityAtPosition(InPosition) end
function UPCGSpatialData:GetBounds() end
function UPCGSpatialData:CreateEmptyMetadata() end


---@class UPCGSpatialDataWithPointCache : UPCGSpatialData
---@field PointDataCache FPCGPointDataCache
---@field PointArrayDataCache FPCGPointDataCache
local UPCGSpatialDataWithPointCache = {}



---@class UPCGSpatialNoiseSettings : UPCGSettings
---@field Mode PCGSpatialNoiseMode
---@field EdgeMask2DMode PCGSpatialNoiseMask2DMode
---@field Iterations int32
---@field bTiling boolean
---@field Brightness float
---@field Contrast float
---@field ValueTarget FPCGAttributePropertyOutputNoSourceSelector
---@field RandomOffset FVector
---@field Transform FTransform
---@field VoronoiCellRandomness double
---@field VoronoiCellIDTarget FPCGAttributePropertyOutputNoSourceSelector
---@field bVoronoiOrientSamplesToCellEdge boolean
---@field TiledVoronoiResolution int32
---@field TiledVoronoiEdgeBlendCellCount int32
---@field EdgeBlendDistance float
---@field EdgeBlendCurveOffset float
---@field EdgeBlendCurveIntensity float
---@field bForceNoUseSeed boolean
local UPCGSpatialNoiseSettings = {}



---@class UPCGSpawnActorNode : UPCGBaseSubgraphNode
local UPCGSpawnActorNode = {}


---@class UPCGSpawnActorSettings : UPCGBaseSubgraphSettings
---@field PostSpawnFunctionNames TArray<FName>
---@field Option EPCGSpawnActorOption
---@field bForceDisableActorParsing boolean
---@field GenerationTrigger EPCGSpawnActorGenerationTrigger
---@field bInheritActorTags boolean
---@field TagsToAddOnActors TArray<FName>
---@field ActorLabel FString
---@field TemplateActor AActor
---@field SpawnedActorPropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field RootActor TSoftObjectPtr<AActor>
---@field AttachOptions EPCGAttachOptions
---@field bSpawnByAttribute boolean
---@field SpawnAttribute FName
---@field bWarnOnIdenticalSpawn boolean
---@field bDeleteActorsBeforeGeneration boolean
---@field DataLayerSettings FPCGDataLayerSettings
---@field HLODSettings FPCGHLODSettings
---@field TemplateActorClass TSubclassOf<AActor>
---@field bAllowTemplateActorEditing boolean
local UPCGSpawnActorSettings = {}

function UPCGSpawnActorSettings:GetAllowTemplateActorEditing() end


---@class UPCGSpawnSplineMeshSettings : UPCGSettings
---@field SplineMeshDescriptor FSoftSplineMeshComponentDescriptor
---@field SplineMeshParams FPCGSplineMeshParams
---@field TargetActor TSoftObjectPtr<AActor>
---@field TagsToAddOnComponents TArray<FName>
---@field PostProcessFunctionNames TArray<FName>
---@field bSynchronousLoad boolean
---@field SplineMeshOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field SplineMeshParamsOverride TArray<FPCGObjectPropertyOverrideDescription>
---@field SplineMeshComponentOverride TArray<FPCGObjectPropertyOverrideDescription>
local UPCGSpawnSplineMeshSettings = {}



---@class UPCGSpawnSplineSettings : UPCGSettings
---@field SplineComponent TSubclassOf<USplineComponent>
---@field bSpawnComponentFromAttribute boolean
---@field SpawnComponentFromAttributeName FPCGAttributePropertyInputSelector
---@field TargetActor TSoftObjectPtr<AActor>
---@field TagsToAddOnComponents TArray<FName>
---@field PostProcessFunctionNames TArray<FName>
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field bOutputSplineComponentReference boolean
---@field ComponentReferenceAttributeName FName
local UPCGSpawnSplineSettings = {}



---@class UPCGSplineData : UPCGPolyLineData
---@field SplineStruct FPCGSplineStruct
---@field CachedBounds FBox
local UPCGSplineData = {}

---@param InSplinePoints TArray<FSplinePoint>
---@param bInClosedLoop boolean
---@param InTransform FTransform
---@param InOptionalEntryKeys TArray<int64>
function UPCGSplineData:K2_Initialize(InSplinePoints, bInClosedLoop, InTransform, InOptionalEntryKeys) end
---@param InSpline USplineComponent
function UPCGSplineData:Initialize(InSpline) end
function UPCGSplineData:GetSplinePoints() end
function UPCGSplineData:GetMetadataEntryKeysForSplinePoints() end


---@class UPCGSplineInteriorSurfaceData : UPCGSurfaceData
---@field SplineStruct FPCGSplineStruct
---@field CachedBounds FBox
---@field CachedSplinePoints TArray<FVector>
---@field CachedSplinePoints2D TArray<FVector2D>
local UPCGSplineInteriorSurfaceData = {}



---@class UPCGSplineIntersectionSettings : UPCGSettings
---@field Type EPCGSplineIntersectionType
---@field Output EPCGSplineIntersectionOutput
---@field bOutputSplineIndices boolean
---@field OriginatingSplineIndexAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field IntersectingSplineIndexAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field bOutputComplexIntersections boolean
---@field bOutputIntersectionType boolean
---@field IntersectionTypeAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field DistanceThreshold double
---@field bUseBestFitBox boolean
local UPCGSplineIntersectionSettings = {}



---@class UPCGSplineProjectionData : UPCGProjectionData
---@field ProjectedPosition FInterpCurveVector2D
local UPCGSplineProjectionData = {}



---@class UPCGSplineSamplerSettings : UPCGSettings
---@field SamplerParams FPCGSplineSamplerParams
local UPCGSplineSamplerSettings = {}



---@class UPCGSplineToSegmentSettings : UPCGSettings
---@field bExtractTangents boolean
---@field bExtractAngles boolean
---@field bExtractConnectivityInfo boolean
---@field bExtractClockwiseInfo boolean
local UPCGSplineToSegmentSettings = {}



---@class UPCGSplitPointsSettings : UPCGSettings
---@field SplitPosition float
---@field SplitAxis EPCGSplitAxis
local UPCGSplitPointsSettings = {}



---@class UPCGSplitSplinesSettings : UPCGSettings
---@field Mode EPCGSplitSplineMode
---@field CutDataBehavior EPCGSplitSplineDataBehavior
---@field bUseConstant boolean
---@field Constant double
---@field Attribute FPCGAttributePropertyInputSelector
---@field bShouldOutputOriginatingSplineIndex boolean
---@field OutputOriginatingSplineIndex FPCGAttributePropertyOutputSelector
local UPCGSplitSplinesSettings = {}



---@class UPCGStaticMeshDataInterface : UPCGComputeDataInterface
local UPCGStaticMeshDataInterface = {}


---@class UPCGStaticMeshDataProvider : UPCGComputeDataProvider
---@field LoadedStaticMesh UStaticMesh
local UPCGStaticMeshDataProvider = {}



---@class UPCGStaticMeshResourceData : UPCGResourceData
---@field StaticMesh TSoftObjectPtr<UStaticMesh>
local UPCGStaticMeshResourceData = {}



---@class UPCGStaticMeshSpawnerDataInterface : UPCGComputeDataInterface
local UPCGStaticMeshSpawnerDataInterface = {}


---@class UPCGStaticMeshSpawnerDataProvider : UPCGComputeDataProvider
local UPCGStaticMeshSpawnerDataProvider = {}


---@class UPCGStaticMeshSpawnerKernel : UPCGComputeKernel
---@field bUseRawInstanceCountsBuffer boolean
---@field bProduceOutputPoints boolean
---@field TargetCullingGridSize int32
local UPCGStaticMeshSpawnerKernel = {}



---@class UPCGStaticMeshSpawnerSettings : UPCGSettings
---@field MeshSelectorType TSubclassOf<UPCGMeshSelectorBase>
---@field MeshSelectorParameters UPCGMeshSelectorBase
---@field bAllowDescriptorChanges boolean
---@field InstanceDataPackerType TSubclassOf<UPCGInstanceDataPackerBase>
---@field InstanceDataPackerParameters UPCGInstanceDataPackerBase
---@field StaticMeshComponentPropertyOverrides TArray<FPCGObjectPropertyOverrideDescription>
---@field OutAttributeName FName
---@field bApplyMeshBoundsToPoints boolean
---@field TargetActor TSoftObjectPtr<AActor>
---@field PostProcessFunctionNames TArray<FName>
---@field bSynchronousLoad boolean
---@field bAllowMergeDifferentDataInSameInstancedComponents boolean
---@field bSilenceOverrideAttributeNotFoundErrors boolean
---@field bWarnOnIdenticalSpawn boolean
---@field bSetupCullingCells boolean
---@field CullingCellSize int32
local UPCGStaticMeshSpawnerSettings = {}

---@param InMeshSelectorType TSubclassOf<UPCGMeshSelectorBase>
function UPCGStaticMeshSpawnerSettings:SetMeshSelectorType(InMeshSelectorType) end
---@param InInstancePackerType TSubclassOf<UPCGInstanceDataPackerBase>
function UPCGStaticMeshSpawnerSettings:SetInstancePackerType(InInstancePackerType) end


---@class UPCGSubdivideSegmentSettings : UPCGSubdivisionBaseSettings
---@field SubdivisionAxis EPCGSplitAxis
---@field bFlipAxisAsAttribute boolean
---@field bShouldFlipAxis boolean
---@field FlipAxisAttribute FPCGAttributePropertyInputSelector
---@field bAcceptIncompleteSubdivision boolean
---@field bOutputModuleIndexAttribute boolean
---@field ModuleIndexAttributeName FName
---@field bOutputExtremityAttributes boolean
---@field IsFirstAttributeName FName
---@field IsFinalAttributeName FName
---@field bOutputExtremityNeighborIndexAttribute boolean
---@field ExtremityNeighborIndexAttributeName FName
---@field bSilenceGrammarDoesNotFitErrors boolean
local UPCGSubdivideSegmentSettings = {}



---@class UPCGSubdivideSplineSettings : UPCGSubdivisionBaseSettings
---@field bAcceptIncompleteSubdivision boolean
---@field bModuleHeightAsAttribute boolean
---@field ModuleHeight double
---@field ModuleHeightAttribute FPCGAttributePropertyInputSelector
---@field bOutputModuleIndexAttribute boolean
---@field ModuleIndexAttributeName FName
---@field bOutputExtremityAttributes boolean
---@field IsFirstAttributeName FName
---@field IsFinalAttributeName FName
---@field bSilenceGrammarDoesNotFitErrors boolean
---@field bCenterBounds boolean
---@field ModulePlacementTolerance double
local UPCGSubdivideSplineSettings = {}



---@class UPCGSubdivisionBaseSettings : UPCGSettings
---@field bModuleInfoAsInput boolean
---@field ModulesInfo TArray<FPCGSubdivisionSubmodule>
---@field ModulesInfoAttributeNames FPCGSubdivisionModuleAttributeNames
---@field GrammarSelection FPCGGrammarSelection
---@field bUseSeedAttribute boolean
---@field SeedAttribute FPCGAttributePropertyInputSelector
---@field bForwardAttributesFromModulesInfo boolean
---@field SymbolAttributeName FName
---@field bOutputSizeAttribute boolean
---@field SizeAttributeName FName
---@field bOutputScalableAttribute boolean
---@field ScalableAttributeName FName
---@field bOutputDebugColorAttribute boolean
---@field DebugColorAttributeName FName
local UPCGSubdivisionBaseSettings = {}



---@class UPCGSubgraphNode : UPCGBaseSubgraphNode
local UPCGSubgraphNode = {}


---@class UPCGSubgraphSettings : UPCGBaseSubgraphSettings
---@field SubgraphInstance UPCGGraphInstance
---@field SubgraphOverride UPCGGraphInterface
local UPCGSubgraphSettings = {}

---@param AssetData FAssetData
function UPCGSubgraphSettings:SubgraphAssetFilter(AssetData) end


---@class UPCGSubsystem : UTickableWorldSubsystem
local UPCGSubsystem = {}


---@class UPCGSurfaceData : UPCGSpatialDataWithPointCache
---@field Transform FTransform
---@field LocalBounds FBox
local UPCGSurfaceData = {}



---@class UPCGSurfaceSamplerSettings : UPCGSettings
---@field PointsPerSquaredMeter float
---@field PointExtents FVector
---@field Looseness float
---@field bUnbounded boolean
---@field bApplyDensityToPoints boolean
---@field PointSteepness float
---@field bUseLegacyGridCreationMethod boolean
local UPCGSurfaceSamplerSettings = {}



---@class UPCGSwitchSettings : UPCGControlFlowSettings
---@field SelectionMode EPCGControlFlowSelectionMode
---@field IntegerSelection int32
---@field IntOptions TArray<int32>
---@field StringSelection FString
---@field StringOptions TArray<FString>
---@field EnumSelection FEnumSelector
---@field EnumValueToPinLabelMapping TMap<int64, FName>
---@field CachedPinLabels TArray<FName>
local UPCGSwitchSettings = {}



---@class UPCGTagsToAttributeSetSettings : UPCGSettings
local UPCGTagsToAttributeSetSettings = {}


---@class UPCGTagsToDataAttributesSettings : UPCGDataAttributesAndTagsSettingsBase
local UPCGTagsToDataAttributesSettings = {}


---@class UPCGTeleportSettings : UPCGSettings
---@field ObjectReferenceAttribute FPCGAttributePropertyInputSelector
---@field TransformAttribute FPCGAttributePropertyInputSelector
---@field bSilenceWarningOnUnresolvedPath boolean
local UPCGTeleportSettings = {}



---@class UPCGTexture2DArrayData : UPCGTexture2DBaseData
---@field Texture TWeakObjectPtr<UTexture>
---@field ResourceType EPCGTextureResourceType
---@field Resolution FIntPoint
---@field ArraySize uint16
local UPCGTexture2DArrayData = {}



---@class UPCGTexture2DArrayDataInterface : UPCGExportableDataInterface
---@field bInitializeFromDataCollection boolean
local UPCGTexture2DArrayDataInterface = {}



---@class UPCGTexture2DArrayDataProvider : UPCGExportableDataProvider
local UPCGTexture2DArrayDataProvider = {}


---@class UPCGTexture2DBaseData : UPCGSurfaceData
---@field Format EPixelFormat
---@field NumMips uint8
---@field Filter EPCGTextureFilter
---@field Bounds FBox
local UPCGTexture2DBaseData = {}



---@class UPCGTexture2DSingleBaseData : UPCGTexture2DBaseData
---@field bUseDensitySourceChannel boolean
---@field ColorChannel EPCGTextureColorChannel
---@field TexelSize float
---@field bUseAdvancedTiling boolean
---@field Tiling FVector2D
---@field CenterOffset FVector2D
---@field Rotation float
---@field bUseTileBounds boolean
---@field TileBounds FBox2D
---@field ColorData TArray<FLinearColor>
---@field Height int32
---@field Width int32
local UPCGTexture2DSingleBaseData = {}

---@param DensityFunction EPCGTextureDensityFunction
function UPCGTexture2DSingleBaseData:SetDensityFunctionEquivalent(DensityFunction) end
function UPCGTexture2DSingleBaseData:GetDensityFunctionEquivalent() end


---@class UPCGTextureData : UPCGTexture2DSingleBaseData
---@field Texture TWeakObjectPtr<UTexture>
---@field TextureIndex int32
---@field bSuccessfullyInitialized boolean
---@field ResourceType EPCGTextureResourceType
local UPCGTextureData = {}



---@class UPCGTextureDataInterface : UPCGExportableDataInterface
---@field bInitializeFromDataCollection boolean
---@field bSingleData boolean
local UPCGTextureDataInterface = {}



---@class UPCGTextureDataProvider : UPCGExportableDataProvider
local UPCGTextureDataProvider = {}


---@class UPCGTextureSamplerSettings : UPCGSettings
---@field Transform FTransform
---@field bUseAbsoluteTransform boolean
---@field TextureArrayIndex int32
---@field bUseDensitySourceChannel boolean
---@field ColorChannel EPCGTextureColorChannel
---@field Filter EPCGTextureFilter
---@field TexelSize float
---@field bUseAdvancedTiling boolean
---@field Tiling FVector2D
---@field CenterOffset FVector2D
---@field Rotation float
---@field bUseTileBounds boolean
---@field TileBoundsMin FVector2D
---@field TileBoundsMax FVector2D
---@field bKeepZeroDensityPoints boolean
---@field bSynchronousLoad boolean
---@field Texture TSoftObjectPtr<UTexture>
---@field bSkipReadbackToCPU boolean
local UPCGTextureSamplerSettings = {}

---@param DensityFunction EPCGTextureDensityFunction
function UPCGTextureSamplerSettings:SetDensityFunctionEquivalent(DensityFunction) end
function UPCGTextureSamplerSettings:GetDensityFunctionEquivalent() end


---@class UPCGTransformPointsDataInterface : UPCGComputeDataInterface
local UPCGTransformPointsDataInterface = {}


---@class UPCGTransformPointsDataProvider : UPCGComputeDataProvider
---@field AttributeId int32
local UPCGTransformPointsDataProvider = {}



---@class UPCGTransformPointsKernel : UPCGComputeKernel
local UPCGTransformPointsKernel = {}


---@class UPCGTransformPointsSettings : UPCGSettings
---@field bApplyToAttribute boolean
---@field AttributeName FName
---@field OffsetMin FVector
---@field OffsetMax FVector
---@field bAbsoluteOffset boolean
---@field RotationMin FRotator
---@field RotationMax FRotator
---@field bAbsoluteRotation boolean
---@field ScaleMin FVector
---@field ScaleMax FVector
---@field bAbsoluteScale boolean
---@field bUniformScale boolean
---@field bRecomputeSeed boolean
local UPCGTransformPointsSettings = {}



---@class UPCGTrivialSettings : UPCGSettings
local UPCGTrivialSettings = {}


---@class UPCGUnionData : UPCGSpatialDataWithPointCache
---@field Data TArray<UPCGSpatialData>
---@field FirstNonTrivialTransformData UPCGSpatialData
---@field UnionType EPCGUnionType
---@field DensityFunction EPCGUnionDensityFunction
---@field CachedBounds FBox
---@field CachedStrictBounds FBox
---@field CachedDimension int32
local UPCGUnionData = {}

---@param InA UPCGSpatialData
---@param InB UPCGSpatialData
function UPCGUnionData:Initialize(InA, InB) end
---@param InData UPCGSpatialData
function UPCGUnionData:AddData(InData) end


---@class UPCGUnionSettings : UPCGSettingsWithDynamicInputs
---@field Type EPCGUnionType
---@field DensityFunction EPCGUnionDensityFunction
local UPCGUnionSettings = {}



---@class UPCGUnitTestDummyComponent : UActorComponent
---@field IntProperty int32
local UPCGUnitTestDummyComponent = {}



---@class UPCGUserParameterGetSettings : UPCGSettings
---@field PropertyGuid FGuid
---@field PropertyName FName
---@field bSanitizeOutputAttributeName boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local UPCGUserParameterGetSettings = {}



---@class UPCGUserParametersData : UPCGData
---@field UserParameters FInstancedStruct
---@field UpstreamData TSoftObjectPtr<UPCGUserParametersData>
local UPCGUserParametersData = {}



---@class UPCGVirtualTextureData : UPCGSurfaceData
---@field RuntimeVirtualTexture URuntimeVirtualTexture
local UPCGVirtualTextureData = {}



---@class UPCGVirtualTextureDataInterface : UPCGComputeDataInterface
local UPCGVirtualTextureDataInterface = {}


---@class UPCGVirtualTextureDataProvider : UPCGComputeDataProvider
---@field VirtualTextures TArray<URuntimeVirtualTexture>
local UPCGVirtualTextureDataProvider = {}



---@class UPCGVisualizeAttributeSettings : UPCGSettings
---@field AttributeSource FPCGAttributePropertyInputSelector
---@field CustomPrefixString FString
---@field bPrefixWithIndex boolean
---@field bPrefixWithAttributeName boolean
---@field LocalOffset FVector
---@field Color FColor
---@field Duration double
---@field PointLimit int32
---@field bVisualizeEnabled boolean
local UPCGVisualizeAttributeSettings = {}



---@class UPCGVolumeData : UPCGSpatialDataWithPointCache
---@field VoxelSize FVector
---@field Volume TWeakObjectPtr<AVolume>
---@field Bounds FBox
---@field StrictBounds FBox
local UPCGVolumeData = {}



---@class UPCGVolumeSamplerSettings : UPCGSettings
---@field VoxelSize FVector
---@field bUnbounded boolean
---@field PointSteepness float
local UPCGVolumeSamplerSettings = {}



---@class UPCGWaitLandscapeReadySettings : UPCGSettings
local UPCGWaitLandscapeReadySettings = {}


---@class UPCGWaitSettings : UPCGSettings
---@field WaitTimeInSeconds double
---@field WaitTimeInEngineFrames int64
---@field WaitTimeInRenderFrames int64
---@field bEndWaitWhenAllConditionsAreMet boolean
local UPCGWaitSettings = {}



---@class UPCGWorldQuerySettings : UPCGSettings
---@field QueryParams FPCGWorldVolumetricQueryParams
local UPCGWorldQuerySettings = {}



---@class UPCGWorldRayHitData : UPCGSurfaceData
---@field Bounds FBox
---@field CollisionShape FPCGCollisionShape
---@field QueryParams FPCGWorldRayHitQueryParams
---@field CachedLandscapeLayerNames TSet<FName>
---@field OriginatingObject FSoftObjectPath
---@field FilteredObjects TArray<FSoftObjectPath>
---@field World TWeakObjectPtr<UWorld>
---@field OriginatingComponent TWeakObjectPtr<UPCGComponent>
---@field ActorFilter FPCGWorldQueryActorFilterCache
local UPCGWorldRayHitData = {}



---@class UPCGWorldRayHitSettings : UPCGSettings
---@field CollisionShape FPCGCollisionShape
---@field QueryParams FPCGWorldRayHitQueryParams
local UPCGWorldRayHitSettings = {}



---@class UPCGWorldRaycastDataInterface : UPCGComputeDataInterface
local UPCGWorldRaycastDataInterface = {}


---@class UPCGWorldRaycastDataProvider : UPCGComputeDataProvider
local UPCGWorldRaycastDataProvider = {}


---@class UPCGWorldRaycastElementSettings : UPCGSettings
---@field CollisionShape FPCGCollisionShape
---@field RaycastMode EPCGWorldRaycastMode
---@field OriginInputAttribute FPCGAttributePropertyInputSelector
---@field bOverrideRayDirections boolean
---@field RayDirection FVector
---@field RayDirectionAttribute FPCGAttributePropertyInputSelector
---@field EndPointAttribute FPCGAttributePropertyInputSelector
---@field bOverrideRayLengths boolean
---@field RayLength double
---@field RayLengthAttribute FPCGAttributePropertyInputSelector
---@field WorldQueryParams FPCGWorldRaycastQueryParams
---@field bKeepOriginalPointOnMiss boolean
---@field bUnbounded boolean
---@field bGetTextureCoordinates boolean
---@field TextureCoordinatesChannelIndex int32
---@field bGetNormals boolean
local UPCGWorldRaycastElementSettings = {}



---@class UPCGWorldVolumetricData : UPCGVolumeData
---@field QueryParams FPCGWorldVolumetricQueryParams
---@field OriginatingObject FSoftObjectPath
---@field FilteredObjects TArray<FSoftObjectPath>
---@field World TWeakObjectPtr<UWorld>
---@field OriginatingComponent TWeakObjectPtr<UPCGComponent>
---@field ActorFilter FPCGWorldQueryActorFilterCache
local UPCGWorldVolumetricData = {}



---@class UPCGWriteDataIndexSettings : UPCGSettings
---@field bAddTag boolean
---@field IndexTag FString
---@field bAddAttribute boolean
---@field IndexAttribute FPCGAttributePropertyOutputSelector
local UPCGWriteDataIndexSettings = {}



