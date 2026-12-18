---@meta

---@class AMoviePipelineGameMode : AGameModeBase
local AMoviePipelineGameMode = {}


---@class FMovieGraphActorQueryEntry
---@field ActorToMatch TSoftObjectPtr<AActor>
---@field ComponentsToMatch TArray<TSoftObjectPtr<UActorComponent>>
local FMovieGraphActorQueryEntry = {}



---@class FMovieGraphBranch
---@field BranchName FName
local FMovieGraphBranch = {}



---@class FMovieGraphEvaluatedBranchConfig
---@field NamedNodes TMap<FString, FMovieGraphEvaluatedSettingsStack>
local FMovieGraphEvaluatedBranchConfig = {}



---@class FMovieGraphEvaluatedSettingsStack
---@field NodeInstances TArray<UMovieGraphNode>
local FMovieGraphEvaluatedSettingsStack = {}



---@class FMovieGraphEvaluationContext
---@field UserContext FMovieGraphTraversalContext
---@field VisitedNodesByOwningGraph TMap<UMovieGraphConfig, FMovieGraphEvaluationContext_VisitedNodeInfo>
---@field PinBeingFollowed UMovieGraphPin
---@field SubgraphStack TArray<UMovieGraphSubgraphNode>
---@field bCircularGraphReferenceFound boolean
---@field TraversalError FText
local FMovieGraphEvaluationContext = {}



---@class FMovieGraphEvaluationContext_VisitedNodeInfo
---@field VisitedNodes TSet<UMovieGraphNode>
local FMovieGraphEvaluationContext_VisitedNodeInfo = {}



---@class FMovieGraphEvaluationResult
---@field MatchingActors TSet<AActor>
---@field MatchingComponents TSet<UActorComponent>
local FMovieGraphEvaluationResult = {}



---@class FMovieGraphFilenameResolveParams
---@field RenderDataIdentifier FMovieGraphRenderDataIdentifier
---@field RootFrameNumber int32
---@field ShotFrameNumber int32
---@field RootFrameNumberRel int32
---@field ShotFrameNumberRel int32
---@field FileMetadata TMap<FString, FString>
---@field Version int32
---@field bForceRelativeFrameNumbers boolean
---@field FileNameOverride FString
---@field bEnsureAbsolutePath boolean
---@field InitializationTime FDateTime
---@field InitializationTimeOffset FTimespan
---@field ZeroPadFrameNumberCount int32
---@field FileNameFormatOverrides TMap<FString, FString>
---@field Job UMoviePipelineExecutorJob
---@field Shot UMoviePipelineExecutorShot
---@field EvaluatedConfig UMovieGraphEvaluatedConfig
---@field FrameNumberOffset int32
---@field DefaultFrameRate FFrameRate
local FMovieGraphFilenameResolveParams = {}



---@class FMovieGraphImagePreviewData
---@field Texture UTexture
---@field Identifier FMovieGraphRenderDataIdentifier
---@field bMultipleCameraNames boolean
---@field BannerMessages TArray<FMovieGraphPreviewBannerMessage>
local FMovieGraphImagePreviewData = {}



---@class FMovieGraphInitConfig
---@field RendererClass TSubclassOf<UMovieGraphRendererBase>
---@field DataSourceClass TSubclassOf<UMovieGraphDataSourceBase>
---@field AudioRendererClass TSubclassOf<UMovieGraphAudioRendererBase>
---@field bRenderViewport boolean
local FMovieGraphInitConfig = {}



---@class FMovieGraphMetadataAttribute
---@field Name FString
---@field Value FString
---@field bIsEnabled boolean
local FMovieGraphMetadataAttribute = {}



---@class FMovieGraphNamedResolution
---@field ProfileName FName
---@field Resolution FIntPoint
---@field Description FString
local FMovieGraphNamedResolution = {}



---@class FMovieGraphPinProperties
---@field Label FName
---@field Type EMovieGraphValueType
---@field TypeObject UObject
---@field bAllowMultipleConnections boolean
---@field bIsBranch boolean
---@field bIsWildcard boolean
---@field bIsBuiltIn boolean
local FMovieGraphPinProperties = {}



---@class FMovieGraphPostRenderImageSequencePlayOptions : FMovieGraphPostRenderVideoPlayOptions
---@field FrameRangeNotation EMovieGraphFrameRangeNotation
---@field PlaybackRange EMovieGraphImageSequencePlaybackRange
local FMovieGraphPostRenderImageSequencePlayOptions = {}



---@class FMovieGraphPostRenderSettings
---@field OutputTypePriorityOrder TArray<FString>
---@field OutputTypePlayback EMovieGraphOutputTypePlayback
---@field DirectoryOpenBehavior EMovieGraphDirectoryOpenBehavior
---@field PostRenderImageSequencePlayOptions FMovieGraphPostRenderImageSequencePlayOptions
---@field PostRenderAppleProResPlayOptions FMovieGraphPostRenderVideoPlayOptions
---@field PostRenderAvidDNxHRPlayOptions FMovieGraphPostRenderVideoPlayOptions
---@field PostRenderMP4PlayOptions FMovieGraphPostRenderVideoPlayOptions
local FMovieGraphPostRenderSettings = {}



---@class FMovieGraphPostRenderVideoPlayOptions
---@field PlaybackMethod EMovieGraphPlaybackMethod
---@field PlayerExecutable FFilePath
---@field AdditionalCommandLineArguments FString
---@field JobPlayback EMovieGraphJobPlaybackRange
---@field RenderLayerPlayback EMovieGraphRenderLayerPlaybackRange
local FMovieGraphPostRenderVideoPlayOptions = {}



---@class FMovieGraphPreviewBannerMessage
---@field Message FText
---@field TextColor FLinearColor
---@field BackgroundColor FLinearColor
local FMovieGraphPreviewBannerMessage = {}



---@class FMovieGraphPropertyInfo
---@field Name FName
---@field ContextMenuName FText
---@field PromotionName FName
---@field bIsDynamicProperty boolean
---@field ValueType EMovieGraphValueType
---@field ValueTypeObject UObject
---@field bIsPermanentlyExposed boolean
local FMovieGraphPropertyInfo = {}



---@class FMovieGraphPropertyReference
---@field AuxPropertyName FName
---@field PropertyClass TSubclassOf<AActor>
---@field ComponentClass TSubclassOf<UActorComponent>
---@field PropertyName FName
---@field ValueType EMovieGraphValueType
---@field ValueTypeObject UObject
local FMovieGraphPropertyReference = {}



---@class FMovieGraphRenderDataIdentifier
---@field RootBranchName FName
---@field LayerName FString
---@field RendererName FString
---@field SubResourceName FString
---@field CameraName FString
local FMovieGraphRenderDataIdentifier = {}



---@class FMovieGraphRenderLayerOutputData
---@field FilePaths TArray<FString>
---@field FrameTemplatedFilePaths TArray<FString>
---@field NodeTypeToFilePaths TMap<FSoftClassPath, FMovieGraphStringArray>
---@field RenderLayerIndex int32
local FMovieGraphRenderLayerOutputData = {}



---@class FMovieGraphRenderOutputData
---@field Shot TWeakObjectPtr<UMoviePipelineExecutorShot>
---@field RenderLayerData TMap<FMovieGraphRenderDataIdentifier, FMovieGraphRenderLayerOutputData>
local FMovieGraphRenderOutputData = {}



---@class FMovieGraphResolveArgs
---@field FilenameArguments TMap<FString, FString>
---@field FileMetadata TMap<FString, FString>
local FMovieGraphResolveArgs = {}



---@class FMovieGraphSequencePlaybackRangeBound
---@field Type EMovieGraphSequenceRangeType
---@field Value int32
local FMovieGraphSequencePlaybackRangeBound = {}



---@class FMovieGraphStringArray
---@field Array TArray<FString>
local FMovieGraphStringArray = {}



---@class FMovieGraphTimeStepData
---@field OutputFrameNumber int32
---@field ShotOutputFrameNumber int32
---@field RenderedFrameNumber int32
---@field FrameDeltaTime float
---@field WorldTimeDilation float
---@field bHasRelativeTimeBeenUsed boolean
---@field WorldSeconds float
---@field MotionBlurFraction float
---@field FrameRate FFrameRate
---@field TemporalSampleIndex int32
---@field TemporalSampleCount int32
---@field SpatialSampleIndex int32
---@field SpatialSampleCount int32
---@field bIsFirstTemporalSampleForFrame boolean
---@field bIsLastTemporalSampleForFrame boolean
---@field bDiscardOutput boolean
---@field bIsCameraCut boolean
---@field bRequiresAccumulator boolean
---@field EvaluatedConfig UMovieGraphEvaluatedConfig
---@field RootTimeCode FTimecode
---@field RootFrameNumber FFrameNumber
---@field ShotTimeCode FTimecode
---@field ShotFrameNumber FFrameNumber
local FMovieGraphTimeStepData = {}



---@class FMovieGraphTokenResolveContext
local FMovieGraphTokenResolveContext = {}


---@class FMovieGraphTraversalContext
---@field ShotIndex int32
---@field ShotCount int32
---@field Job UMoviePipelineExecutorJob
---@field Shot UMoviePipelineExecutorShot
---@field RootGraph UMovieGraphConfig
---@field RenderDataIdentifier FMovieGraphRenderDataIdentifier
---@field Time FMovieGraphTimeStepData
local FMovieGraphTraversalContext = {}



---@class FMovieGraphValueViewProperty
---@field PropertyName FName
---@field ValueType EMovieGraphValueType
---@field ValueTypeObject UObject
---@field MetaData TMap<FName, FString>
local FMovieGraphValueViewProperty = {}



---@class FMovieGraphVersioningSettings
---@field bAutoVersioning boolean
---@field VersionNumber int32
local FMovieGraphVersioningSettings = {}



---@class FMoviePipelineCameraCutInfo
local FMoviePipelineCameraCutInfo = {}


---@class FMoviePipelineConsoleVariableEntry
---@field Name FString
---@field Value float
---@field bIsEnabled boolean
local FMoviePipelineConsoleVariableEntry = {}



---@class FMoviePipelineFilenameResolveParams
---@field FrameNumber int32
---@field FrameNumberShot int32
---@field FrameNumberRel int32
---@field FrameNumberShotRel int32
---@field CameraNameOverride FString
---@field ShotNameOverride FString
---@field ZeroPadFrameNumberCount int32
---@field bForceRelativeFrameNumbers boolean
---@field FileNameOverride FString
---@field FileNameFormatOverrides TMap<FString, FString>
---@field FileMetadata TMap<FString, FString>
---@field InitializationTime FDateTime
---@field InitializationTimeOffset FTimespan
---@field InitializationVersion int32
---@field Job UMoviePipelineExecutorJob
---@field ShotOverride UMoviePipelineExecutorShot
---@field AdditionalFrameNumberOffset int32
local FMoviePipelineFilenameResolveParams = {}



---@class FMoviePipelineFormatArgs
---@field FilenameArguments TMap<FString, FString>
---@field FileMetadata TMap<FString, FString>
---@field InJob UMoviePipelineExecutorJob
local FMoviePipelineFormatArgs = {}



---@class FMoviePipelineOutputData
---@field Pipeline UMoviePipelineBase
---@field Job UMoviePipelineExecutorJob
---@field bSuccess boolean
---@field ShotData TArray<FMoviePipelineShotOutputData>
---@field GraphData TArray<FMovieGraphRenderOutputData>
local FMoviePipelineOutputData = {}



---@class FMoviePipelinePassIdentifier
---@field Name FString
---@field CameraName FString
local FMoviePipelinePassIdentifier = {}



---@class FMoviePipelineRenderPassOutputData
---@field FilePaths TArray<FString>
---@field FrameTemplatedFilePaths TArray<FString>
---@field SettingTypeToFilePaths TMap<FSoftClassPath, FMoviePipelineStringArray>
local FMoviePipelineRenderPassOutputData = {}



---@class FMoviePipelineSegmentWorkMetrics
---@field SegmentName FString
---@field OutputFrameIndex int32
---@field TotalOutputFrameCount int32
---@field OutputSubSampleIndex int32
---@field TotalSubSampleCount int32
---@field EngineWarmUpFrameIndex int32
---@field TotalEngineWarmUpFrameCount int32
local FMoviePipelineSegmentWorkMetrics = {}



---@class FMoviePipelineShotOutputData
---@field Shot TWeakObjectPtr<UMoviePipelineExecutorShot>
---@field RenderPassData TMap<FMoviePipelinePassIdentifier, FMoviePipelineRenderPassOutputData>
local FMoviePipelineShotOutputData = {}



---@class FMoviePipelineSidecarCamera
---@field BindingID FGuid
---@field Name FString
local FMoviePipelineSidecarCamera = {}



---@class FMoviePipelineStringArray
---@field Array TArray<FString>
local FMoviePipelineStringArray = {}



---@class IMovieGraphEvaluationNodeInjector : IInterface
local IMovieGraphEvaluationNodeInjector = {}

---@param InBranchName FName
---@param InEvaluatedConfig UMovieGraphEvaluatedConfig
---@param OutInjectedNodes TArray<UMovieGraphSettingNode>
function IMovieGraphEvaluationNodeInjector:InjectNodesPostEvaluation(InBranchName, InEvaluatedConfig, OutInjectedNodes) end


---@class IMovieGraphModifierNodeInterface : IInterface
local IMovieGraphModifierNodeInterface = {}

function IMovieGraphModifierNodeInterface:SupportsCollections() end
---@param InCollectionName FName
---@param bIsCollectionEnabled boolean
function IMovieGraphModifierNodeInterface:SetCollectionEnabled(InCollectionName, bIsCollectionEnabled) end
---@param InCollectionName FName
function IMovieGraphModifierNodeInterface:RemoveCollection(InCollectionName) end
---@param InCollectionName FName
function IMovieGraphModifierNodeInterface:IsCollectionEnabled(InCollectionName) end
function IMovieGraphModifierNodeInterface:GetAllModifiers() end
function IMovieGraphModifierNodeInterface:GetAllCollections() end
---@param InCollectionName FName
function IMovieGraphModifierNodeInterface:AddCollection(InCollectionName) end


---@class IMovieGraphPostRenderNode : IInterface
local IMovieGraphPostRenderNode = {}


---@class IMovieGraphTraversableObject : IInterface
local IMovieGraphTraversableObject = {}


---@class UMovieGraphApplyCVarPresetNode : UMovieGraphSettingNode
---@field bOverride_ConsoleVariablePreset boolean
---@field ConsoleVariablePreset TScriptInterface<IMovieSceneConsoleVariableTrackInterface>
local UMovieGraphApplyCVarPresetNode = {}



---@class UMovieGraphApplyViewportLookNode : UMovieGraphSettingNode
---@field bOverride_bOcio boolean
---@field bOverride_bShowFlags boolean
---@field bOverride_bViewMode boolean
---@field bOverride_bVisibility boolean
---@field bOcio boolean
---@field bShowFlags boolean
---@field bViewMode boolean
---@field bVisibility boolean
local UMovieGraphApplyViewportLookNode = {}



---@class UMovieGraphAudioOutputNode : UMovieGraphFileOutputNode
local UMovieGraphAudioOutputNode = {}


---@class UMovieGraphAudioRendererBase : UObject
local UMovieGraphAudioRendererBase = {}


---@class UMovieGraphBlueprintLibrary : UBlueprintFunctionLibrary
local UMovieGraphBlueprintLibrary = {}

---@param InParams FMovieGraphFilenameResolveParams
---@param bGetNextVersion boolean
function UMovieGraphBlueprintLibrary:ResolveVersionNumber(InParams, bGetNextVersion) end
---@param InFormatString FString
---@param InParams FMovieGraphFilenameResolveParams
---@param OutMergedFormatArgs FMovieGraphResolveArgs
function UMovieGraphBlueprintLibrary:ResolveFormatArguments(InFormatString, InParams, OutMergedFormatArgs) end
---@param InFormatString FString
---@param InParams FMovieGraphFilenameResolveParams
---@param OutMergedFormatArgs FMovieGraphResolveArgs
function UMovieGraphBlueprintLibrary:ResolveFilenameFormatArguments(InFormatString, InParams, OutMergedFormatArgs) end
---@param InResX int32
---@param InResY int32
function UMovieGraphBlueprintLibrary:NamedResolutionFromSize(InResX, InResY) end
---@param InResolutionProfileName FName
function UMovieGraphBlueprintLibrary:NamedResolutionFromProfile(InResolutionProfileName) end
---@param InResolutionProfileName FName
function UMovieGraphBlueprintLibrary:IsNamedResolutionValid(InResolutionProfileName) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetRootTimecode(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetRootFrameNumber(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetPipelineState(InMovieGraphPipeline) end
---@param InEvaluatedGraph UMovieGraphEvaluatedConfig
---@param DefaultOverscan float
---@param CameraAspectRatio float
function UMovieGraphBlueprintLibrary:GetOverscannedResolution(InEvaluatedGraph, DefaultOverscan, CameraAspectRatio) end
---@param InEvaluatedGraph UMovieGraphEvaluatedConfig
---@param DefaultOverscan float
---@param CameraAspectRatio float
function UMovieGraphBlueprintLibrary:GetOverscanCropRectangle(InEvaluatedGraph, DefaultOverscan, CameraAspectRatio) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param OutCurrentIndex int32
---@param OutTotalCount int32
function UMovieGraphBlueprintLibrary:GetOverallSegmentCounts(InMovieGraphPipeline, OutCurrentIndex, OutTotalCount) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param OutCurrentIndex int32
---@param OutTotalCount int32
function UMovieGraphBlueprintLibrary:GetOverallOutputFrames(InMovieGraphPipeline, OutCurrentIndex, OutTotalCount) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetJobName(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetJobInitializationTime(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetJobAuthor(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param OutEstimate FTimespan
function UMovieGraphBlueprintLibrary:GetEstimatedTimeRemaining(InMovieGraphPipeline, OutEstimate) end
---@param InEvaluatedGraph UMovieGraphEvaluatedConfig
---@param DefaultOverscan float
function UMovieGraphBlueprintLibrary:GetEffectiveOutputResolution(InEvaluatedGraph, DefaultOverscan) end
---@param InNode UMovieGraphGlobalOutputSettingNode
---@param InDefaultRate FFrameRate
function UMovieGraphBlueprintLibrary:GetEffectiveFrameRate(InNode, InDefaultRate) end
---@param InEvaluatedGraph UMovieGraphEvaluatedConfig
---@param CameraAspectRatio float
function UMovieGraphBlueprintLibrary:GetDesiredOutputResolution(InEvaluatedGraph, CameraAspectRatio) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCurrentVersionNumber(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCurrentShotTimecode(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCurrentShotFrameNumber(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCurrentSegmentWorkMetrics(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCurrentSegmentState(InMovieGraphPipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param OutOuterName FText
---@param OutInnerName FText
function UMovieGraphBlueprintLibrary:GetCurrentSegmentName(InMovieGraphPipeline, OutOuterName, OutInnerName) end
function UMovieGraphBlueprintLibrary:GetCurrentPlayWorld() end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param InCameraIndex int32
function UMovieGraphBlueprintLibrary:GetCurrentFocusDistance(InMovieGraphPipeline, InCameraIndex) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param InCameraIndex int32
function UMovieGraphBlueprintLibrary:GetCurrentFocalLength(InMovieGraphPipeline, InCameraIndex) end
---@param InMoviePipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCurrentExecutorShot(InMoviePipeline) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param InCameraIndex int32
function UMovieGraphBlueprintLibrary:GetCurrentCineCamera(InMovieGraphPipeline, InCameraIndex) end
---@param InMovieGraphPipeline UMovieGraphPipeline
---@param InCameraIndex int32
function UMovieGraphBlueprintLibrary:GetCurrentAperture(InMovieGraphPipeline, InCameraIndex) end
---@param InPipeline UMovieGraphPipeline
function UMovieGraphBlueprintLibrary:GetCompletionPercentage(InPipeline) end
---@param InEvaluatedGraph UMovieGraphEvaluatedConfig
---@param DefaultOverscan float
---@param CameraAspectRatio float
function UMovieGraphBlueprintLibrary:GetBackbufferResolution(InEvaluatedGraph, DefaultOverscan, CameraAspectRatio) end


---@class UMovieGraphBranchNode : UMovieGraphNode
local UMovieGraphBranchNode = {}


---@class UMovieGraphBurnInNode : UMovieGraphWidgetRendererBaseNode
---@field bOverride_BurnInClass boolean
---@field BurnInClass FSoftClassPath
---@field BurnInWidgetInstances TMap<UClass, UMovieGraphBurnInWidget>
local UMovieGraphBurnInNode = {}



---@class UMovieGraphBurnInWidget : UUserWidget
local UMovieGraphBurnInWidget = {}

---@param InGraphPipeline UMovieGraphPipeline
---@param InEvaluatedConfig UMovieGraphEvaluatedConfig
---@param InCameraIndex int32
---@param CameraName FString
function UMovieGraphBurnInWidget:UpdateForGraph(InGraphPipeline, InEvaluatedConfig, InCameraIndex, CameraName) end


---@class UMovieGraphCameraSettingNode : UMovieGraphSettingNode
---@field bOverride_ShutterTiming boolean
---@field bOverride_OverscanPercentage boolean
---@field bOverride_bRenderAllCameras boolean
---@field ShutterTiming EMoviePipelineShutterTiming
---@field OverscanPercentage float
---@field bRenderAllCameras boolean
local UMovieGraphCameraSettingNode = {}



---@class UMovieGraphCollection : UObject
---@field CollectionName FString
---@field ConditionGroups TArray<UMovieGraphConditionGroup>
local UMovieGraphCollection = {}

---@param InName FString
function UMovieGraphCollection:SetCollectionName(InName) end
---@param InConditionGroup UMovieGraphConditionGroup
function UMovieGraphCollection:RemoveConditionGroup(InConditionGroup) end
---@param InConditionGroup UMovieGraphConditionGroup
---@param NewIndex int32
function UMovieGraphCollection:MoveConditionGroupToIndex(InConditionGroup, NewIndex) end
function UMovieGraphCollection:GetConditionGroups() end
function UMovieGraphCollection:GetCollectionName() end
---@param InWorld UWorld
function UMovieGraphCollection:EvaluateActorsAndComponents(InWorld) end
---@param InWorld UWorld
function UMovieGraphCollection:Evaluate(InWorld) end
function UMovieGraphCollection:AddConditionGroup() end


---@class UMovieGraphCollectionModifier : UMovieGraphModifierBase
---@field Collections TArray<UMovieGraphCollection>
local UMovieGraphCollectionModifier = {}

---@param InCollections TArray<UMovieGraphCollection>
function UMovieGraphCollectionModifier:SetCollections(InCollections) end
function UMovieGraphCollectionModifier:GetCollections() end
---@param Collection UMovieGraphCollection
function UMovieGraphCollectionModifier:AddCollection(Collection) end


---@class UMovieGraphCollectionNode : UMovieGraphSettingNode
---@field bOverride_Collection boolean
---@field Collection UMovieGraphCollection
local UMovieGraphCollectionNode = {}



---@class UMovieGraphCommandLineEncoderNode : UMovieGraphSettingNode
---@field bOverride_FileNameFormat boolean
---@field bOverride_bDeleteSourceFiles boolean
---@field bOverride_bSkipEncodeOnRenderCanceled boolean
---@field bOverride_VideoCodec boolean
---@field bOverride_AudioCodec boolean
---@field bOverride_OutputFileExtension boolean
---@field bOverride_CommandLineFormat boolean
---@field bOverride_VideoInputStringFormat boolean
---@field bOverride_AudioInputStringFormat boolean
---@field bOverride_EncodeSettings boolean
---@field bOverride_bRetainInputTextFiles boolean
---@field FileNameFormat FString
---@field bDeleteSourceFiles boolean
---@field bSkipEncodeOnRenderCanceled boolean
---@field VideoCodec FString
---@field AudioCodec FString
---@field OutputFileExtension FString
---@field CommandLineFormat FString
---@field VideoInputStringFormat FString
---@field AudioInputStringFormat FString
---@field EncodeSettings FString
---@field bRetainInputTextFiles boolean
local UMovieGraphCommandLineEncoderNode = {}



---@class UMovieGraphConditionGroup : UObject
---@field ID FGuid
---@field OpType EMovieGraphConditionGroupOpType
---@field Queries TArray<UMovieGraphConditionGroupQueryBase>
---@field QueryResult FMovieGraphEvaluationResult
---@field EvaluationResult FMovieGraphEvaluationResult
local UMovieGraphConditionGroup = {}

---@param OperationType EMovieGraphConditionGroupOpType
function UMovieGraphConditionGroup:SetOperationType(OperationType) end
---@param InQuery UMovieGraphConditionGroupQueryBase
function UMovieGraphConditionGroup:RemoveQuery(InQuery) end
---@param InQuery UMovieGraphConditionGroupQueryBase
---@param NewIndex int32
function UMovieGraphConditionGroup:MoveQueryToIndex(InQuery, NewIndex) end
function UMovieGraphConditionGroup:IsFirstConditionGroup() end
function UMovieGraphConditionGroup:GetQueries() end
function UMovieGraphConditionGroup:GetOperationType() end
---@param InWorld UWorld
function UMovieGraphConditionGroup:EvaluateActorsAndComponents(InWorld) end
---@param InWorld UWorld
function UMovieGraphConditionGroup:Evaluate(InWorld) end
---@param QueryIndex int32
function UMovieGraphConditionGroup:DuplicateQuery(QueryIndex) end
---@param InQueryType TSubclassOf<UMovieGraphConditionGroupQueryBase>
---@param InsertIndex int32
function UMovieGraphConditionGroup:AddQuery(InQueryType, InsertIndex) end


---@class UMovieGraphConditionGroupQueryBase : UObject
---@field OpType EMovieGraphConditionGroupQueryOpType
---@field bIsEnabled boolean
local UMovieGraphConditionGroupQueryBase = {}

function UMovieGraphConditionGroupQueryBase:ShouldHidePropertyNames() end
function UMovieGraphConditionGroupQueryBase:ShouldEvaluateComponents() end
---@param OperationType EMovieGraphConditionGroupQueryOpType
function UMovieGraphConditionGroupQueryBase:SetOperationType(OperationType) end
---@param bEnabled boolean
function UMovieGraphConditionGroupQueryBase:SetEnabled(bEnabled) end
function UMovieGraphConditionGroupQueryBase:IsFirstConditionGroupQuery() end
function UMovieGraphConditionGroupQueryBase:IsEnabled() end
function UMovieGraphConditionGroupQueryBase:IsEditorOnlyQuery() end
function UMovieGraphConditionGroupQueryBase:GetOperationType() end
---@param InActorsToQuery TArray<AActor>
---@param InWorld UWorld
---@param OutMatchingActors TSet<AActor>
---@param OutMatchingComponents TSet<UActorComponent>
function UMovieGraphConditionGroupQueryBase:EvaluateActorsAndComponents(InActorsToQuery, InWorld, OutMatchingActors, OutMatchingComponents) end
---@param InActorsToQuery TArray<AActor>
---@param InWorld UWorld
---@param OutMatchingActors TSet<AActor>
function UMovieGraphConditionGroupQueryBase:Evaluate(InActorsToQuery, InWorld, OutMatchingActors) end


---@class UMovieGraphConditionGroupQuery_Actor : UMovieGraphConditionGroupQueryBase
---@field ActorsToMatch TArray<TSoftObjectPtr<AActor>>
---@field ActorsAndComponentsToMatch TArray<FMovieGraphActorQueryEntry>
local UMovieGraphConditionGroupQuery_Actor = {}



---@class UMovieGraphConditionGroupQuery_ActorLayer : UMovieGraphConditionGroupQueryBase
---@field LayerNames TArray<FName>
local UMovieGraphConditionGroupQuery_ActorLayer = {}



---@class UMovieGraphConditionGroupQuery_ActorName : UMovieGraphConditionGroupQueryBase
---@field WildcardSearch FString
local UMovieGraphConditionGroupQuery_ActorName = {}



---@class UMovieGraphConditionGroupQuery_ActorTagName : UMovieGraphConditionGroupQueryBase
---@field TagsToMatch FString
local UMovieGraphConditionGroupQuery_ActorTagName = {}



---@class UMovieGraphConditionGroupQuery_ActorType : UMovieGraphConditionGroupQueryBase
---@field ActorTypes TArray<UClass>
local UMovieGraphConditionGroupQuery_ActorType = {}



---@class UMovieGraphConditionGroupQuery_ComponentName : UMovieGraphConditionGroupQueryBase
---@field ComponentNames FString
---@field bOnlyMatchComponents boolean
local UMovieGraphConditionGroupQuery_ComponentName = {}



---@class UMovieGraphConditionGroupQuery_ComponentTagName : UMovieGraphConditionGroupQueryBase
---@field TagsToMatch FString
---@field bOnlyMatchComponents boolean
local UMovieGraphConditionGroupQuery_ComponentTagName = {}



---@class UMovieGraphConditionGroupQuery_ComponentType : UMovieGraphConditionGroupQueryBase
---@field ComponentTypes TArray<UClass>
---@field bOnlyMatchComponents boolean
local UMovieGraphConditionGroupQuery_ComponentType = {}



---@class UMovieGraphConditionGroupQuery_DataLayer : UMovieGraphConditionGroupQueryBase
---@field DataLayers TArray<TSoftObjectPtr<UDataLayerAsset>>
local UMovieGraphConditionGroupQuery_DataLayer = {}



---@class UMovieGraphConditionGroupQuery_EditorFolder : UMovieGraphConditionGroupQueryBase
---@field FolderPaths TArray<FName>
local UMovieGraphConditionGroupQuery_EditorFolder = {}



---@class UMovieGraphConditionGroupQuery_IsSpawnable : UMovieGraphConditionGroupQueryBase
---@field bIsSpawnable boolean
local UMovieGraphConditionGroupQuery_IsSpawnable = {}



---@class UMovieGraphConditionGroupQuery_LightActorType : UMovieGraphConditionGroupQueryBase
---@field EnabledLightActorTypes TArray<UClass>
local UMovieGraphConditionGroupQuery_LightActorType = {}

---@param InLightActorType UClass
---@param bNewEnableState boolean
function UMovieGraphConditionGroupQuery_LightActorType:SetEnableStateForLightType(InLightActorType, bNewEnableState) end
---@param InLightActorType UClass
function UMovieGraphConditionGroupQuery_LightActorType:GetEnableStateForLightType(InLightActorType) end


---@class UMovieGraphConditionGroupQuery_Sublevel : UMovieGraphConditionGroupQueryBase
---@field Sublevels TArray<TSoftObjectPtr<UWorld>>
local UMovieGraphConditionGroupQuery_Sublevel = {}



---@class UMovieGraphConfig : UObject
---@field AllNodes TArray<UMovieGraphNode>
---@field InputNode UMovieGraphNode
---@field OutputNode UMovieGraphNode
---@field Variables TArray<UMovieGraphVariable>
---@field GlobalVariables TArray<UMovieGraphGlobalVariable>
---@field Inputs TArray<UMovieGraphInput>
---@field Outputs TArray<UMovieGraphOutput>
local UMovieGraphConfig = {}

---@param InPipeline UMovieGraphPipeline
function UMovieGraphConfig:UpdateGlobalVariableValues(InPipeline) end
---@param InNode UMovieGraphNode
---@param InPinName FName
function UMovieGraphConfig:RemoveOutboundEdges(InNode, InPinName) end
---@param InNodes TArray<UMovieGraphNode>
function UMovieGraphConfig:RemoveNodes(InNodes) end
---@param InNode UMovieGraphNode
function UMovieGraphConfig:RemoveNode(InNode) end
---@param FromNode UMovieGraphNode
---@param FromPinName FName
---@param ToNode UMovieGraphNode
---@param ToPinName FName
function UMovieGraphConfig:RemoveLabeledEdge(FromNode, FromPinName, ToNode, ToPinName) end
---@param InNode UMovieGraphNode
---@param InPinName FName
function UMovieGraphConfig:RemoveInboundEdges(InNode, InPinName) end
---@param InNode UMovieGraphNode
function UMovieGraphConfig:RemoveAllOutboundEdges(InNode) end
---@param InNode UMovieGraphNode
function UMovieGraphConfig:RemoveAllInboundEdges(InNode) end
---@param InTargetVariable UMovieGraphVariable
---@param NewIndex int32
function UMovieGraphConfig:MoveVariableToIndex(InTargetVariable, NewIndex) end
---@param InTargetVariable UMovieGraphVariable
---@param InBeforeVariable UMovieGraphVariable
function UMovieGraphConfig:MoveVariableBefore(InTargetVariable, InBeforeVariable) end
---@param InCategoryToMove FString
---@param InCategoryBefore FString
function UMovieGraphConfig:MoveCategoryBefore(InCategoryToMove, InCategoryBefore) end
---@param InTargetNode UMovieGraphNode
---@param InNodeClass TSubclassOf<UMovieGraphNode>
---@param InTargetPinLabel FName
function UMovieGraphConfig:InsertBefore(InTargetNode, InNodeClass, InTargetPinLabel) end
---@param InTargetNode UMovieGraphNode
---@param InNodeClass TSubclassOf<UMovieGraphNode>
---@param InTargetPinLabel FName
function UMovieGraphConfig:InsertAfter(InTargetNode, InNodeClass, InTargetPinLabel) end
---@param bIncludeGlobal boolean
function UMovieGraphConfig:GetVariables(bIncludeGlobal) end
---@param InVariableName FString
function UMovieGraphConfig:GetVariableByName(InVariableName) end
---@param InGuid FGuid
function UMovieGraphConfig:GetVariableByGuid(InGuid) end
---@param FromNode UMovieGraphNode
---@param FromPin UMovieGraphPin
---@param bStopAtSubgraph boolean
function UMovieGraphConfig:GetUpstreamBranchNames(FromNode, FromPin, bStopAtSubgraph) end
function UMovieGraphConfig:GetOutputs() end
function UMovieGraphConfig:GetOutputNode() end
---@param OutOutputDirectory FString
function UMovieGraphConfig:GetOutputDirectory(OutOutputDirectory) end
---@param ScriptTag FString
---@param OptionalClassFilter UClass
---@param OptionalBranchFilter FName
---@param bExactMatch boolean
function UMovieGraphConfig:GetNodesForTag(ScriptTag, OptionalClassFilter, OptionalBranchFilter, bExactMatch) end
---@param InClass UClass
---@param InBranchName FName
---@param bExactMatch boolean
function UMovieGraphConfig:GetNodesForBranch(InClass, InBranchName, bExactMatch) end
---@param ScriptTag FString
---@param OptionalClassFilter UClass
---@param OptionalBranchFilter FName
---@param bExactMatch boolean
function UMovieGraphConfig:GetNodeForTag(ScriptTag, OptionalClassFilter, OptionalBranchFilter, bExactMatch) end
---@param InClass UClass
---@param InBranchName FName
---@param bExactMatch boolean
function UMovieGraphConfig:GetNodeForBranch(InClass, InBranchName, bExactMatch) end
function UMovieGraphConfig:GetInputs() end
function UMovieGraphConfig:GetInputNode() end
---@param FromNode UMovieGraphNode
---@param FromPin UMovieGraphPin
---@param bStopAtSubgraph boolean
function UMovieGraphConfig:GetDownstreamBranchNames(FromNode, FromPin, bStopAtSubgraph) end
function UMovieGraphConfig:GetBranchNames() end
---@param OutSubgraphs TSet<UMovieGraphConfig>
function UMovieGraphConfig:GetAllContainedSubgraphs(OutSubgraphs) end
---@param InVariableToDuplicate UMovieGraphVariable
function UMovieGraphConfig:DuplicateVariable(InVariableToDuplicate) end
---@param MemberToDelete UMovieGraphMember
function UMovieGraphConfig:DeleteMember(MemberToDelete) end
---@param InClass TSubclassOf<UMovieGraphNode>
function UMovieGraphConfig:CreateNodeByClass(InClass) end
---@param InContext FMovieGraphTraversalContext
---@param OutError FString
function UMovieGraphConfig:CreateFlattenedGraph(InContext, OutError) end
---@param InCustomBaseName FName
function UMovieGraphConfig:AddVariable(InCustomBaseName) end
---@param InBaseName FText
function UMovieGraphConfig:AddOutput(InBaseName) end
---@param FromNode UMovieGraphNode
---@param FromPinLabel FName
---@param ToNode UMovieGraphNode
---@param ToPinLabel FName
function UMovieGraphConfig:AddLabeledEdge(FromNode, FromPinLabel, ToNode, ToPinLabel) end
---@param InBaseName FText
function UMovieGraphConfig:AddInput(InBaseName) end


---@class UMovieGraphCoreTimeStep : UMovieGraphTimeStepBase
---@field CurrentTimeStepData FMovieGraphTimeStepData
local UMovieGraphCoreTimeStep = {}



---@class UMovieGraphDataSourceBase : UObject
local UMovieGraphDataSourceBase = {}


---@class UMovieGraphDebugSettingNode : UMovieGraphSettingNode
---@field bOverride_bCaptureFramesWithRenderDoc boolean
---@field bOverride_RenderDocCaptureFrame boolean
---@field bOverride_bCaptureUnrealInsightsTrace boolean
---@field bOverride_UnrealInsightsTraceFileNameFormat boolean
---@field bOverride_bCaptureFramesWithDumpGpu boolean
---@field bOverride_DumpGpuCaptureFrameStart boolean
---@field bOverride_DumpGpuCaptureFrameStop boolean
---@field bOverride_DumpGpuCaptureFilePathFormat boolean
---@field bOverride_DumpGpuCaptureUnifiedPassResourceFilters boolean
---@field bCaptureFramesWithRenderDoc boolean
---@field RenderDocCaptureFrame int32
---@field bCaptureUnrealInsightsTrace boolean
---@field UnrealInsightsTraceFileNameFormat FString
---@field bCaptureFramesWithDumpGpu boolean
---@field DumpGpuCaptureFrameStart int32
---@field DumpGpuCaptureFrameStop int32
---@field DumpGpuCaptureFilePathFormat FString
---@field DumpGpuCaptureUnifiedPassResourceFilters FString
local UMovieGraphDebugSettingNode = {}



---@class UMovieGraphDefaultAudioRenderer : UMovieGraphAudioRendererBase
local UMovieGraphDefaultAudioRenderer = {}


---@class UMovieGraphDefaultRenderer : UMovieGraphRendererBase
---@field RenderPassesInUse TArray<UMovieGraphRenderPassNode>
local UMovieGraphDefaultRenderer = {}



---@class UMovieGraphEdge : UObject
---@field InputPin UMovieGraphPin
---@field OutputPin UMovieGraphPin
local UMovieGraphEdge = {}



---@class UMovieGraphEngineTimeStep : UEngineCustomTimeStep
local UMovieGraphEngineTimeStep = {}


---@class UMovieGraphEvaluatedConfig : UObject
---@field BranchConfigMapping TMap<FName, FMovieGraphEvaluatedBranchConfig>
local UMovieGraphEvaluatedConfig = {}

---@param InVariableName FString
---@param OutVariableValue UMovieGraphValueContainer
function UMovieGraphEvaluatedConfig:GetVariableValueByName(InVariableName, OutVariableValue) end
---@param InVariableName FString
---@param InDefaultValue FString
---@param OutVariableValue FString
function UMovieGraphEvaluatedConfig:GetVariableStringValueByName(InVariableName, InDefaultValue, OutVariableValue) end
---@param InClass UClass
---@param InBranchName FName
---@param bIncludeCDOs boolean
---@param bExactMatch boolean
function UMovieGraphEvaluatedConfig:GetSettingsForBranch(InClass, InBranchName, bIncludeCDOs, bExactMatch) end
---@param InClass UClass
---@param InBranchName FName
---@param bIncludeCDOs boolean
---@param bExactMatch boolean
function UMovieGraphEvaluatedConfig:GetSettingForBranch(InClass, InBranchName, bIncludeCDOs, bExactMatch) end
function UMovieGraphEvaluatedConfig:GetEvaluatedGraphs() end
function UMovieGraphEvaluatedConfig:GetBranchNames() end


---@class UMovieGraphExecuteScriptNode : UMovieGraphSettingNode
---@field bOverride_Script boolean
---@field bOverride_EditorAndRuntimeScript boolean
---@field bOverride_Mode boolean
---@field Script FSoftClassPath
---@field Mode EMovieGraphExecuteScriptMode
---@field EditorAndRuntimeScript FSoftClassPath
local UMovieGraphExecuteScriptNode = {}



---@class UMovieGraphFileOutputNode : UMovieGraphSettingNode
---@field bOverride_FileNameFormat boolean
---@field FileNameFormat FString
local UMovieGraphFileOutputNode = {}



---@class UMovieGraphFixedValueView : UMovieGraphValueView
local UMovieGraphFixedValueView = {}


---@class UMovieGraphGlobalGameOverridesNode : UMovieGraphSettingNode
---@field bOverride_GameModeOverride boolean
---@field bOverride_SoftGameModeOverride boolean
---@field bOverride_ScalabilityQualityLevel boolean
---@field bOverride_bDisableTextureStreaming boolean
---@field bOverride_bDisableLODs boolean
---@field bOverride_bDisableHLODs boolean
---@field bOverride_bFlushLevelStreaming boolean
---@field bOverride_bFlushAssetCompiler boolean
---@field bOverride_bFlushShaderCompiler boolean
---@field bOverride_bFlushGrassStreaming boolean
---@field bOverride_bFlushStreamingManagers boolean
---@field bOverride_VirtualTextureFeedbackFactor boolean
---@field bOverride_bRebuildLumenSceneBetweenRenderLayers boolean
---@field GameModeOverride TSubclassOf<AGameModeBase>
---@field SoftGameModeOverride TSoftClassPtr<AGameModeBase>
---@field ScalabilityQualityLevel EMovieGraphScalabilityQualityLevel
---@field bDisableTextureStreaming boolean
---@field bDisableLODs boolean
---@field bDisableHLODs boolean
---@field bFlushLevelStreaming boolean
---@field bFlushAssetCompiler boolean
---@field bFlushShaderCompiler boolean
---@field bFlushGrassStreaming boolean
---@field bFlushStreamingManagers boolean
---@field VirtualTextureFeedbackFactor int32
---@field bRebuildLumenSceneBetweenRenderLayers boolean
local UMovieGraphGlobalGameOverridesNode = {}



---@class UMovieGraphGlobalOutputSettingNode : UMovieGraphSettingNode
---@field bOverride_OutputDirectory boolean
---@field bOverride_OutputResolution boolean
---@field bOverride_AdaptResolution boolean
---@field bOverride_OutputFrameRate boolean
---@field bOverride_bOverwriteExistingOutput boolean
---@field bOverride_ZeroPadFrameNumbers boolean
---@field bOverride_FrameNumberOffset boolean
---@field bOverride_HandleFrameCount boolean
---@field bOverride_CustomPlaybackRangeStartFrame boolean
---@field bOverride_CustomPlaybackRangeEndFrame boolean
---@field bOverride_CustomPlaybackRangeStart boolean
---@field bOverride_CustomPlaybackRangeEnd boolean
---@field bOverride_CustomTimecodeStart boolean
---@field bOverride_bDropFrameTimecode boolean
---@field bOverride_VersioningSettings boolean
---@field bOverride_bFlushDiskWritesPerShot boolean
---@field OutputDirectory FDirectoryPath
---@field OutputResolution FMovieGraphNamedResolution
---@field AdaptResolution EMovieGraphAspectRatioAdaptBehavior
---@field OutputFrameRate FFrameRate
---@field bOverwriteExistingOutput boolean
---@field ZeroPadFrameNumbers int32
---@field FrameNumberOffset int32
---@field HandleFrameCount int32
---@field CustomPlaybackRangeStart FMovieGraphSequencePlaybackRangeBound
---@field CustomPlaybackRangeEnd FMovieGraphSequencePlaybackRangeBound
---@field CustomTimecodeStart FTimecode
---@field bDropFrameTimecode boolean
---@field VersioningSettings FMovieGraphVersioningSettings
---@field bFlushDiskWritesPerShot boolean
---@field CustomPlaybackRangeStartFrame int32
---@field CustomPlaybackRangeEndFrame int32
local UMovieGraphGlobalOutputSettingNode = {}



---@class UMovieGraphGlobalVariable : UMovieGraphVariable
local UMovieGraphGlobalVariable = {}


---@class UMovieGraphGlobalVariable_CameraName : UMovieGraphGlobalVariable
local UMovieGraphGlobalVariable_CameraName = {}


---@class UMovieGraphGlobalVariable_FrameNumber : UMovieGraphGlobalVariable
local UMovieGraphGlobalVariable_FrameNumber = {}


---@class UMovieGraphGlobalVariable_SequenceName : UMovieGraphGlobalVariable
local UMovieGraphGlobalVariable_SequenceName = {}


---@class UMovieGraphGlobalVariable_ShotName : UMovieGraphGlobalVariable
local UMovieGraphGlobalVariable_ShotName = {}


---@class UMovieGraphInput : UMovieGraphInterfaceBase
local UMovieGraphInput = {}


---@class UMovieGraphInputNode : UMovieGraphNode
local UMovieGraphInputNode = {}


---@class UMovieGraphInterfaceBase : UMovieGraphMember
---@field bIsBranch boolean
local UMovieGraphInterfaceBase = {}



---@class UMovieGraphLightModifierNode : UMovieGraphSettingNode
---@field bOverride_ModifierName boolean
---@field bOverride_DirectionalLightIntensity boolean
---@field bOverride_SkyLightIntensityScale boolean
---@field bOverride_IntensityMethod boolean
---@field bOverride_Intensity boolean
---@field bOverride_PointLightIntensity boolean
---@field bOverride_PointLightIntensityUnits boolean
---@field bOverride_RectLightIntensity boolean
---@field bOverride_RectLightIntensityUnits boolean
---@field bOverride_SpotLightIntensity boolean
---@field bOverride_SpotLightIntensityUnits boolean
---@field bOverride_IntensityUnits boolean
---@field bOverride_LightColor boolean
---@field bOverride_bAffectsWorld boolean
---@field bOverride_CastShadows boolean
---@field bOverride_IndirectLightingIntensity boolean
---@field bOverride_VolumetricScatteringIntensity boolean
---@field bOverride_LightingChannels boolean
---@field bOverride_SamplesPerPixel boolean
---@field ModifierName FString
---@field DirectionalLightIntensity float
---@field SkyLightIntensityScale float
---@field IntensityMethod EMovieGraphLightModifierIntensityMethod
---@field Intensity float
---@field PointLightIntensity float
---@field PointLightIntensityUnits ELightUnits
---@field RectLightIntensity float
---@field RectLightIntensityUnits ELightUnits
---@field SpotLightIntensity float
---@field SpotLightIntensityUnits ELightUnits
---@field IntensityUnits ELightUnits
---@field LightColor FColor
---@field bAffectsWorld boolean
---@field CastShadows boolean
---@field IndirectLightingIntensity float
---@field VolumetricScatteringIntensity float
---@field LightingChannels FLightingChannels
---@field SamplesPerPixel int32
---@field bOverride_Collections boolean
---@field bOverride_CustomPropertyInfo boolean
---@field Collections TArray<FName>
---@field Modifier UMovieGraphPropertyModifier
---@field CustomPropertyInfo TMap<FName, FMovieGraphPropertyReference>
local UMovieGraphLightModifierNode = {}

---@param InLightComponentClass UClass
---@param InPropertyName FName
---@param bIsOverridden boolean
function UMovieGraphLightModifierNode:UpdateCustomLightPropertyOverrideState(InLightComponentClass, InPropertyName, bIsOverridden) end
---@param InLightComponentClass UClass
---@param InPropertyName FName
function UMovieGraphLightModifierNode:RemoveCustomLightProperty(InLightComponentClass, InPropertyName) end
---@param InLightComponentClass UClass
---@param InPropertyName FName
function UMovieGraphLightModifierNode:IsCustomLightPropertyOverridden(InLightComponentClass, InPropertyName) end
---@param InLightComponentClass UClass
---@param InPropertyName FName
function UMovieGraphLightModifierNode:HasCustomLightProperty(InLightComponentClass, InPropertyName) end
function UMovieGraphLightModifierNode:GetNumCustomLightProperties() end
---@param InLightComponentClass UClass
---@param InPropertyName FName
function UMovieGraphLightModifierNode:AddCustomLightProperty(InLightComponentClass, InPropertyName) end


---@class UMovieGraphLinearTimeStep : UMovieGraphCoreTimeStep
local UMovieGraphLinearTimeStep = {}


---@class UMovieGraphMaterialModifier : UMovieGraphCollectionModifier
---@field bOverride_Material boolean
---@field Material TSoftObjectPtr<UMaterialInterface>
local UMovieGraphMaterialModifier = {}

---@param InMaterial TSoftObjectPtr<UMaterialInterface>
function UMovieGraphMaterialModifier:SetMaterial(InMaterial) end


---@class UMovieGraphMaterialParameterCollectionModifier : UMovieGraphModifierBase
---@field MaterialParameterCollection TSoftObjectPtr<UMaterialParameterCollection>
---@field ScalarParameterUpdates TMap<FName, float>
---@field VectorParameterUpdates TMap<FName, FLinearColor>
---@field CachedWorld TWeakObjectPtr<UWorld>
local UMovieGraphMaterialParameterCollectionModifier = {}

function UMovieGraphMaterialParameterCollectionModifier:ClearParameterValues() end


---@class UMovieGraphMaterialParameterCollectionModifierNode : UMovieGraphSettingNode
---@field bOverride_MaterialParameterCollection boolean
---@field MaterialParameterCollection TSoftObjectPtr<UMaterialParameterCollection>
---@field Modifier UMovieGraphMaterialParameterCollectionModifier
local UMovieGraphMaterialParameterCollectionModifierNode = {}



---@class UMovieGraphMember : UMovieGraphValueContainer
---@field Description FString
---@field Name FString
---@field Guid FGuid
---@field bIsEditable boolean
local UMovieGraphMember = {}

---@param InNewName FString
function UMovieGraphMember:SetMemberName(InNewName) end
function UMovieGraphMember:IsEditable() end
function UMovieGraphMember:IsDeletable() end
function UMovieGraphMember:GetMemberName() end
function UMovieGraphMember:GetGuid() end
---@param InNewName FText
---@param OutError FText
function UMovieGraphMember:CanRename(InNewName, OutError) end


---@class UMovieGraphMergeableModifierContainer : UObject
---@field Modifiers TArray<UMovieGraphCollectionModifier>
local UMovieGraphMergeableModifierContainer = {}



---@class UMovieGraphMetadataAttributeCollection : UObject
---@field MetadataAttributes TArray<FMovieGraphMetadataAttribute>
local UMovieGraphMetadataAttributeCollection = {}



---@class UMovieGraphModifierBase : UObject
local UMovieGraphModifierBase = {}

function UMovieGraphModifierBase:UndoModifier() end
function UMovieGraphModifierBase:GetModifierName() end
---@param World UWorld
function UMovieGraphModifierBase:ApplyModifier(World) end


---@class UMovieGraphModifierNode : UMovieGraphSettingNode
---@field bOverride_ModifierName boolean
---@field ModifierName FString
---@field bOverride_Collections boolean
---@field bOverride_ModifiersContainer boolean
---@field bOverride_DisabledCollections boolean
---@field Collections TArray<FName>
---@field ModifiersContainer UMovieGraphMergeableModifierContainer
---@field DisabledCollections TSet<FName>
local UMovieGraphModifierNode = {}

---@param ModifierType TSubclassOf<UMovieGraphCollectionModifier>
function UMovieGraphModifierNode:RemoveModifier(ModifierType) end
function UMovieGraphModifierNode:GetModifiers() end
---@param ModifierType TSubclassOf<UMovieGraphCollectionModifier>
function UMovieGraphModifierNode:GetModifier(ModifierType) end
function UMovieGraphModifierNode:GetCollections() end
---@param ModifierType TSubclassOf<UMovieGraphCollectionModifier>
function UMovieGraphModifierNode:AddModifier(ModifierType) end


---@class UMovieGraphMultiValueContainer : UObject
---@field ValuesView UMovieGraphMutableValueView
---@field Values FInstancedPropertyBag
local UMovieGraphMultiValueContainer = {}

---@param InPropertyName FName
---@param ValueTypeObject UObject
function UMovieGraphMultiValueContainer:SetValueTypeObject(InPropertyName, ValueTypeObject) end
---@param InPropertyName FName
---@param ValueType EMovieGraphValueType
---@param InValueTypeObject UObject
function UMovieGraphMultiValueContainer:SetValueType(InPropertyName, ValueType, InValueTypeObject) end
---@param InPropertyName FName
---@param InValue FText
function UMovieGraphMultiValueContainer:SetValueText(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue FString
function UMovieGraphMultiValueContainer:SetValueString(InPropertyName, InValue) end
---@param InPropertyName FName
---@param NewValue FString
function UMovieGraphMultiValueContainer:SetValueSerializedString(InPropertyName, NewValue) end
---@param InPropertyName FName
---@param InValue UObject
function UMovieGraphMultiValueContainer:SetValueObject(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue FName
function UMovieGraphMultiValueContainer:SetValueName(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue int64
function UMovieGraphMultiValueContainer:SetValueInt64(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue int32
function UMovieGraphMultiValueContainer:SetValueInt32(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue float
function UMovieGraphMultiValueContainer:SetValueFloat(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue uint8
---@param Enum UEnum
function UMovieGraphMultiValueContainer:SetValueEnum(InPropertyName, InValue, Enum) end
---@param InPropertyName FName
---@param InValue double
function UMovieGraphMultiValueContainer:SetValueDouble(InPropertyName, InValue) end
---@param InPropertyName FName
---@param ContainerType EMovieGraphContainerType
function UMovieGraphMultiValueContainer:SetValueContainerType(InPropertyName, ContainerType) end
---@param InPropertyName FName
---@param InValue UClass
function UMovieGraphMultiValueContainer:SetValueClass(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue uint8
function UMovieGraphMultiValueContainer:SetValueByte(InPropertyName, InValue) end
---@param InPropertyName FName
---@param bInValue boolean
function UMovieGraphMultiValueContainer:SetValueBool(InPropertyName, bInValue) end
---@param InPropertyName FName
function UMovieGraphMultiValueContainer:RemoveProperty(InPropertyName) end
---@param InPropertyName FName
function UMovieGraphMultiValueContainer:HasProperty(InPropertyName) end
---@param InPropertyName FName
function UMovieGraphMultiValueContainer:GetValueTypeObject(InPropertyName) end
---@param InPropertyName FName
function UMovieGraphMultiValueContainer:GetValueType(InPropertyName) end
---@param InPropertyName FName
---@param OutValue FText
function UMovieGraphMultiValueContainer:GetValueText(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue FString
function UMovieGraphMultiValueContainer:GetValueString(InPropertyName, OutValue) end
---@param InPropertyName FName
function UMovieGraphMultiValueContainer:GetValueSerializedString(InPropertyName) end
---@param InPropertyName FName
---@param OutValue UObject
---@param RequestedClass UClass
function UMovieGraphMultiValueContainer:GetValueObject(InPropertyName, OutValue, RequestedClass) end
---@param InPropertyName FName
---@param OutValue FName
function UMovieGraphMultiValueContainer:GetValueName(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue int64
function UMovieGraphMultiValueContainer:GetValueInt64(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue int32
function UMovieGraphMultiValueContainer:GetValueInt32(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue float
function UMovieGraphMultiValueContainer:GetValueFloat(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue uint8
---@param RequestedEnum UEnum
function UMovieGraphMultiValueContainer:GetValueEnum(InPropertyName, OutValue, RequestedEnum) end
---@param InPropertyName FName
---@param OutValue double
function UMovieGraphMultiValueContainer:GetValueDouble(InPropertyName, OutValue) end
---@param InPropertyName FName
function UMovieGraphMultiValueContainer:GetValueContainerType(InPropertyName) end
---@param InPropertyName FName
---@param OutValue UClass
function UMovieGraphMultiValueContainer:GetValueClass(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue uint8
function UMovieGraphMultiValueContainer:GetValueByte(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param bOutValue boolean
function UMovieGraphMultiValueContainer:GetValueBool(InPropertyName, bOutValue) end
function UMovieGraphMultiValueContainer:GetPropertyNames() end
function UMovieGraphMultiValueContainer:GetNumProperties() end
---@param InPropertyName FName
---@param ValueType EMovieGraphValueType
---@param InValueTypeObject UObject
---@param InMetaData TMap<FName, FString>
function UMovieGraphMultiValueContainer:AddProperty(InPropertyName, ValueType, InValueTypeObject, InMetaData) end


---@class UMovieGraphMutableValueView : UMovieGraphValueView
local UMovieGraphMutableValueView = {}


---@class UMovieGraphNode : UObject
---@field ScriptTags TArray<FString>
---@field InputPins TArray<UMovieGraphPin>
---@field OutputPins TArray<UMovieGraphPin>
---@field DynamicProperties FInstancedPropertyBag
---@field DynamicPropertiesView UMovieGraphMutableValueView
---@field ExposedPropertyInfo TArray<FMovieGraphPropertyInfo>
---@field bIsDisabled boolean
---@field Guid FGuid
local UMovieGraphNode = {}

---@param PropertyName FName
function UMovieGraphNode:UnpromotePropertyFromPin(PropertyName) end
---@param PropertyName FName
function UMovieGraphNode:TogglePromotePropertyToPin(PropertyName) end
---@param bNewDisableState boolean
function UMovieGraphNode:SetDisabled(bNewDisableState) end
---@param PropertyName FName
function UMovieGraphNode:PromotePropertyToPin(PropertyName) end
function UMovieGraphNode:IsDisabled() end
function UMovieGraphNode:GetOverrideablePropertyInfo() end
function UMovieGraphNode:GetOutputPins() end
function UMovieGraphNode:GetOutputPinProperties() end
---@param InPinLabel FName
function UMovieGraphNode:GetOutputPin(InPinLabel) end
---@param InBranchName FName
---@param InEvaluatedConfig UMovieGraphEvaluatedConfig
---@param OutValidationErrors TArray<FText>
function UMovieGraphNode:GetNodeValidationErrors(InBranchName, InEvaluatedConfig, OutValidationErrors) end
function UMovieGraphNode:GetInputPins() end
function UMovieGraphNode:GetInputPinProperties() end
---@param InPinLabel FName
---@param PinRequirement EMovieGraphPinQueryRequirement
function UMovieGraphNode:GetInputPin(InPinLabel, PinRequirement) end
function UMovieGraphNode:GetFirstConnectedOutputPin() end
function UMovieGraphNode:GetFirstConnectedInputPin() end
function UMovieGraphNode:GetExposedProperties() end
function UMovieGraphNode:GetDynamicPropertiesView() end
---@param InPropertyInfo FMovieGraphPropertyInfo
---@param OutSerializedValue FString
function UMovieGraphNode:GetCustomPromotionDefaultValue(InPropertyInfo, OutSerializedValue) end
function UMovieGraphNode:GetBranchRestriction() end
function UMovieGraphNode:CanBeDisabled() end
function UMovieGraphNode:CanBeAddedByUser() end


---@class UMovieGraphOutput : UMovieGraphInterfaceBase
local UMovieGraphOutput = {}


---@class UMovieGraphOutputBurnInNode : UMovieGraphBurnInNode
---@field bOverride_OutputName boolean
---@field bOverride_FileNameFormat boolean
---@field bOverride_OutputRestriction boolean
---@field bOverride_LayerNameFormat boolean
---@field OutputName FString
---@field OutputRestriction FSoftClassPath
---@field FileNameFormat FString
---@field LayerNameFormat FString
local UMovieGraphOutputBurnInNode = {}



---@class UMovieGraphOutputNode : UMovieGraphNode
local UMovieGraphOutputNode = {}


---@class UMovieGraphPin : UObject
---@field Node UMovieGraphNode
---@field Properties FMovieGraphPinProperties
---@field Edges TArray<UMovieGraphEdge>
local UMovieGraphPin = {}

---@param InOtherPin UMovieGraphPin
function UMovieGraphPin:IsTypeCompatibleWith(InOtherPin) end
---@param OtherPin UMovieGraphPin
function UMovieGraphPin:IsPinDirectionCompatibleWith(OtherPin) end
function UMovieGraphPin:IsOutputPin() end
function UMovieGraphPin:IsInputPin() end
---@param OtherPin UMovieGraphPin
---@param OutError FText
function UMovieGraphPin:IsConnectionToBranchAllowed(OtherPin, OutError) end
function UMovieGraphPin:IsConnected() end
---@param bFollowRerouteConnections boolean
function UMovieGraphPin:GetFirstConnectedPin(bFollowRerouteConnections) end
function UMovieGraphPin:GetConnectedNodes() end
function UMovieGraphPin:GetAllConnectedPins() end
function UMovieGraphPin:EdgeCount() end
---@param InOtherPin UMovieGraphPin
function UMovieGraphPin:CanCreateConnection(InOtherPin) end
function UMovieGraphPin:AllowsMultipleConnections() end


---@class UMovieGraphPipeline : UMoviePipelineBase
---@field GraphTimeStepInstances TArray<UMovieGraphTimeStepBase>
---@field PendingTimeStepInstance UMovieGraphTimeStepBase
---@field GraphTimeStepInstance UMovieGraphTimeStepBase
---@field GraphRendererInstance UMovieGraphRendererBase
---@field GraphDataSourceInstance UMovieGraphDataSourceBase
---@field GraphAudioRendererInstance UMovieGraphAudioRendererBase
---@field PostRenderEvaluatedGraph UMovieGraphEvaluatedConfig
---@field CurrentJob UMoviePipelineExecutorJob
---@field CurrentJobDuplicate UMoviePipelineExecutorJob
---@field DuplicatedGraphs TMap<UMovieGraphConfig, UMovieGraphConfig>
---@field ActiveShotList TArray<UMoviePipelineExecutorShot>
---@field PreviewWidgetClassToUse TSubclassOf<UMovieGraphRenderPreviewWidget>
---@field PreviewWidget UMovieGraphRenderPreviewWidget
---@field CurrentScriptInstances TArray<UMovieGraphScriptBase>
---@field OutputNodesDataSentTo TSet<UMovieGraphFileOutputNode>
---@field CustomEngineTimeStep UMovieGraphEngineTimeStep
---@field PrevCustomEngineTimeStep UEngineCustomTimeStep
local UMovieGraphPipeline = {}

---@param InDateTime FDateTime
function UMovieGraphPipeline:SetInitializationTime(InDateTime) end
function UMovieGraphPipeline:OnMoviePipelineFinishedImpl() end
---@param InJob UMoviePipelineExecutorJob
---@param InitConfig FMovieGraphInitConfig
function UMovieGraphPipeline:Initialize(InJob, InitConfig) end
function UMovieGraphPipeline:GetTimeStepInstance() end
function UMovieGraphPipeline:GetRendererInstance() end
function UMovieGraphPipeline:GetInitializationTimeOffset() end
function UMovieGraphPipeline:GetInitializationTime() end
---@param bForShot boolean
function UMovieGraphPipeline:GetCurrentTraversalContext(bForShot) end
function UMovieGraphPipeline:GetCurrentJob() end


---@class UMovieGraphProjectSettings : UDeveloperSettings
---@field DefaultNamedResolutions TArray<FMovieGraphNamedResolution>
local UMovieGraphProjectSettings = {}



---@class UMovieGraphPropertyModifier : UMovieGraphCollectionModifier
---@field UpdatedPropertyValues FInstancedPropertyBag
---@field PreviousPropertyValues FInstancedPropertyBag
---@field UpdatedPropertyValuesView UMovieGraphMutableValueView
---@field PreviousPropertyValuesView UMovieGraphMutableValueView
---@field UserFacingPropertiesView UMovieGraphFixedValueView
local UMovieGraphPropertyModifier = {}

---@param InPropertyClass UClass
---@param InComponentClass TSubclassOf<UActorComponent>
---@param InPropertyName FName
function UMovieGraphPropertyModifier:MakePropertyReference(InPropertyClass, InComponentClass, InPropertyName) end
---@param InPropertyReference FMovieGraphPropertyReference
function UMovieGraphPropertyModifier:GetPropertyNameForSettingCustomValue(InPropertyReference) end
function UMovieGraphPropertyModifier:GetPropertiesForSettingValues() end
---@param InProperties TArray<FMovieGraphPropertyReference>
function UMovieGraphPropertyModifier:AddProperties(InProperties) end


---@class UMovieGraphQuickRenderModeSettings : UObject
---@field GraphPreset TSoftObjectPtr<UMovieGraphConfig>
---@field LevelSequenceOverride TSoftObjectPtr<ULevelSequence>
---@field PostRenderBehavior EMoviePipelinePostRenderActionType
---@field bOverride_ViewportLookFlags boolean
---@field ViewportLookFlags int32
---@field FrameRangeType EMovieGraphQuickRenderFrameRangeType
---@field CustomStartFrame int32
---@field CustomEndFrame int32
---@field GraphVariableAssignments TArray<UMovieJobVariableAssignmentContainer>
local UMovieGraphQuickRenderModeSettings = {}

---@param InSettings UMovieGraphQuickRenderModeSettings
function UMovieGraphQuickRenderModeSettings:RefreshVariableAssignments(InSettings) end
---@param InGraphConfigPath TSoftObjectPtr<UMovieGraphConfig>
function UMovieGraphQuickRenderModeSettings:GetVariableAssignmentsForGraph(InGraphConfigPath) end


---@class UMovieGraphQuickRenderSettings : UObject
---@field ModeSettings TMap<FName, UMovieGraphQuickRenderModeSettings>
local UMovieGraphQuickRenderSettings = {}

---@param SettingsMode EMovieGraphQuickRenderMode
function UMovieGraphQuickRenderSettings:GetSavedQuickRenderModeSettings(SettingsMode) end


---@class UMovieGraphRemoveRenderSettingNode : UMovieGraphNode
---@field NodeType TSubclassOf<UMovieGraphSettingNode>
local UMovieGraphRemoveRenderSettingNode = {}



---@class UMovieGraphRenderLayer : UObject
---@field RenderLayerName FName
---@field Modifiers TArray<UMovieGraphModifierBase>
local UMovieGraphRenderLayer = {}

---@param NewName FName
function UMovieGraphRenderLayer:SetRenderLayerName(NewName) end
function UMovieGraphRenderLayer:Revert() end
---@param Modifier UMovieGraphCollectionModifier
function UMovieGraphRenderLayer:RemoveModifier(Modifier) end
---@param Modifier UMovieGraphModifierBase
function UMovieGraphRenderLayer:RemoveLayerModifier(Modifier) end
function UMovieGraphRenderLayer:GetRenderLayerName() end
function UMovieGraphRenderLayer:GetModifiers() end
function UMovieGraphRenderLayer:GetLayerModifiers() end
---@param Name FString
function UMovieGraphRenderLayer:GetCollectionByName(Name) end
---@param World UWorld
function UMovieGraphRenderLayer:Apply(World) end
---@param Modifier UMovieGraphCollectionModifier
function UMovieGraphRenderLayer:AddModifier(Modifier) end
---@param InModifier UMovieGraphModifierBase
function UMovieGraphRenderLayer:AddLayerModifier(InModifier) end


---@class UMovieGraphRenderLayerNode : UMovieGraphSettingNode
---@field bOverride_LayerName boolean
---@field bOverride_LayerWarmUpFrames boolean
---@field LayerName FString
---@field LayerWarmUpFrames int32
local UMovieGraphRenderLayerNode = {}



---@class UMovieGraphRenderLayerSubsystem : UWorldSubsystem
---@field RenderLayers TArray<UMovieGraphRenderLayer>
---@field ActiveRenderLayer UMovieGraphRenderLayer
local UMovieGraphRenderLayerSubsystem = {}

---@param RenderLayer UMovieGraphRenderLayer
function UMovieGraphRenderLayerSubsystem:SetActiveRenderLayerByObj(RenderLayer) end
---@param RenderLayerName FName
function UMovieGraphRenderLayerSubsystem:SetActiveRenderLayerByName(RenderLayerName) end
function UMovieGraphRenderLayerSubsystem:Reset() end
---@param RenderLayerName FString
function UMovieGraphRenderLayerSubsystem:RemoveRenderLayer(RenderLayerName) end
function UMovieGraphRenderLayerSubsystem:GetRenderLayers() end
---@param World UWorld
function UMovieGraphRenderLayerSubsystem:GetFromWorld(World) end
function UMovieGraphRenderLayerSubsystem:GetActiveRenderLayer() end
function UMovieGraphRenderLayerSubsystem:ClearActiveRenderLayer() end
---@param RenderLayer UMovieGraphRenderLayer
function UMovieGraphRenderLayerSubsystem:AddRenderLayer(RenderLayer) end


---@class UMovieGraphRenderPassNode : UMovieGraphSettingNode
---@field bOverride_RendererName boolean
---@field bOverride_RendererSubName boolean
---@field RendererName FString
---@field RendererSubName FString
local UMovieGraphRenderPassNode = {}



---@class UMovieGraphRenderPreviewWidget : UUserWidget
local UMovieGraphRenderPreviewWidget = {}

---@param InPipeline UMovieGraphPipeline
function UMovieGraphRenderPreviewWidget:OnInitializedForPipeline(InPipeline) end


---@class UMovieGraphRenderPropertyModifier : UMovieGraphCollectionModifier
---@field bOverride_bIsHidden boolean
---@field bOverride_bCastsShadows boolean
---@field bOverride_bCastShadowWhileHidden boolean
---@field bOverride_bAffectIndirectLightingWhileHidden boolean
---@field bOverride_bHoldout boolean
---@field bOverride_bVisibleInReflections boolean
---@field bOverride_bProcessEditorOnlyActors boolean
---@field bIsHidden boolean
---@field bCastsShadows boolean
---@field bCastShadowWhileHidden boolean
---@field bAffectIndirectLightingWhileHidden boolean
---@field bHoldout boolean
---@field bVisibleInReflections boolean
---@field bProcessEditorOnlyActors boolean
local UMovieGraphRenderPropertyModifier = {}

---@param bInIsHidden boolean
function UMovieGraphRenderPropertyModifier:SetHidden(bInIsHidden) end
function UMovieGraphRenderPropertyModifier:IsHidden() end


---@class UMovieGraphRendererBase : UObject
local UMovieGraphRendererBase = {}

function UMovieGraphRendererBase:GetPreviewData() end


---@class UMovieGraphRerouteNode : UMovieGraphSettingNode
---@field InputOutputProperties FMovieGraphPinProperties
local UMovieGraphRerouteNode = {}

---@param InPinProperties FMovieGraphPinProperties
function UMovieGraphRerouteNode:SetPinProperties(InPinProperties) end
function UMovieGraphRerouteNode:GetPinProperties() end


---@class UMovieGraphSamplingMethodNode : UMovieGraphSettingNode
---@field bOverride_SamplingMethodClass boolean
---@field bOverride_TemporalSampleCount boolean
---@field SamplingMethodClass FSoftClassPath
---@field TemporalSampleCount int32
local UMovieGraphSamplingMethodNode = {}



---@class UMovieGraphScriptBase : UObject
local UMovieGraphScriptBase = {}

---@param InJobCopy UMoviePipelineExecutorJob
---@param InShotCopy UMoviePipelineExecutorShot
function UMovieGraphScriptBase:OnShotStart(InJobCopy, InShotCopy) end
---@param InJobCopy UMoviePipelineExecutorJob
---@param InShotCopy UMoviePipelineExecutorShot
---@param OutputData FMoviePipelineOutputData
function UMovieGraphScriptBase:OnShotFinished(InJobCopy, InShotCopy, OutputData) end
---@param InJobCopy UMoviePipelineExecutorJob
function UMovieGraphScriptBase:OnJobStart(InJobCopy) end
---@param InJobCopy UMoviePipelineExecutorJob
---@param InOutputData FMoviePipelineOutputData
function UMovieGraphScriptBase:OnJobFinished(InJobCopy, InOutputData) end
function UMovieGraphScriptBase:IsPerShotCallbackNeeded() end


---@class UMovieGraphSelectNode : UMovieGraphNode
---@field SelectOptions UMovieGraphValueContainer
---@field SelectedOption UMovieGraphValueContainer
local UMovieGraphSelectNode = {}



---@class UMovieGraphSequenceDataSource : UMovieGraphDataSourceBase
---@field LevelSequenceActor ALevelSequenceActor
local UMovieGraphSequenceDataSource = {}



---@class UMovieGraphSetCVarValueNode : UMovieGraphSettingNode
---@field bOverride_Name boolean
---@field bOverride_Value boolean
---@field Name FString
---@field Value float
local UMovieGraphSetCVarValueNode = {}



---@class UMovieGraphSetMetadataAttributesNode : UMovieGraphSettingNode
---@field bOverride_MetadataAttributeCollection boolean
---@field MetadataAttributeCollection UMovieGraphMetadataAttributeCollection
local UMovieGraphSetMetadataAttributesNode = {}



---@class UMovieGraphSetStartEndConsoleCommandsNode : UMovieGraphSettingNode
---@field bOverride_ConsoleCommands boolean
---@field ConsoleCommands UMovieGraphStartEndConsoleCommands
local UMovieGraphSetStartEndConsoleCommandsNode = {}



---@class UMovieGraphSettingNode : UMovieGraphNode
local UMovieGraphSettingNode = {}


---@class UMovieGraphShowFlags : UObject
---@field OverriddenShowFlags TSet<uint32>
---@field ShowFlagEnableState TMap<uint32, boolean>
local UMovieGraphShowFlags = {}



---@class UMovieGraphStartEndConsoleCommands : UObject
---@field AddStartCommands TArray<FString>
---@field AddEndCommands TArray<FString>
---@field RemoveStartCommands TArray<FString>
---@field RemoveEndCommands TArray<FString>
local UMovieGraphStartEndConsoleCommands = {}



---@class UMovieGraphSubgraphNode : UMovieGraphNode
---@field SubgraphAsset TSoftObjectPtr<UMovieGraphConfig>
local UMovieGraphSubgraphNode = {}

---@param InSubgraphAsset TSoftObjectPtr<UMovieGraphConfig>
function UMovieGraphSubgraphNode:SetSubGraphAsset(InSubgraphAsset) end
function UMovieGraphSubgraphNode:GetSubgraphAsset() end


---@class UMovieGraphTimeStepBase : UObject
local UMovieGraphTimeStepBase = {}

function UMovieGraphTimeStepBase:GetCalculatedTimeData() end


---@class UMovieGraphUIRendererNode : UMovieGraphWidgetRendererBaseNode
local UMovieGraphUIRendererNode = {}


---@class UMovieGraphValueContainer : UObject
---@field PropertyName FName
---@field Value FInstancedPropertyBag
---@field MultiValueContainer UMovieGraphMultiValueContainer
local UMovieGraphValueContainer = {}

---@param ValueTypeObject UObject
function UMovieGraphValueContainer:SetValueTypeObject(ValueTypeObject) end
---@param ValueType EMovieGraphValueType
---@param InValueTypeObject UObject
function UMovieGraphValueContainer:SetValueType(ValueType, InValueTypeObject) end
---@param InValue FText
function UMovieGraphValueContainer:SetValueText(InValue) end
---@param InValue FString
function UMovieGraphValueContainer:SetValueString(InValue) end
---@param NewValue FString
function UMovieGraphValueContainer:SetValueSerializedString(NewValue) end
---@param InValue UObject
function UMovieGraphValueContainer:SetValueObject(InValue) end
---@param InValue FName
function UMovieGraphValueContainer:SetValueName(InValue) end
---@param InValue int64
function UMovieGraphValueContainer:SetValueInt64(InValue) end
---@param InValue int32
function UMovieGraphValueContainer:SetValueInt32(InValue) end
---@param InValue float
function UMovieGraphValueContainer:SetValueFloat(InValue) end
---@param InValue uint8
---@param Enum UEnum
function UMovieGraphValueContainer:SetValueEnum(InValue, Enum) end
---@param InValue double
function UMovieGraphValueContainer:SetValueDouble(InValue) end
---@param ContainerType EMovieGraphContainerType
function UMovieGraphValueContainer:SetValueContainerType(ContainerType) end
---@param InValue UClass
function UMovieGraphValueContainer:SetValueClass(InValue) end
---@param InValue uint8
function UMovieGraphValueContainer:SetValueByte(InValue) end
---@param bInValue boolean
function UMovieGraphValueContainer:SetValueBool(bInValue) end
function UMovieGraphValueContainer:GetValueTypeObject() end
function UMovieGraphValueContainer:GetValueType() end
---@param OutValue FText
function UMovieGraphValueContainer:GetValueText(OutValue) end
---@param OutValue FString
function UMovieGraphValueContainer:GetValueString(OutValue) end
function UMovieGraphValueContainer:GetValueSerializedString() end
---@param OutValue UObject
---@param RequestedClass UClass
function UMovieGraphValueContainer:GetValueObject(OutValue, RequestedClass) end
---@param OutValue FName
function UMovieGraphValueContainer:GetValueName(OutValue) end
---@param OutValue int64
function UMovieGraphValueContainer:GetValueInt64(OutValue) end
---@param OutValue int32
function UMovieGraphValueContainer:GetValueInt32(OutValue) end
---@param OutValue float
function UMovieGraphValueContainer:GetValueFloat(OutValue) end
---@param OutValue uint8
---@param RequestedEnum UEnum
function UMovieGraphValueContainer:GetValueEnum(OutValue, RequestedEnum) end
---@param OutValue double
function UMovieGraphValueContainer:GetValueDouble(OutValue) end
function UMovieGraphValueContainer:GetValueContainerType() end
---@param OutValue UClass
function UMovieGraphValueContainer:GetValueClass(OutValue) end
---@param OutValue uint8
function UMovieGraphValueContainer:GetValueByte(OutValue) end
---@param bOutValue boolean
function UMovieGraphValueContainer:GetValueBool(bOutValue) end


---@class UMovieGraphValueView : UObject
local UMovieGraphValueView = {}

---@param InPropertyName FName
---@param ValueTypeObject UObject
function UMovieGraphValueView:SetValueTypeObject(InPropertyName, ValueTypeObject) end
---@param InPropertyName FName
---@param ValueType EMovieGraphValueType
---@param InValueTypeObject UObject
function UMovieGraphValueView:SetValueType(InPropertyName, ValueType, InValueTypeObject) end
---@param InPropertyName FName
---@param InValue FText
function UMovieGraphValueView:SetValueText(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue FString
function UMovieGraphValueView:SetValueString(InPropertyName, InValue) end
---@param InPropertyName FName
---@param NewValue FString
function UMovieGraphValueView:SetValueSerializedString(InPropertyName, NewValue) end
---@param InPropertyName FName
---@param InValue UObject
function UMovieGraphValueView:SetValueObject(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue FName
function UMovieGraphValueView:SetValueName(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue int64
function UMovieGraphValueView:SetValueInt64(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue int32
function UMovieGraphValueView:SetValueInt32(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue float
function UMovieGraphValueView:SetValueFloat(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue uint8
---@param Enum UEnum
function UMovieGraphValueView:SetValueEnum(InPropertyName, InValue, Enum) end
---@param InPropertyName FName
---@param InValue double
function UMovieGraphValueView:SetValueDouble(InPropertyName, InValue) end
---@param InPropertyName FName
---@param ContainerType EMovieGraphContainerType
function UMovieGraphValueView:SetValueContainerType(InPropertyName, ContainerType) end
---@param InPropertyName FName
---@param InValue UClass
function UMovieGraphValueView:SetValueClass(InPropertyName, InValue) end
---@param InPropertyName FName
---@param InValue uint8
function UMovieGraphValueView:SetValueByte(InPropertyName, InValue) end
---@param InPropertyName FName
---@param bInValue boolean
function UMovieGraphValueView:SetValueBool(InPropertyName, bInValue) end
---@param InPropertyName FName
function UMovieGraphValueView:RemoveProperty(InPropertyName) end
function UMovieGraphValueView:RemoveAllProperties() end
function UMovieGraphValueView:IsValid() end
---@param InPropertyName FName
function UMovieGraphValueView:HasProperty(InPropertyName) end
---@param InPropertyName FName
function UMovieGraphValueView:GetValueTypeObject(InPropertyName) end
---@param InPropertyName FName
function UMovieGraphValueView:GetValueType(InPropertyName) end
---@param InPropertyName FName
---@param OutValue FText
function UMovieGraphValueView:GetValueText(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue FString
function UMovieGraphValueView:GetValueString(InPropertyName, OutValue) end
---@param InPropertyName FName
function UMovieGraphValueView:GetValueSerializedString(InPropertyName) end
---@param InPropertyName FName
---@param OutValue UObject
---@param RequestedClass UClass
function UMovieGraphValueView:GetValueObject(InPropertyName, OutValue, RequestedClass) end
---@param InPropertyName FName
---@param OutValue FName
function UMovieGraphValueView:GetValueName(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue int64
function UMovieGraphValueView:GetValueInt64(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue int32
function UMovieGraphValueView:GetValueInt32(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue float
function UMovieGraphValueView:GetValueFloat(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue uint8
---@param RequestedEnum UEnum
function UMovieGraphValueView:GetValueEnum(InPropertyName, OutValue, RequestedEnum) end
---@param InPropertyName FName
---@param OutValue double
function UMovieGraphValueView:GetValueDouble(InPropertyName, OutValue) end
---@param InPropertyName FName
function UMovieGraphValueView:GetValueContainerType(InPropertyName) end
---@param InPropertyName FName
---@param OutValue UClass
function UMovieGraphValueView:GetValueClass(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param OutValue uint8
function UMovieGraphValueView:GetValueByte(InPropertyName, OutValue) end
---@param InPropertyName FName
---@param bOutValue boolean
function UMovieGraphValueView:GetValueBool(InPropertyName, bOutValue) end
function UMovieGraphValueView:GetPropertyNames() end
function UMovieGraphValueView:GetNumProperties() end
---@param InPropertyName FName
---@param ValueType EMovieGraphValueType
---@param InValueTypeObject UObject
---@param InMetaData TMap<FName, FString>
function UMovieGraphValueView:AddProperty(InPropertyName, ValueType, InValueTypeObject, InMetaData) end
---@param InProperties TArray<FMovieGraphValueViewProperty>
function UMovieGraphValueView:AddProperties(InProperties) end


---@class UMovieGraphVariable : UMovieGraphMember
---@field Category FString
local UMovieGraphVariable = {}

---@param InNewCategory FString
function UMovieGraphVariable:SetCategory(InNewCategory) end
function UMovieGraphVariable:IsGlobal() end
function UMovieGraphVariable:GetCategory() end


---@class UMovieGraphVariableNode : UMovieGraphNode
---@field GraphVariable UMovieGraphVariable
---@field OutputPin FMovieGraphPinProperties
local UMovieGraphVariableNode = {}

---@param InVariable UMovieGraphVariable
function UMovieGraphVariableNode:SetVariable(InVariable) end
function UMovieGraphVariableNode:IsGlobalVariable() end
function UMovieGraphVariableNode:GetVariable() end


---@class UMovieGraphVideoOutputNode : UMovieGraphFileOutputNode
local UMovieGraphVideoOutputNode = {}


---@class UMovieGraphWarmUpSettingNode : UMovieGraphSettingNode
---@field bOverride_NumWarmUpFrames boolean
---@field bOverride_LayerWarmUpFrames boolean
---@field bOverride_bEmulateMotionBlur boolean
---@field NumWarmUpFrames int32
---@field LayerWarmUpFrames int32
---@field bEmulateMotionBlur boolean
local UMovieGraphWarmUpSettingNode = {}



---@class UMovieGraphWidgetRendererBaseNode : UMovieGraphRenderPassNode
---@field bOverride_bCompositeOntoFinalImage boolean
---@field bCompositeOntoFinalImage boolean
local UMovieGraphWidgetRendererBaseNode = {}



---@class UMovieJobVariableAssignmentContainer : UObject
---@field Value FInstancedPropertyBag
---@field GraphPreset TSoftObjectPtr<UMovieGraphConfig>
local UMovieJobVariableAssignmentContainer = {}

---@param InGraphVariable UMovieGraphVariable
---@param bIsEnabled boolean
function UMovieJobVariableAssignmentContainer:SetVariableAssignmentEnableState(InGraphVariable, bIsEnabled) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue FText
function UMovieJobVariableAssignmentContainer:SetValueText(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue FString
function UMovieJobVariableAssignmentContainer:SetValueString(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param NewValue FString
function UMovieJobVariableAssignmentContainer:SetValueSerializedString(InGraphVariable, NewValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue UObject
function UMovieJobVariableAssignmentContainer:SetValueObject(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue FName
function UMovieJobVariableAssignmentContainer:SetValueName(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue int64
function UMovieJobVariableAssignmentContainer:SetValueInt64(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue int32
function UMovieJobVariableAssignmentContainer:SetValueInt32(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue float
function UMovieJobVariableAssignmentContainer:SetValueFloat(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue uint8
---@param Enum UEnum
function UMovieJobVariableAssignmentContainer:SetValueEnum(InGraphVariable, InValue, Enum) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue double
function UMovieJobVariableAssignmentContainer:SetValueDouble(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue UClass
function UMovieJobVariableAssignmentContainer:SetValueClass(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param InValue uint8
function UMovieJobVariableAssignmentContainer:SetValueByte(InGraphVariable, InValue) end
---@param InGraphVariable UMovieGraphVariable
---@param bInValue boolean
function UMovieJobVariableAssignmentContainer:SetValueBool(InGraphVariable, bInValue) end
---@param InGraphConfig TSoftObjectPtr<UMovieGraphConfig>
function UMovieJobVariableAssignmentContainer:SetGraphConfig(InGraphConfig) end
---@param InGraphVariable UMovieGraphVariable
---@param bOutIsEnabled boolean
function UMovieJobVariableAssignmentContainer:GetVariableAssignmentEnableState(InGraphVariable, bOutIsEnabled) end
---@param InGraphVariable UMovieGraphVariable
function UMovieJobVariableAssignmentContainer:GetValueTypeObject(InGraphVariable) end
---@param InGraphVariable UMovieGraphVariable
function UMovieJobVariableAssignmentContainer:GetValueType(InGraphVariable) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue FText
function UMovieJobVariableAssignmentContainer:GetValueText(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue FString
function UMovieJobVariableAssignmentContainer:GetValueString(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
function UMovieJobVariableAssignmentContainer:GetValueSerializedString(InGraphVariable) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue UObject
---@param RequestedClass UClass
function UMovieJobVariableAssignmentContainer:GetValueObject(InGraphVariable, OutValue, RequestedClass) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue FName
function UMovieJobVariableAssignmentContainer:GetValueName(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue int64
function UMovieJobVariableAssignmentContainer:GetValueInt64(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue int32
function UMovieJobVariableAssignmentContainer:GetValueInt32(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue float
function UMovieJobVariableAssignmentContainer:GetValueFloat(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue uint8
---@param RequestedEnum UEnum
function UMovieJobVariableAssignmentContainer:GetValueEnum(InGraphVariable, OutValue, RequestedEnum) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue double
function UMovieJobVariableAssignmentContainer:GetValueDouble(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
function UMovieJobVariableAssignmentContainer:GetValueContainerType(InGraphVariable) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue UClass
function UMovieJobVariableAssignmentContainer:GetValueClass(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param OutValue uint8
function UMovieJobVariableAssignmentContainer:GetValueByte(InGraphVariable, OutValue) end
---@param InGraphVariable UMovieGraphVariable
---@param bOutValue boolean
function UMovieJobVariableAssignmentContainer:GetValueBool(InGraphVariable, bOutValue) end
function UMovieJobVariableAssignmentContainer:GetGraphConfig() end


---@class UMoviePipeline : UMoviePipelineBase
---@field CustomTimestep UMoviePipelineCustomTimeStep
---@field CachedPrevCustomTimeStep UEngineCustomTimeStep
---@field TargetSequence ULevelSequence
---@field LevelSequenceActor ALevelSequenceActor
---@field DebugWidget UMovieRenderDebugWidget
---@field PreviewTexture UTexture
---@field CurrentJob UMoviePipelineExecutorJob
local UMoviePipeline = {}

---@param InDateTime FDateTime
function UMoviePipeline:SetInitializationTime(InDateTime) end
function UMoviePipeline:OnMoviePipelineFinishedImpl() end
---@param InJob UMoviePipelineExecutorJob
function UMoviePipeline:Initialize(InJob) end
function UMoviePipeline:GetPreviewTexture() end
function UMoviePipeline:GetPipelinePrimaryConfig() end
function UMoviePipeline:GetInitializationTimeOffset() end
function UMoviePipeline:GetInitializationTime() end
function UMoviePipeline:GetCurrentJob() end


---@class UMoviePipelineAntiAliasingSetting : UMoviePipelineSetting
---@field SpatialSampleCount int32
---@field TemporalSampleCount int32
---@field bOverrideAntiAliasing boolean
---@field AntiAliasingMethod EAntiAliasingMethod
---@field RenderWarmUpCount int32
---@field bUseCameraCutForWarmUp boolean
---@field EngineWarmUpCount int32
---@field bRenderWarmUpFrames boolean
local UMoviePipelineAntiAliasingSetting = {}



---@class UMoviePipelineBase : UObject
---@field OnMoviePipelineWorkFinishedDelegate FMoviePipelineBaseOnMoviePipelineWorkFinishedDelegate
---@field OnMoviePipelineShotWorkFinishedDelegate FMoviePipelineBaseOnMoviePipelineShotWorkFinishedDelegate
local UMoviePipelineBase = {}

---@param bIsError boolean
function UMoviePipelineBase:Shutdown(bIsError) end
---@param bIsError boolean
function UMoviePipelineBase:RequestShutdown(bIsError) end
function UMoviePipelineBase:IsShutdownRequested() end
function UMoviePipelineBase:GetPipelineState() end


---@class UMoviePipelineBasicConfig : UObject
---@field bOverride_OutputDirectory boolean
---@field bOverride_FileNameFormat boolean
---@field bOverride_OutputResolution boolean
---@field bOverride_EnabledOutputTypes boolean
---@field bOverride_CustomStartFrame boolean
---@field bOverride_CustomEndFrame boolean
---@field bOverride_bUseDeferredRenderer boolean
---@field bOverride_DeferredSpatialSampleCount boolean
---@field bOverride_DeferredAntiAliasingMethod boolean
---@field bOverride_bUsePathTracedRenderer boolean
---@field bOverride_PathTracedSpatialSampleCount boolean
---@field bOverride_PathTracedDenoiserType boolean
---@field bOverride_NumWarmUpFrames boolean
---@field bOverride_TemporalSampleCount boolean
---@field bOverride_BurnInClass boolean
---@field OutputDirectory FDirectoryPath
---@field FileNameFormat FString
---@field OutputResolution FMovieGraphNamedResolution
---@field EnabledOutputTypes TArray<TSoftClassPtr<UMovieGraphFileOutputNode>>
---@field CustomStartFrame int32
---@field CustomEndFrame int32
---@field bUseDeferredRenderer boolean
---@field DeferredSpatialSampleCount int32
---@field DeferredAntiAliasingMethod EAntiAliasingMethod
---@field bUsePathTracedRenderer boolean
---@field PathTracedSpatialSampleCount int32
---@field PathTracedDenoiserType EMoviePipelineBasicDenoiserType
---@field NumWarmUpFrames int32
---@field TemporalSampleCount int32
---@field BurnInClass FSoftClassPath
local UMoviePipelineBasicConfig = {}



---@class UMoviePipelineBlueprintLibrary : UBlueprintFunctionLibrary
local UMoviePipelineBlueprintLibrary = {}

---@param InSequence ULevelSequence
---@param InJob UMoviePipelineExecutorJob
---@param bShotsChanged boolean
function UMoviePipelineBlueprintLibrary:UpdateJobShotListFromSequence(InSequence, InJob, bShotsChanged) end
---@param InParams FMoviePipelineFilenameResolveParams
---@param bGetNextVersion boolean
function UMoviePipelineBlueprintLibrary:ResolveVersionNumber(InParams, bGetNextVersion) end
---@param InFormatString FString
---@param InParams FMoviePipelineFilenameResolveParams
---@param OutFinalPath FString
---@param OutMergedFormatArgs FMoviePipelineFormatArgs
function UMoviePipelineBlueprintLibrary:ResolveFilenameFormatArguments(InFormatString, InParams, OutFinalPath, OutMergedFormatArgs) end
---@param InManifestFilePath FString
function UMoviePipelineBlueprintLibrary:LoadManifestFileFromString(InManifestFilePath) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetRootTimecode(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetRootFrameNumber(InMoviePipeline) end
---@param InPipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetPipelineState(InPipeline) end
---@param InPrimaryConfig UMoviePipelinePrimaryConfig
---@param InPipelineExecutorShot UMoviePipelineExecutorShot
---@param InDefaultOverscan float
function UMoviePipelineBlueprintLibrary:GetOverscannedResolution(InPrimaryConfig, InPipelineExecutorShot, InDefaultOverscan) end
---@param InPrimaryConfig UMoviePipelinePrimaryConfig
---@param InPipelineExecutorShot UMoviePipelineExecutorShot
---@param DefaultOverscan float
function UMoviePipelineBlueprintLibrary:GetOverscanCropRectangle(InPrimaryConfig, InPipelineExecutorShot, DefaultOverscan) end
---@param InMoviePipeline UMoviePipeline
---@param OutCurrentIndex int32
---@param OutTotalCount int32
function UMoviePipelineBlueprintLibrary:GetOverallSegmentCounts(InMoviePipeline, OutCurrentIndex, OutTotalCount) end
---@param InMoviePipeline UMoviePipeline
---@param OutCurrentIndex int32
---@param OutTotalCount int32
function UMoviePipelineBlueprintLibrary:GetOverallOutputFrames(InMoviePipeline, OutCurrentIndex, OutTotalCount) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetMoviePipelineEngineChangelistLabel(InMoviePipeline) end
---@param InJob UMoviePipelineExecutorJob
function UMoviePipelineBlueprintLibrary:GetMapPackageName(InJob) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetJobName(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetJobInitializationTime(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetJobAuthor(InMoviePipeline) end
---@param InPipeline UMoviePipeline
---@param OutEstimate FTimespan
function UMoviePipelineBlueprintLibrary:GetEstimatedTimeRemaining(InPipeline, OutEstimate) end
---@param InPrimaryConfig UMoviePipelinePrimaryConfig
---@param InPipelineExecutorShot UMoviePipelineExecutorShot
---@param DefaultOverscan float
function UMoviePipelineBlueprintLibrary:GetEffectiveOutputResolution(InPrimaryConfig, InPipelineExecutorShot, DefaultOverscan) end
---@param InPrimaryConfig UMoviePipelinePrimaryConfig
function UMoviePipelineBlueprintLibrary:GetDesiredOutputResolution(InPrimaryConfig) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentVersionNumber(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentShotTimecode(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentShotFrameNumber(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentSequence(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentSegmentWorkMetrics(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentSegmentState(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
---@param OutOuterName FText
---@param OutInnerName FText
function UMoviePipelineBlueprintLibrary:GetCurrentSegmentName(InMoviePipeline, OutOuterName, OutInnerName) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentFocusDistance(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentFocalLength(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentExecutorShot(InMoviePipeline) end
---@param InMoviePipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCurrentAperture(InMoviePipeline) end
---@param InPipeline UMoviePipeline
function UMoviePipelineBlueprintLibrary:GetCompletionPercentage(InPipeline) end
---@param InPrimaryConfig UMoviePipelinePrimaryConfig
---@param InPipelineExecutorShot UMoviePipelineExecutorShot
---@param InDefaultOverscan float
function UMoviePipelineBlueprintLibrary:GetBackbufferResolution(InPrimaryConfig, InPipelineExecutorShot, InDefaultOverscan) end
---@param InSettingType TSubclassOf<UMoviePipelineSetting>
---@param InPrimaryConfig UMoviePipelinePrimaryConfig
---@param InShot UMoviePipelineExecutorShot
function UMoviePipelineBlueprintLibrary:FindOrGetDefaultSettingForShot(InSettingType, InPrimaryConfig, InShot) end
---@param Outer UObject
---@param InSequence UMovieSceneSequence
function UMoviePipelineBlueprintLibrary:DuplicateSequence(Outer, InSequence) end


---@class UMoviePipelineCameraSetting : UMoviePipelineSetting
---@field ShutterTiming EMoviePipelineShutterTiming
---@field bOverrideCameraOverscan boolean
---@field OverscanPercentage float
---@field bRenderAllCameras boolean
local UMoviePipelineCameraSetting = {}



---@class UMoviePipelineColorSetting : UMoviePipelineSetting
---@field OCIOConfiguration FOpenColorIODisplayConfiguration
---@field bDisableToneCurve boolean
local UMoviePipelineColorSetting = {}



---@class UMoviePipelineCommandLineEncoder : UMoviePipelineSetting
---@field FileNameFormatOverride FString
---@field Quality EMoviePipelineEncodeQuality
---@field AdditionalCommandLineArgs FString
---@field bDeleteSourceFiles boolean
---@field bSkipEncodeOnRenderCanceled boolean
---@field bWriteEachFrameDuration boolean
local UMoviePipelineCommandLineEncoder = {}



---@class UMoviePipelineCommandLineEncoderSettings : UDeveloperSettings
---@field ExecutablePath FString
---@field CodecHelpText FText
---@field VideoCodec FString
---@field AudioCodec FString
---@field OutputFileExtension FString
---@field CommandLineFormat FString
---@field VideoInputStringFormat FString
---@field AudioInputStringFormat FString
---@field EncodeSettings_Low FString
---@field EncodeSettings_Med FString
---@field EncodeSettings_High FString
---@field EncodeSettings_Epic FString
local UMoviePipelineCommandLineEncoderSettings = {}



---@class UMoviePipelineConfigBase : UObject
---@field DisplayName FString
---@field Settings TArray<UMoviePipelineSetting>
---@field ConfigOrigin TSoftObjectPtr<UMoviePipelineConfigBase>
local UMoviePipelineConfigBase = {}

---@param InConfig UMoviePipelineConfigBase
function UMoviePipelineConfigBase:SetConfigOrigin(InConfig) end
---@param InSetting UMoviePipelineSetting
function UMoviePipelineConfigBase:RemoveSetting(InSetting) end
function UMoviePipelineConfigBase:GetUserSettings() end
function UMoviePipelineConfigBase:GetConfigOrigin() end
---@param InClass TSubclassOf<UMoviePipelineSetting>
---@param bIncludeDisabledSettings boolean
---@param bExactMatch boolean
function UMoviePipelineConfigBase:FindSettingsByClass(InClass, bIncludeDisabledSettings, bExactMatch) end
---@param InClass TSubclassOf<UMoviePipelineSetting>
---@param bIncludeDisabledSettings boolean
---@param bExactMatch boolean
function UMoviePipelineConfigBase:FindSettingByClass(InClass, bIncludeDisabledSettings, bExactMatch) end
---@param InClass TSubclassOf<UMoviePipelineSetting>
---@param bIncludeDisabledSettings boolean
---@param bExactMatch boolean
function UMoviePipelineConfigBase:FindOrAddSettingByClass(InClass, bIncludeDisabledSettings, bExactMatch) end
---@param InConfig UMoviePipelineConfigBase
function UMoviePipelineConfigBase:CopyFrom(InConfig) end


---@class UMoviePipelineCustomTimeStep : UEngineCustomTimeStep
local UMoviePipelineCustomTimeStep = {}


---@class UMoviePipelineDebugSettings : UMoviePipelineSetting
---@field bWriteAllSamples boolean
---@field bCaptureFramesWithRenderDoc boolean
---@field CaptureFrame int32
---@field bCaptureUnrealInsightsTrace boolean
local UMoviePipelineDebugSettings = {}



---@class UMoviePipelineExecutorBase : UObject
---@field OnExecutorFinishedDelegate FMoviePipelineExecutorBaseOnExecutorFinishedDelegate
---@field OnExecutorErroredDelegate FMoviePipelineExecutorBaseOnExecutorErroredDelegate
---@field SocketMessageRecievedDelegate FMoviePipelineExecutorBaseSocketMessageRecievedDelegate
---@field HTTPResponseRecievedDelegate FMoviePipelineExecutorBaseHTTPResponseRecievedDelegate
---@field DebugWidgetClass TSubclassOf<UMovieRenderDebugWidget>
---@field UserData FString
---@field TargetPipelineClass TSubclassOf<UMoviePipeline>
local UMoviePipelineExecutorBase = {}

---@param InProgress float
function UMoviePipelineExecutorBase:SetStatusProgress(InProgress) end
---@param InStatus FString
function UMoviePipelineExecutorBase:SetStatusMessage(InStatus) end
---@param PostRenderAction EMoviePipelinePostRenderActionType
function UMoviePipelineExecutorBase:SetPostRenderAction(PostRenderAction) end
---@param InPipelineClass UClass
function UMoviePipelineExecutorBase:SetMoviePipelineClass(InPipelineClass) end
---@param InMessage FString
function UMoviePipelineExecutorBase:SendSocketMessage(InMessage) end
---@param InURL FString
---@param InVerb FString
---@param InMessage FString
---@param InHeaders TMap<FString, FString>
function UMoviePipelineExecutorBase:SendHTTPRequest(InURL, InVerb, InMessage, InHeaders) end
function UMoviePipelineExecutorBase:OnExecutorFinishedImpl() end
---@param ErroredPipeline UMoviePipeline
---@param bFatal boolean
---@param ErrorReason FText
function UMoviePipelineExecutorBase:OnExecutorErroredImpl(ErroredPipeline, bFatal, ErrorReason) end
function UMoviePipelineExecutorBase:OnBeginFrame() end
function UMoviePipelineExecutorBase:IsSocketConnected() end
function UMoviePipelineExecutorBase:IsRendering() end
function UMoviePipelineExecutorBase:GetSupportsPostRenderActions() end
function UMoviePipelineExecutorBase:GetStatusProgress() end
function UMoviePipelineExecutorBase:GetStatusMessage() end
function UMoviePipelineExecutorBase:GetPostRenderAction() end
---@param InPipelineQueue UMoviePipelineQueue
function UMoviePipelineExecutorBase:Execute(InPipelineQueue) end
function UMoviePipelineExecutorBase:DisconnectSocket() end
---@param InHostName FString
---@param InPort int32
function UMoviePipelineExecutorBase:ConnectSocket(InHostName, InPort) end
function UMoviePipelineExecutorBase:CancelCurrentJob() end
function UMoviePipelineExecutorBase:CancelAllJobs() end


---@class UMoviePipelineExecutorJob : UObject
---@field JobName FString
---@field Sequence FSoftObjectPath
---@field Map FSoftObjectPath
---@field Author FString
---@field Comment FString
---@field ShotInfo TArray<UMoviePipelineExecutorShot>
---@field UserData FString
---@field ConsoleVariableOverrides TArray<FMoviePipelineConsoleVariableEntry>
---@field StatusMessage FString
---@field StatusProgress float
---@field bIsConsumed boolean
---@field Configuration UMoviePipelinePrimaryConfig
---@field PresetOrigin TSoftObjectPtr<UMoviePipelinePrimaryConfig>
---@field bEnabled boolean
---@field GraphPreset TSoftObjectPtr<UMovieGraphConfig>
---@field GraphVariableAssignments TArray<UMovieJobVariableAssignmentContainer>
---@field BasicConfig UMoviePipelineBasicConfig
---@field ConfigMode EMoviePipelineConfigMode
---@field bHasInitializedLegacyPresetDefaults boolean
local UMoviePipelineExecutorJob = {}

function UMoviePipelineExecutorJob:SetupBasicConfiguration() end
---@param InProgress float
function UMoviePipelineExecutorJob:SetStatusProgress(InProgress) end
---@param InStatus FString
function UMoviePipelineExecutorJob:SetStatusMessage(InStatus) end
---@param InSequence FSoftObjectPath
function UMoviePipelineExecutorJob:SetSequence(InSequence) end
---@param InPreset UMoviePipelinePrimaryConfig
function UMoviePipelineExecutorJob:SetPresetOrigin(InPreset) end
---@param bInEnabled boolean
function UMoviePipelineExecutorJob:SetIsEnabled(bInEnabled) end
---@param InGraphPreset UMovieGraphConfig
---@param bUpdateVariableAssignments boolean
function UMoviePipelineExecutorJob:SetGraphPreset(InGraphPreset, bUpdateVariableAssignments) end
---@param bInConsumed boolean
function UMoviePipelineExecutorJob:SetConsumed(bInConsumed) end
---@param InPreset UMoviePipelinePrimaryConfig
function UMoviePipelineExecutorJob:SetConfiguration(InPreset) end
---@param InConfigMode EMoviePipelineConfigMode
function UMoviePipelineExecutorJob:SetConfigMode(InConfigMode) end
function UMoviePipelineExecutorJob:OnDuplicated() end
function UMoviePipelineExecutorJob:IsUsingGraphConfiguration() end
function UMoviePipelineExecutorJob:IsUsingBasicConfiguration() end
function UMoviePipelineExecutorJob:IsEnabled() end
function UMoviePipelineExecutorJob:IsConsumed() end
function UMoviePipelineExecutorJob:GetStatusProgress() end
function UMoviePipelineExecutorJob:GetStatusMessage() end
function UMoviePipelineExecutorJob:GetPresetOrigin() end
---@param InGraph UMovieGraphConfig
function UMoviePipelineExecutorJob:GetOrCreateJobVariableAssignmentsForGraph(InGraph) end
function UMoviePipelineExecutorJob:GetGraphPreset() end
function UMoviePipelineExecutorJob:GetConfiguration() end
function UMoviePipelineExecutorJob:GetConfigMode() end
function UMoviePipelineExecutorJob:GetBasicConfig() end
function UMoviePipelineExecutorJob:CanUseConsoleVariableOverrides() end


---@class UMoviePipelineExecutorShot : UObject
---@field bEnabled boolean
---@field OuterName FString
---@field InnerName FString
---@field SidecarCameras TArray<FMoviePipelineSidecarCamera>
---@field ConsoleVariableOverrides TArray<FMoviePipelineConsoleVariableEntry>
---@field Progress float
---@field StatusMessage FString
---@field ShotOverrideConfig UMoviePipelineShotConfig
---@field ShotOverridePresetOrigin TSoftObjectPtr<UMoviePipelineShotConfig>
---@field GraphPreset TSoftObjectPtr<UMovieGraphConfig>
---@field GraphVariableAssignments TArray<UMovieJobVariableAssignmentContainer>
---@field PrimaryGraphVariableAssignments TArray<UMovieJobVariableAssignmentContainer>
---@field BasicShotConfig UMoviePipelineBasicConfig
local UMoviePipelineExecutorShot = {}

function UMoviePipelineExecutorShot:ShouldRender() end
function UMoviePipelineExecutorShot:SetupBasicShotOverrides() end
---@param InProgress float
function UMoviePipelineExecutorShot:SetStatusProgress(InProgress) end
---@param InStatus FString
function UMoviePipelineExecutorShot:SetStatusMessage(InStatus) end
---@param InPreset UMoviePipelineShotConfig
function UMoviePipelineExecutorShot:SetShotOverridePresetOrigin(InPreset) end
---@param InPreset UMoviePipelineShotConfig
function UMoviePipelineExecutorShot:SetShotOverrideConfiguration(InPreset) end
---@param InGraphPreset UMovieGraphConfig
---@param bUpdateVariableAssignments boolean
function UMoviePipelineExecutorShot:SetGraphPreset(InGraphPreset, bUpdateVariableAssignments) end
function UMoviePipelineExecutorShot:IsUsingGraphConfiguration() end
function UMoviePipelineExecutorShot:IsUsingBasicConfiguration() end
function UMoviePipelineExecutorShot:GetStatusProgress() end
function UMoviePipelineExecutorShot:GetStatusMessage() end
function UMoviePipelineExecutorShot:GetShotOverridePresetOrigin() end
function UMoviePipelineExecutorShot:GetShotOverrideConfiguration() end
---@param InGraph UMovieGraphConfig
---@param bIsForPrimaryOverrides boolean
function UMoviePipelineExecutorShot:GetOrCreateJobVariableAssignmentsForGraph(InGraph, bIsForPrimaryOverrides) end
function UMoviePipelineExecutorShot:GetGraphPreset() end
---@param InCameraIndex int32
function UMoviePipelineExecutorShot:GetCameraName(InCameraIndex) end
function UMoviePipelineExecutorShot:GetBasicShotConfig() end
function UMoviePipelineExecutorShot:CanUseConsoleVariableOverrides() end
---@param InConfigType TSubclassOf<UMoviePipelineShotConfig>
function UMoviePipelineExecutorShot:AllocateNewShotOverrideConfig(InConfigType) end


---@class UMoviePipelineFCPXMLExporter : UMoviePipelineOutputBase
---@field FileNameFormatOverride FString
---@field DataSource FCPXMLExportDataSource
local UMoviePipelineFCPXMLExporter = {}



---@class UMoviePipelineGameOverrideSetting : UMoviePipelineSetting
---@field GameModeOverride TSubclassOf<AGameModeBase>
---@field SoftGameModeOverride TSoftClassPtr<AGameModeBase>
---@field bCinematicQualitySettings boolean
---@field TextureStreaming EMoviePipelineTextureStreamingMethod
---@field bUseLODZero boolean
---@field bDisableHLODs boolean
---@field bUseHighQualityShadows boolean
---@field ShadowDistanceScale int32
---@field ShadowRadiusThreshold float
---@field bOverrideViewDistanceScale boolean
---@field ViewDistanceScale int32
---@field bFlushGrassStreaming boolean
---@field bOverrideGrassCullDistanceScale boolean
---@field GrassCullDistanceScale float
---@field bOverrideGrassDensityScale boolean
---@field GrassDensityScale float
---@field bFlushStreamingManagers boolean
---@field bOverrideVirtualTextureFeedbackFactor boolean
---@field VirtualTextureFeedbackFactor int32
local UMoviePipelineGameOverrideSetting = {}



---@class UMoviePipelineHighResSetting : UMoviePipelineSetting
---@field TileCount int32
---@field TextureSharpnessBias float
---@field OverlapRatio float
---@field bOverrideSubSurfaceScattering boolean
---@field BurleySampleCount int32
---@field bAllocateHistoryPerTile boolean
---@field bPageToSystemMemory boolean
local UMoviePipelineHighResSetting = {}



---@class UMoviePipelineInProcessExecutor : UMoviePipelineLinearExecutorBase
---@field bUseCurrentLevel boolean
local UMoviePipelineInProcessExecutor = {}



---@class UMoviePipelineInProcessExecutorSettings : UDeveloperSettings
---@field bCloseEditor boolean
---@field AdditionalCommandLineArguments FString
---@field InheritedCommandLineArguments FString
---@field InitialDelayFrameCount int32
local UMoviePipelineInProcessExecutorSettings = {}



---@class UMoviePipelineLinearExecutorBase : UMoviePipelineExecutorBase
---@field Queue UMoviePipelineQueue
---@field ActiveMoviePipeline UMoviePipelineBase
local UMoviePipelineLinearExecutorBase = {}



---@class UMoviePipelineOutputBase : UMoviePipelineSetting
local UMoviePipelineOutputBase = {}


---@class UMoviePipelineOutputSetting : UMoviePipelineSetting
---@field OutputDirectory FDirectoryPath
---@field FileNameFormat FString
---@field OutputResolution FIntPoint
---@field bUseCustomFrameRate boolean
---@field OutputFrameRate FFrameRate
---@field bOverrideExistingOutput boolean
---@field HandleFrameCount int32
---@field OutputFrameStep int32
---@field bUseCustomPlaybackRange boolean
---@field CustomStartFrame int32
---@field CustomEndFrame int32
---@field VersionNumber int32
---@field bAutoVersion boolean
---@field AdditionalSubmixOutputs TArray<USoundSubmix>
---@field ZeroPadFrameNumbers int32
---@field FrameNumberOffset int32
---@field bFlushDiskWritesPerShot boolean
local UMoviePipelineOutputSetting = {}



---@class UMoviePipelinePrimaryConfig : UMoviePipelineConfigBase
---@field PerShotConfigMapping TMap<FString, UMoviePipelineShotConfig>
---@field OutputSetting UMoviePipelineOutputSetting
---@field TransientSettings TArray<UMoviePipelineSetting>
local UMoviePipelinePrimaryConfig = {}

function UMoviePipelinePrimaryConfig:InitializeTransientSettings() end
function UMoviePipelinePrimaryConfig:GetTransientSettings() end
---@param InSequence ULevelSequence
function UMoviePipelinePrimaryConfig:GetEffectiveFrameRate(InSequence) end
---@param bIncludeDisabledSettings boolean
---@param bIncludeTransientSettings boolean
function UMoviePipelinePrimaryConfig:GetAllSettings(bIncludeDisabledSettings, bIncludeTransientSettings) end


---@class UMoviePipelinePythonHostExecutor : UMoviePipelineExecutorBase
---@field ExecutorClass TSubclassOf<UMoviePipelinePythonHostExecutor>
---@field PipelineQueue UMoviePipelineQueue
---@field LastLoadedWorld UWorld
local UMoviePipelinePythonHostExecutor = {}

---@param InWorld UWorld
function UMoviePipelinePythonHostExecutor:OnMapLoad(InWorld) end
function UMoviePipelinePythonHostExecutor:GetLastLoadedWorld() end
---@param InPipelineQueue UMoviePipelineQueue
function UMoviePipelinePythonHostExecutor:ExecuteDelayed(InPipelineQueue) end


---@class UMoviePipelineQueue : UObject
---@field Jobs TArray<UMoviePipelineExecutorJob>
---@field QueueOrigin TSoftObjectPtr<UMoviePipelineQueue>
local UMoviePipelineQueue = {}

---@param InConfig UMoviePipelineQueue
function UMoviePipelineQueue:SetQueueOrigin(InConfig) end
---@param InJob UMoviePipelineExecutorJob
---@param Index int32
function UMoviePipelineQueue:SetJobIndex(InJob, Index) end
function UMoviePipelineQueue:GetQueueOrigin() end
function UMoviePipelineQueue:GetJobs() end
---@param InJob UMoviePipelineExecutorJob
function UMoviePipelineQueue:DuplicateJob(InJob) end
---@param InJob UMoviePipelineExecutorJob
function UMoviePipelineQueue:DeleteJob(InJob) end
function UMoviePipelineQueue:DeleteAllJobs() end
---@param InQueue UMoviePipelineQueue
function UMoviePipelineQueue:CopyFrom(InQueue) end
---@param InJobType TSubclassOf<UMoviePipelineExecutorJob>
function UMoviePipelineQueue:AllocateNewJob(InJobType) end


---@class UMoviePipelineQueueEngineSubsystem : UEngineSubsystem
---@field OnRenderFinished FMoviePipelineQueueEngineSubsystemOnRenderFinished
---@field ActiveExecutor UMoviePipelineExecutorBase
---@field CurrentQueue UMoviePipelineQueue
local UMoviePipelineQueueEngineSubsystem = {}

---@param InProgressWidgetClass TSubclassOf<UMovieRenderDebugWidget>
---@param bRenderPlayerViewport boolean
function UMoviePipelineQueueEngineSubsystem:SetConfiguration(InProgressWidgetClass, bRenderPlayerViewport) end
---@param InExecutor UMoviePipelineExecutorBase
function UMoviePipelineQueueEngineSubsystem:RenderQueueWithExecutorInstance(InExecutor) end
---@param InExecutorType TSubclassOf<UMoviePipelineExecutorBase>
function UMoviePipelineQueueEngineSubsystem:RenderQueueWithExecutor(InExecutorType) end
---@param InJob UMoviePipelineExecutorJob
function UMoviePipelineQueueEngineSubsystem:RenderJob(InJob) end
function UMoviePipelineQueueEngineSubsystem:IsRendering() end
function UMoviePipelineQueueEngineSubsystem:GetQueue() end
function UMoviePipelineQueueEngineSubsystem:GetActiveExecutor() end
---@param InSequence ULevelSequence
function UMoviePipelineQueueEngineSubsystem:AllocateJob(InSequence) end


---@class UMoviePipelineQueueProjectSettings : UObject
---@field PostRenderActionType EMoviePipelinePostRenderActionType
local UMoviePipelineQueueProjectSettings = {}



---@class UMoviePipelineRenderPass : UMoviePipelineSetting
local UMoviePipelineRenderPass = {}


---@class UMoviePipelineSetting : UObject
---@field CachedPipeline TWeakObjectPtr<UMoviePipeline>
---@field bEnabled boolean
local UMoviePipelineSetting = {}

---@param bInEnabled boolean
function UMoviePipelineSetting:SetIsEnabled(bInEnabled) end
function UMoviePipelineSetting:IsEnabled() end
---@param InOutUnrealURLParams TArray<FString>
---@param InOutCommandLineArgs TArray<FString>
---@param InOutDeviceProfileCvars TArray<FString>
---@param InOutExecCmds TArray<FString>
function UMoviePipelineSetting:BuildNewProcessCommandLineArgs(InOutUnrealURLParams, InOutCommandLineArgs, InOutDeviceProfileCvars, InOutExecCmds) end


---@class UMoviePipelineSetting_BlueprintBase : UMoviePipelineSetting
---@field CategoryText FText
---@field bIsValidOnPrimary boolean
---@field bIsValidOnShots boolean
---@field bCanBeDisabled boolean
local UMoviePipelineSetting_BlueprintBase = {}

---@param InPipeline UMoviePipeline
function UMoviePipelineSetting_BlueprintBase:ReceiveTeardownForPipelineImpl(InPipeline) end
---@param InPipeline UMoviePipeline
function UMoviePipelineSetting_BlueprintBase:ReceiveSetupForPipelineImpl(InPipeline) end
---@param InOutFormatArgs FMoviePipelineFormatArgs
function UMoviePipelineSetting_BlueprintBase:ReceiveGetFormatArguments(InOutFormatArgs) end
function UMoviePipelineSetting_BlueprintBase:OnEngineTickBeginFrame() end


---@class UMoviePipelineShotConfig : UMoviePipelineConfigBase
local UMoviePipelineShotConfig = {}


---@class UMoviePipelineVideoOutputBase : UMoviePipelineOutputBase
local UMoviePipelineVideoOutputBase = {}


---@class UMoviePipelineViewFamilySetting : UMoviePipelineSetting
local UMoviePipelineViewFamilySetting = {}


---@class UMovieRenderDebugWidget : UUserWidget
local UMovieRenderDebugWidget = {}

---@param ForPipeline UMoviePipeline
function UMovieRenderDebugWidget:OnInitializedForPipeline(ForPipeline) end


---@class UMovieRenderGraphEditorSettings : UDeveloperSettings
---@field PostRenderSettings FMovieGraphPostRenderSettings
---@field DefaultConfigType EMoviePipelineDefaultConfigType
---@field VisibleBasicConfigOutputTypes TArray<FSoftClassPath>
---@field bShowBurnInForBasicConfig boolean
local UMovieRenderGraphEditorSettings = {}



---@class UMovieRenderPipelineNamingTokens : UNamingTokens
local UMovieRenderPipelineNamingTokens = {}


