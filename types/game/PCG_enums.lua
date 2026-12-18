---@enum EDeterminismLevel
local EDeterminismLevel = {
    None = 0,
    NoDeterminism = 0,
    Basic = 1,
    OrderOrthogonal = 2,
    OrderConsistent = 3,
    OrderIndependent = 4,
    Deterministic = 4,
    EDeterminismLevel_MAX = 5,
}

---@enum EPCGActorFilter
local EPCGActorFilter = {
    Self = 0,
    Parent = 1,
    Root = 2,
    AllWorldActors = 3,
    Original = 4,
    FromInput = 5,
    EPCGActorFilter_MAX = 6,
}

---@enum EPCGActorSelection
local EPCGActorSelection = {
    ByTag = 0,
    ByName = 1,
    ByClass = 2,
    ByPath = 3,
    Unknown = 4,
    EPCGActorSelection_MAX = 5,
}

---@enum EPCGAlignPointsAxisReferential
local EPCGAlignPointsAxisReferential = {
    Min = 0,
    Max = 1,
    Center = 2,
}

---@enum EPCGAlignPointsSpatialReferential
local EPCGAlignPointsSpatialReferential = {
    Target = 0,
    LocalToTarget = 1,
    Source = 2,
    World = 3,
    EPCGAlignPointsSpatialReferential_MAX = 4,
}

---@enum EPCGApplyHierarchyOption
local EPCGApplyHierarchyOption = {
    Always = 0,
    Never = 1,
    OptInByAttribute = 2,
    OptOutByAttribute = 3,
    EPCGApplyHierarchyOption_MAX = 4,
}

---@enum EPCGAssetListSource
local EPCGAssetListSource = {
    Folder = 0,
    Collection = 1,
    EPCGAssetListSource_MAX = 2,
}

---@enum EPCGAttachOptions
local EPCGAttachOptions = {
    NotAttached = 0,
    Attached = 1,
    InFolder = 2,
    InGraphFolder = 3,
    InGeneratedFolder = 4,
    EPCGAttachOptions_MAX = 5,
}

---@enum EPCGAttractMode
local EPCGAttractMode = {
    Closest = 0,
    MinAttribute = 1,
    MaxAttribute = 2,
    FromIndex = 3,
    EPCGAttractMode_MAX = 4,
}

---@enum EPCGAttributeAccessorFlags
local EPCGAttributeAccessorFlags = {
    StrictType = 1,
    AllowBroadcast = 2,
    AllowConstructible = 4,
    AllowSetDefaultValue = 8,
    AllowReuseMetadataEntryKey = 16,
    AllowRangeOfValuesIntoSingleContainer = 32,
    AllowBroadcastAndConstructible = 6,
    EPCGAttributeAccessorFlags_MAX = 33,
}

---@enum EPCGAttributeFilterOperation
local EPCGAttributeFilterOperation = {
    KeepSelectedAttributes = 0,
    DeleteSelectedAttributes = 1,
    EPCGAttributeFilterOperation_MAX = 2,
}

---@enum EPCGAttributeFilterOperator
local EPCGAttributeFilterOperator = {
    Greater = 0,
    GreaterOrEqual = 1,
    Lesser = 2,
    LesserOrEqual = 3,
    Equal = 4,
    NotEqual = 5,
    InRange = 6,
    Substring = 7,
    Matches = 8,
    EPCGAttributeFilterOperator_MAX = 9,
}

---@enum EPCGAttributeInheritanceMode
local EPCGAttributeInheritanceMode = {
    None = 0,
    CopyAttributeSetup = 1,
    EPCGAttributeInheritanceMode_MAX = 2,
}

---@enum EPCGAttributeNoiseMode
local EPCGAttributeNoiseMode = {
    Set = 0,
    Minimum = 1,
    Maximum = 2,
    Add = 3,
    Multiply = 4,
    EPCGAttributeNoiseMode_MAX = 5,
}

---@enum EPCGAttributePropertySelection
local EPCGAttributePropertySelection = {
    Attribute = 0,
    PointProperty = 1,
    ExtraProperty = 2,
    Property = 3,
    EPCGAttributePropertySelection_MAX = 4,
}

---@enum EPCGAttributeReduceOperation
local EPCGAttributeReduceOperation = {
    Average = 0,
    Max = 1,
    Min = 2,
    Sum = 3,
    Join = 4,
}

---@enum EPCGAttributeRemapMode
local EPCGAttributeRemapMode = {
    Ranges = 0,
    Curve = 1,
    EPCGAttributeRemapMode_MAX = 2,
}

---@enum EPCGAttributeSelectAxis
local EPCGAttributeSelectAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    W = 3,
    CustomAxis = 4,
    EPCGAttributeSelectAxis_MAX = 5,
}

---@enum EPCGAttributeSelectOperation
local EPCGAttributeSelectOperation = {
    Min = 0,
    Max = 1,
    Median = 2,
}

---@enum EPCGBlurElementMode
local EPCGBlurElementMode = {
    Constant = 0,
    Linear = 1,
    Gaussian = 2,
    EPCGBlurElementMode_MAX = 3,
}

---@enum EPCGBoundsModifierMode
local EPCGBoundsModifierMode = {
    Set = 0,
    Intersect = 1,
    Include = 2,
    Translate = 3,
    Scale = 4,
    EPCGBoundsModifierMode_MAX = 5,
}

---@enum EPCGChangeType
local EPCGChangeType = {
    None = 0,
    Cosmetic = 1,
    Settings = 2,
    Input = 4,
    Edge = 8,
    Node = 16,
    Structural = 32,
    GenerationGrid = 64,
    ShaderSource = 128,
    GraphCustomization = 256,
    ExternalModification = 512,
    EPCGChangeType_MAX = 513,
}

---@enum EPCGClipPathOperation
local EPCGClipPathOperation = {
    Intersection = 0,
    Difference = 1,
    EPCGClipPathOperation_MAX = 2,
}

---@enum EPCGClusterAlgorithm
local EPCGClusterAlgorithm = {
    KMeans = 0,
    EM = 1,
    EPCGClusterAlgorithm_MAX = 2,
}

---@enum EPCGCollapseComparisonMode
local EPCGCollapseComparisonMode = {
    Position = 0,
    Center = 1,
    EPCGCollapseComparisonMode_MAX = 2,
}

---@enum EPCGCollapseMode
local EPCGCollapseMode = {
    PairwiseClosest = 0,
    AbsoluteClosest = 1,
    EPCGCollapseMode_MAX = 2,
}

---@enum EPCGCollapseVisitOrder
local EPCGCollapseVisitOrder = {
    Ordered = 0,
    Random = 1,
    MinAttribute = 2,
    MaxAttribute = 3,
    EPCGCollapseVisitOrder_MAX = 4,
}

---@enum EPCGCollisionQueryFlag
local EPCGCollisionQueryFlag = {
    Simple = 0,
    Complex = 1,
    SimpleFirst = 2,
    ComplexFirst = 3,
    EPCGCollisionQueryFlag_MAX = 4,
}

---@enum EPCGCollisionShapeType
local EPCGCollisionShapeType = {
    Line = 0,
    Box = 1,
    Sphere = 2,
    Capsule = 3,
    EPCGCollisionShapeType_MAX = 4,
}

---@enum EPCGComponentDirtyFlag
local EPCGComponentDirtyFlag = {
    None = 0,
    Actor = 1,
    Landscape = 2,
    Input = 4,
    Data = 8,
    All = 15,
    EPCGComponentDirtyFlag_MAX = 16,
}

---@enum EPCGComponentGenerationTrigger
local EPCGComponentGenerationTrigger = {
    GenerateOnLoad = 0,
    GenerateOnDemand = 1,
    GenerateAtRuntime = 2,
    EPCGComponentGenerationTrigger_MAX = 3,
}

---@enum EPCGComponentInput
local EPCGComponentInput = {
    Actor = 0,
    Landscape = 1,
    Other = 2,
    EPCGComponentInput_MAX = 3,
}

---@enum EPCGComponentSelection
local EPCGComponentSelection = {
    ByTag = 0,
    ByClass = 1,
    Unknown = 2,
    EPCGComponentSelection_MAX = 3,
}

---@enum EPCGComputeGraphExecutionPhase
local EPCGComputeGraphExecutionPhase = {
    None = 0,
    GetComputeGraph = 1,
    InitializeDataBindingAndComputeGraph = 2,
    InitializeKernelParams = 3,
    PreExecuteReadbacks = 4,
    PrimeDataDescriptionsAndValidateData = 5,
    PrepareForExecute = 6,
    ValidateComputeGraphCompilation = 7,
    ScheduleComputeGraph = 8,
    WaitForExecutionComplete = 9,
    PostExecute = 10,
    DebugAndInspection = 11,
    WaitForPerformanceData = 12,
    Done = 13,
    EPCGComputeGraphExecutionPhase_MAX = 14,
}

---@enum EPCGComputeKernelFlags
local EPCGComputeKernelFlags = {
    None = 0,
    HasStaticValidationErrors = 1,
    LogDataDescriptions = 2,
    RepeatDispatchForProfiling = 4,
    EPCGComputeKernelFlags_MAX = 5,
}

---@enum EPCGContainerExtractorBehavior
local EPCGContainerExtractorBehavior = {
    FlattenLastAndDiscardNested = 0,
    NoFlattenLast = 1,
    FlattenLast = 2,
    EPCGContainerExtractorBehavior_MAX = 3,
}

---@enum EPCGContainerType
local EPCGContainerType = {
    Element = 0,
    None = 0,
    Array = 1,
    Map = 2,
    Set = 3,
    EPCGContainerType_MAX = 4,
}

---@enum EPCGControlFlowSelectionMode
local EPCGControlFlowSelectionMode = {
    Integer = 0,
    Enum = 1,
    String = 2,
    EPCGControlFlowSelectionMode_MAX = 3,
}

---@enum EPCGControlPointFuseMode
local EPCGControlPointFuseMode = {
    KeepFirst = 0,
    KeepSecond = 1,
    Merge = 2,
    Auto = 3,
    EPCGControlPointFuseMode_MAX = 4,
}

---@enum EPCGConversionStatus
local EPCGConversionStatus = {
    Uninitialized = 0,
    InitializedGraph = 1,
    InitializedSource = 2,
    DataPrepared = 4,
    StructuralChangesApplied = 8,
    Complete = 15,
    EPCGConversionStatus_MAX = 16,
}

---@enum EPCGCoordinateSpace
local EPCGCoordinateSpace = {
    World = 0,
    OriginalComponent = 1,
    LocalComponent = 2,
    EPCGCoordinateSpace_MAX = 3,
}

---@enum EPCGCopyAttributesOperation
local EPCGCopyAttributesOperation = {
    CopyEachSourceToEachTargetRespectively = 0,
    MergeSourcesAndCopyToAllTargets = 1,
    CopyEachSourceOnEveryTarget = 2,
    EPCGCopyAttributesOperation_MAX = 3,
}

---@enum EPCGCopyPointsInheritanceMode
local EPCGCopyPointsInheritanceMode = {
    Relative = 0,
    Source = 1,
    Target = 2,
    EPCGCopyPointsInheritanceMode_MAX = 3,
}

---@enum EPCGCopyPointsMetadataInheritanceMode
local EPCGCopyPointsMetadataInheritanceMode = {
    SourceFirst = 0,
    TargetFirst = 1,
    SourceOnly = 2,
    TargetOnly = 3,
    None = 4,
    EPCGCopyPointsMetadataInheritanceMode_MAX = 5,
}

---@enum EPCGCopyPointsTagInheritanceMode
local EPCGCopyPointsTagInheritanceMode = {
    Both = 0,
    Source = 1,
    Target = 2,
    EPCGCopyPointsTagInheritanceMode_MAX = 3,
}

---@enum EPCGCreatePolygonDefaultNormalBehavior
local EPCGCreatePolygonDefaultNormalBehavior = {
    OnlyForDegenerateCases = 0,
    OnlyForOpenPolygons = 1,
    Always = 2,
    EPCGCreatePolygonDefaultNormalBehavior_MAX = 3,
}

---@enum EPCGCreatePolygonInputType
local EPCGCreatePolygonInputType = {
    Automatic = 0,
    ForceOpen = 1,
    ForceClosed = 2,
    EPCGCreatePolygonInputType_MAX = 3,
}

---@enum EPCGCreateSplineMode
local EPCGCreateSplineMode = {
    CreateDataOnly = 0,
    CreateComponent = 1,
    EPCGCreateSplineMode_MAX = 2,
}

---@enum EPCGCullPointsMode
local EPCGCullPointsMode = {
    Ordered = 0,
    Unordered = 1,
    EPCGCullPointsMode_MAX = 2,
}

---@enum EPCGDataCountMode
local EPCGDataCountMode = {
    FromInputData = 0,
    Fixed = 1,
    EPCGDataCountMode_MAX = 2,
}

---@enum EPCGDataLayerSource
local EPCGDataLayerSource = {
    Self = 0,
    DataLayerReferences = 1,
    EPCGDataLayerSource_MAX = 2,
}

---@enum EPCGDataMultiplicity
local EPCGDataMultiplicity = {
    Pairwise = 0,
    CartesianProduct = 1,
    EPCGDataMultiplicity_MAX = 2,
}

---@enum EPCGDataOverrideKeyPolicy
local EPCGDataOverrideKeyPolicy = {
    None = 0,
    Spatial = 1,
    ByIndex = 2,
    ByAttribute = 3,
    EPCGDataOverrideKeyPolicy_MAX = 4,
}

---@enum EPCGDataOverridePhase
local EPCGDataOverridePhase = {
    None = 0,
    PrepareData = 1,
    PostExecute = 2,
    EPCGDataOverridePhase_MAX = 3,
}

---@enum EPCGDataType
local EPCGDataType = {
    None = 0,
    Point = 2,
    Spline = 4,
    LandscapeSpline = 8,
    Polygon2D = 8192,
    PolyLine = 8204,
    Landscape = 16,
    Texture = 32,
    RenderTarget = 64,
    VirtualTexture = 4096,
    BaseTexture = 96,
    Surface = 4208,
    Volume = 128,
    Primitive = 256,
    DynamicMesh = 1024,
    StaticMeshResource = 2048,
    Concrete = 13822,
    Composite = 512,
    Spatial = 14334,
    Resource = 2048,
    ProxyForGPU = 67108864,
    Param = 134217728,
    PointOrParam = 134217730,
    VolumeOrPrimitiveOrDynamicMesh = 1408,
    PointOrSpline = 6,
    Settings = 268435456,
    Other = 536870912,
    Any = 1073741823,
    DeprecationSentinel = 2147483648,
    EPCGDataType_MAX = 2147483649,
}

---@enum EPCGDataUsage
local EPCGDataUsage = {
    None = 0,
    GraphExecutorTaskOutput = 1,
    ComponentOutputData = 2,
    ComponentPerPinOutputData = 4,
    ComponentInspectionData = 8,
    EPCGDataUsage_MAX = 9,
}

---@enum EPCGDataViewAttributeLayout
local EPCGDataViewAttributeLayout = {
    ByElement = 0,
    ByAttribute = 1,
    EPCGDataViewAttributeLayout_MAX = 2,
}

---@enum EPCGDataViewCSVOutput
local EPCGDataViewCSVOutput = {
    Name = 0,
    Value = 1,
    Both = 2,
    EPCGDataViewCSVOutput_MAX = 3,
}

---@enum EPCGDebugVisScaleMethod
local EPCGDebugVisScaleMethod = {
    Relative = 0,
    Absolute = 1,
    Extents = 2,
    EPCGDebugVisScaleMethod_MAX = 3,
}

---@enum EPCGDensityMergeOperation
local EPCGDensityMergeOperation = {
    Set = 0,
    Ignore = 1,
    Minimum = 2,
    Maximum = 3,
    Add = 4,
    Subtract = 5,
    Multiply = 6,
    Divide = 7,
    EPCGDensityMergeOperation_MAX = 8,
}

---@enum EPCGDifferenceDensityFunction
local EPCGDifferenceDensityFunction = {
    Minimum = 0,
    ClampedSubstraction = 1,
    Binary = 2,
    EPCGDifferenceDensityFunction_MAX = 3,
}

---@enum EPCGDifferenceMode
local EPCGDifferenceMode = {
    Inferred = 0,
    Continuous = 1,
    Discrete = 2,
    EPCGDifferenceMode_MAX = 3,
}

---@enum EPCGDispatchThreadCount
local EPCGDispatchThreadCount = {
    FromFirstOutputPin = 0,
    Fixed = 1,
    FromProductOfInputPins = 2,
    EPCGDispatchThreadCount_MAX = 3,
}

---@enum EPCGDownsampleTextureType
local EPCGDownsampleTextureType = {
    Texture2D = 0,
    Texture2DArray = 1,
    EPCGDownsampleTextureType_MAX = 2,
}

---@enum EPCGEditorDirtyMode
local EPCGEditorDirtyMode = {
    Normal = 0,
    Preview = 1,
    LoadAsPreview = 2,
    EPCGEditorDirtyMode_MAX = 3,
}

---@enum EPCGElementCountMode
local EPCGElementCountMode = {
    FromInputData = 0,
    Fixed = 1,
    EPCGElementCountMode_MAX = 2,
}

---@enum EPCGElementDimension
local EPCGElementDimension = {
    One = 0,
    Two = 1,
    Three = 2,
    Four = 3,
    EPCGElementDimension_MAX = 4,
}

---@enum EPCGElementMultiplicity
local EPCGElementMultiplicity = {
    Product = 0,
    Sum = 1,
    EPCGElementMultiplicity_MAX = 2,
}

---@enum EPCGElementSource
local EPCGElementSource = {
    Trivial = 0,
    TrivialPostGraph = 1,
    Gather = 2,
    FromNode = 3,
    FromCookedSettings = 4,
    EPCGElementSource_MAX = 5,
}

---@enum EPCGExclusiveDataType
local EPCGExclusiveDataType = {
    None = 0,
    Point = 1,
    Spline = 2,
    LandscapeSpline = 3,
    PolyLine = 4,
    Landscape = 5,
    Texture = 6,
    RenderTarget = 7,
    VirtualTexture = 8,
    BaseTexture = 9,
    Surface = 10,
    Volume = 11,
    Primitive = 12,
    Concrete = 13,
    Composite = 14,
    Spatial = 15,
    Param = 16,
    Settings = 17,
    Other = 18,
    Any = 19,
    PointOrParam = 20,
    DynamicMesh = 21,
    StaticMeshResource = 22,
    Resource = 23,
    Polygon2D = 24,
    EPCGExclusiveDataType_MAX = 25,
}

---@enum EPCGExecutionPhase
local EPCGExecutionPhase = {
    NotExecuted = 0,
    PrepareData = 1,
    Execute = 2,
    PostExecute = 3,
    Done = 4,
    EPCGExecutionPhase_MAX = 5,
}

---@enum EPCGExportAttributesFormat
local EPCGExportAttributesFormat = {
    Binary = 0,
    Json = 1,
    EPCGExportAttributesFormat_MAX = 2,
}

---@enum EPCGExportAttributesLayout
local EPCGExportAttributesLayout = {
    ByElement = 0,
    ByAttribute = 1,
    EPCGExportAttributesLayout_MAX = 2,
}

---@enum EPCGExportMode
local EPCGExportMode = {
    NoExport = 0,
    ComputeGraphOutput = 1,
    Inspection = 2,
    DebugVisualization = 4,
    EPCGExportMode_MAX = 5,
}

---@enum EPCGExtraProperties
local EPCGExtraProperties = {
    Index = 0,
    NumElements = 1,
    EPCGExtraProperties_MAX = 2,
}

---@enum EPCGFilterByAttributeMode
local EPCGFilterByAttributeMode = {
    FilterByExistence = 0,
    FilterByValue = 1,
    FilterByValueRange = 2,
    EPCGFilterByAttributeMode_MAX = 3,
}

---@enum EPCGFilterByAttributeValueMode
local EPCGFilterByAttributeValueMode = {
    AnyOf = 0,
    AllOf = 1,
    EPCGFilterByAttributeValueMode_MAX = 2,
}

---@enum EPCGFilterByTagOperation
local EPCGFilterByTagOperation = {
    KeepTagged = 0,
    RemoveTagged = 1,
    EPCGFilterByTagOperation_MAX = 2,
}

---@enum EPCGGenerateSeedSource
local EPCGGenerateSeedSource = {
    RandomStream = 0,
    HashEachSourceAttribute = 1,
    HashStringConstant = 2,
    EPCGGenerateSeedSource_MAX = 3,
}

---@enum EPCGGenerationStatus
local EPCGGenerationStatus = {
    Completed = 0,
    Aborted = 1,
    EPCGGenerationStatus_MAX = 2,
}

---@enum EPCGGeodesicSphereRepresentation
local EPCGGeodesicSphereRepresentation = {
    Icosahedron = 0,
    EPCGGeodesicSphereRepresentation_MAX = 1,
}

---@enum EPCGGetDataFromActorMode
local EPCGGetDataFromActorMode = {
    ParseActorComponents = 0,
    GetSinglePoint = 1,
    GetDataFromProperty = 2,
    GetDataFromPCGComponent = 3,
    GetDataFromPCGComponentOrParseComponents = 4,
    GetActorReference = 5,
    GetComponentsReference = 6,
    GetPointData = 7,
    EPCGGetDataFromActorMode_MAX = 8,
}

---@enum EPCGGetExecutionContextMode
local EPCGGetExecutionContextMode = {
    IsEditor = 0,
    IsRuntime = 1,
    IsOriginal = 2,
    IsLocal = 3,
    IsPartitioned = 4,
    IsRuntimeGeneration = 5,
    IsDedicatedServer = 6,
    IsListenServer = 7,
    HasAuthority = 8,
    IsBuilder = 9,
    TrackingPriority = 10,
    IsGameWorld = 11,
    EPCGGetExecutionContextMode_MAX = 12,
}

---@enum EPCGGraphEditorFiltering
local EPCGGraphEditorFiltering = {
    Allow = 0,
    Disallow = 1,
    EPCGGraphEditorFiltering_MAX = 2,
}

---@enum EPCGGraphUsage
local EPCGGraphUsage = {
    Standard = 0,
    Asset = 1,
    Level = 2,
    EPCGGraphUsage_MAX = 3,
}

---@enum EPCGGridPivot
local EPCGGridPivot = {
    Global = 0,
    OriginalComponent = 1,
    LocalComponent = 2,
    EPCGGridPivot_MAX = 3,
}

---@enum EPCGGridStreamingDependencyMode
local EPCGGridStreamingDependencyMode = {
    AllGridsExceptUnbounded = 0,
    AllGrids = 1,
    SpecificGrids = 2,
    NoGrids = 3,
    EPCGGridStreamingDependencyMode_MAX = 4,
}

---@enum EPCGHLODSource
local EPCGHLODSource = {
    Self = 0,
    Reference = 1,
    Template = 2,
    EPCGHLODSource_MAX = 3,
}

---@enum EPCGHiGenGrid
local EPCGHiGenGrid = {
    Uninitialized = 0,
    Grid4 = 4,
    Grid8 = 8,
    Grid16 = 16,
    Grid32 = 32,
    Grid64 = 64,
    Grid128 = 128,
    Grid256 = 256,
    Grid512 = 512,
    Grid1024 = 1024,
    Grid2048 = 2048,
    Grid4096 = 4096,
    Grid8192 = 8192,
    Grid16384 = 16384,
    Grid32768 = 32768,
    Grid65536 = 65536,
    Grid131072 = 131072,
    Grid262144 = 262144,
    Grid524288 = 524288,
    Grid1048576 = 1048576,
    Grid2097152 = 2097152,
    Grid4194304 = 4194304,
    GridMin = 4,
    GridMax = 4194304,
    Unbounded = 2147483648,
    EPCGHiGenGrid_MAX = 2147483649,
}

---@enum EPCGIgnoreChangeOriginReason
local EPCGIgnoreChangeOriginReason = {
    None = 0,
    ComponentDisabledLandscapeTracking = 1,
    GraphDisabledLandscapeTracking = 2,
    GenerationIgnoredObject = 3,
    GraphIgnoredClass = 4,
    EPCGIgnoreChangeOriginReason_MAX = 5,
}

---@enum EPCGIntersectionDensityFunction
local EPCGIntersectionDensityFunction = {
    Multiply = 0,
    Minimum = 1,
    EPCGIntersectionDensityFunction_MAX = 2,
}

---@enum EPCGIsolatedActorIncludeFlag
local EPCGIsolatedActorIncludeFlag = {
    Ignore = 0,
    Include = 1,
    Only = 2,
    EPCGIsolatedActorIncludeFlag_MAX = 3,
}

---@enum EPCGKernelAttributeType
local EPCGKernelAttributeType = {
    Bool = 1,
    Int = 2,
    Float = 3,
    Float2 = 4,
    Float3 = 5,
    Float4 = 6,
    Rotator = 7,
    Quat = 8,
    Transform = 9,
    StringKey = 10,
    Name = 11,
    Invalid = 255,
    EPCGKernelAttributeType_MAX = 256,
}

---@enum EPCGKernelLogVerbosity
local EPCGKernelLogVerbosity = {
    Verbose = 0,
    Warning = 1,
    Error = 2,
    EPCGKernelLogVerbosity_MAX = 3,
}

---@enum EPCGKernelType
local EPCGKernelType = {
    PointProcessor = 0,
    PointGenerator = 1,
    TextureProcessor = 2,
    TextureGenerator = 3,
    Custom = 4,
    AttributeSetProcessor = 5,
    AttributeSetGenerator = 6,
    TextureArrayGenerator = 7,
    TextureArrayProcessor = 8,
    EPCGKernelType_MAX = 9,
}

---@enum EPCGKeyCollisionResolution
local EPCGKeyCollisionResolution = {
    NoOp = 0,
    TakeFirst = 1,
    Fail = 2,
    EPCGKeyCollisionResolution_MAX = 3,
}

---@enum EPCGKeyCollisionResponse
local EPCGKeyCollisionResponse = {
    DoNothing = 0,
    Log = 1,
    Warning = 2,
    Error = 3,
    EPCGKeyCollisionResponse_MAX = 4,
}

---@enum EPCGLandscapeCacheSerializationContents
local EPCGLandscapeCacheSerializationContents = {
    SerializeOnlyPositionsAndNormals = 0,
    SerializeOnlyLayerData = 1,
    SerializeAll = 2,
    EPCGLandscapeCacheSerializationContents_MAX = 3,
}

---@enum EPCGLandscapeCacheSerializationMode
local EPCGLandscapeCacheSerializationMode = {
    SerializeOnlyAtCook = 0,
    NeverSerialize = 1,
    AlwaysSerialize = 2,
    EPCGLandscapeCacheSerializationMode_MAX = 3,
}

---@enum EPCGLocalGridPivot
local EPCGLocalGridPivot = {
    Global = 0,
    OriginalComponent = 1,
    LocalComponent = 2,
    EPCGLocalGridPivot_MAX = 3,
}

---@enum EPCGMatchMaxDistanceMode
local EPCGMatchMaxDistanceMode = {
    NoMaxDistance = 0,
    UseConstantMaxDistance = 1,
    AttributeMaxDistance = 2,
    EPCGMatchMaxDistanceMode_MAX = 3,
}

---@enum EPCGMaxNumUniqueValuesSource
local EPCGMaxNumUniqueValuesSource = {
    Invalid = 0,
    StringKeyValues = 1,
    ExplicitMaxValue = 2,
    UniqueValueTable = 3,
    EPCGMaxNumUniqueValuesSource_MAX = 4,
}

---@enum EPCGMergeTagsMode
local EPCGMergeTagsMode = {
    MergeAllTags = 0,
    MergeTagsFromFirstPin = 1,
    SelectTagsFromFirstData = 2,
    None = 3,
    EPCGMergeTagsMode_MAX = 4,
}

---@enum EPCGMeshAttribute
local EPCGMeshAttribute = {
    LocalPosition = 0,
    Mask = 1,
    EPCGMeshAttribute_MAX = 2,
}

---@enum EPCGMeshSelectorMaterialOverrideMode
local EPCGMeshSelectorMaterialOverrideMode = {
    NoOverride = 0,
    StaticOverride = 1,
    ByAttributeOverride = 2,
    EPCGMeshSelectorMaterialOverrideMode_MAX = 3,
}

---@enum EPCGMetadataArrayOperation
local EPCGMetadataArrayOperation = {
    OneInput = 1024,
    ConvertToArray = 1025,
    Flatten = 1026,
    MakeArray = 1027,
    Pop = 1028,
    Length = 1029,
    TwoInputs = 2048,
    Add = 2049,
    AddUnique = 2050,
    Get = 2051,
    Append = 2052,
    Find = 2053,
    Contains = 2054,
    RemoveAtIndex = 2055,
    ThreeInputs = 4096,
    Insert = 4097,
    ReplaceAtIndex = 4098,
    EPCGMetadataArrayOperation_MAX = 4099,
}

---@enum EPCGMetadataAttributeContainerTypes
local EPCGMetadataAttributeContainerTypes = {
    None = 0,
    Array = 1,
    Set = 2,
    Map = 3,
    EPCGMetadataAttributeContainerTypes_MAX = 4,
}

---@enum EPCGMetadataBitwiseOperation
local EPCGMetadataBitwiseOperation = {
    And = 0,
    Not = 1,
    Or = 2,
    Xor = 3,
    ShiftLeft = 4,
    ShiftRight = 5,
    EPCGMetadataBitwiseOperation_MAX = 6,
}

---@enum EPCGMetadataBooleanOperation
local EPCGMetadataBooleanOperation = {
    And = 0,
    Not = 1,
    Or = 2,
    Xor = 3,
    Nand = 4,
    Nor = 5,
    Xnor = 6,
    Imply = 7,
    Nimply = 8,
    EPCGMetadataBooleanOperation_MAX = 9,
}

---@enum EPCGMetadataCompareOperation
local EPCGMetadataCompareOperation = {
    Equal = 0,
    NotEqual = 1,
    Greater = 2,
    GreaterOrEqual = 3,
    Less = 4,
    LessOrEqual = 5,
    EPCGMetadataCompareOperation_MAX = 6,
}

---@enum EPCGMetadataDomainFlag
local EPCGMetadataDomainFlag = {
    Default = 0,
    Data = 1,
    Elements = 2,
    Invalid = 254,
    Custom = 255,
    EPCGMetadataDomainFlag_MAX = 256,
}

---@enum EPCGMetadataFilterMode
local EPCGMetadataFilterMode = {
    ExcludeAttributes = 0,
    IncludeAttributes = 1,
    EPCGMetadataFilterMode_MAX = 2,
}

---@enum EPCGMetadataMakeRotatorOp
local EPCGMetadataMakeRotatorOp = {
    MakeRotFromX = 0,
    MakeRotFromY = 1,
    MakeRotFromZ = 2,
    MakeRotFromXY = 3,
    MakeRotFromYX = 4,
    MakeRotFromXZ = 5,
    MakeRotFromZX = 6,
    MakeRotFromYZ = 7,
    MakeRotFromZY = 8,
    MakeRotFromAxes = 9,
    MakeRotFromAngles = 10,
    EPCGMetadataMakeRotatorOp_MAX = 11,
}

---@enum EPCGMetadataMakeVector3
local EPCGMetadataMakeVector3 = {
    ThreeValues = 0,
    Vector2AndValue = 1,
    EPCGMetadataMakeVector3_MAX = 2,
}

---@enum EPCGMetadataMakeVector4
local EPCGMetadataMakeVector4 = {
    FourValues = 0,
    Vector2AndTwoValues = 1,
    TwoVector2 = 2,
    Vector3AndValue = 3,
    EPCGMetadataMakeVector4_MAX = 4,
}

---@enum EPCGMetadataMathsOperation
local EPCGMetadataMathsOperation = {
    UnaryOp = 1024,
    Sign = 1025,
    Frac = 1026,
    Truncate = 1027,
    Round = 1028,
    Sqrt = 1029,
    Abs = 1030,
    Floor = 1031,
    Ceil = 1032,
    OneMinus = 1033,
    Inc = 1034,
    Dec = 1035,
    Negate = 1036,
    BinaryOp = 2048,
    Add = 2049,
    Subtract = 2050,
    Multiply = 2051,
    Divide = 2052,
    Max = 2053,
    Min = 2054,
    Pow = 2055,
    ClampMin = 2056,
    ClampMax = 2057,
    Modulo = 2058,
    Set = 2059,
    TernaryOp = 4096,
    Clamp = 4097,
    Lerp = 4098,
    MulAdd = 4099,
    AddModulo = 4100,
}

---@enum EPCGMetadataOp
local EPCGMetadataOp = {
    Min = 0,
    Max = 1,
    Sub = 2,
    Add = 3,
    Mul = 4,
    Div = 5,
    SourceValue = 6,
    TargetValue = 7,
}

---@enum EPCGMetadataRotatorOperation
local EPCGMetadataRotatorOperation = {
    RotatorOp = 0,
    Combine = 1,
    Invert = 2,
    Lerp = 3,
    Normalize = 4,
    TransformOp = 100,
    TransformRotation = 101,
    InverseTransformRotation = 102,
    EPCGMetadataRotatorOperation_MAX = 103,
}

---@enum EPCGMetadataSettingsBaseMode
local EPCGMetadataSettingsBaseMode = {
    Inferred = 0,
    NoBroadcast = 1,
    Broadcast = 2,
    EPCGMetadataSettingsBaseMode_MAX = 3,
}

---@enum EPCGMetadataSettingsBaseTypes
local EPCGMetadataSettingsBaseTypes = {
    AutoUpcastTypes = 0,
    StrictTypes = 1,
    EPCGMetadataSettingsBaseTypes_MAX = 2,
}

---@enum EPCGMetadataStringOperation
local EPCGMetadataStringOperation = {
    Append = 0,
    Replace = 1,
    Substring = 2,
    Matches = 3,
    ToUpper = 4,
    ToLower = 5,
    TrimStart = 6,
    TrimEnd = 7,
    TrimStartAndEnd = 8,
    Left = 9,
    LeftChop = 10,
    Right = 11,
    RightChop = 12,
    Mid = 13,
    RemoveFromStart = 14,
    RemoveFromEnd = 15,
    Find = 16,
    FindLast = 17,
    EPCGMetadataStringOperation_MAX = 18,
}

---@enum EPCGMetadataTransformOperation
local EPCGMetadataTransformOperation = {
    Compose = 0,
    Invert = 1,
    Lerp = 2,
    EPCGMetadataTransformOperation_MAX = 3,
}

---@enum EPCGMetadataTrigOperation
local EPCGMetadataTrigOperation = {
    Acos = 0,
    Asin = 1,
    Atan = 2,
    Atan2 = 3,
    Cos = 4,
    Sin = 5,
    Tan = 6,
    DegToRad = 7,
    RadToDeg = 8,
    EPCGMetadataTrigOperation_MAX = 9,
}

---@enum EPCGMetadataTypes
local EPCGMetadataTypes = {
    Float = 0,
    Double = 1,
    Integer32 = 2,
    Integer64 = 3,
    Vector2 = 4,
    Vector = 5,
    Vector4 = 6,
    Quaternion = 7,
    Transform = 8,
    String = 9,
    Boolean = 10,
    Rotator = 11,
    Name = 12,
    SoftObjectPath = 13,
    SoftClassPath = 14,
    EndLegacyTypes = 15,
    Byte = 16,
    Text = 17,
    Enum = 18,
    Struct = 19,
    Object = 20,
    SoftObject = 21,
    Class = 22,
    SoftClass = 23,
    Count = 24,
    Unknown = 255,
    EPCGMetadataTypes_MAX = 256,
}

---@enum EPCGMetadataTypesConstantStructStringMode
local EPCGMetadataTypesConstantStructStringMode = {
    String = 0,
    SoftObjectPath = 1,
    SoftClassPath = 2,
    EPCGMetadataTypesConstantStructStringMode_MAX = 3,
}

---@enum EPCGMetadataVectorOperation
local EPCGMetadataVectorOperation = {
    VectorOp = 0,
    Cross = 1,
    Dot = 2,
    Distance = 3,
    Normalize = 4,
    Length = 5,
    RotateAroundAxis = 6,
    RotatorBetweenVectors = 7,
    EulerBetweenVectors = 8,
    AngleBetweenVector2D = 9,
    TransformOp = 100,
    TransformDirection = 101,
    TransformLocation = 102,
    InverseTransformDirection = 103,
    InverseTransformLocation = 104,
    EPCGMetadataVectorOperation_MAX = 105,
}

---@enum EPCGNodeTitleType
local EPCGNodeTitleType = {
    FullTitle = 0,
    ListView = 1,
    EPCGNodeTitleType_MAX = 2,
}

---@enum EPCGObjectExtractorBehavior
local EPCGObjectExtractorBehavior = {
    NoExtract = 0,
    Extract = 1,
    EPCGObjectExtractorBehavior_MAX = 2,
}

---@enum EPCGPathfindingCostFunctionMode
local EPCGPathfindingCostFunctionMode = {
    Distance = 0,
    FitnessScore = 1,
    CostMultiplier = 2,
    EPCGPathfindingCostFunctionMode_MAX = 3,
}

---@enum EPCGPathfindingGoalMappingMode
local EPCGPathfindingGoalMappingMode = {
    EachStartToNearestGoal = 0,
    EachStartToEachGoal = 1,
    EachStartToPairwiseGoal = 2,
    EPCGPathfindingGoalMappingMode_MAX = 3,
}

---@enum EPCGPathfindingSplineMode
local EPCGPathfindingSplineMode = {
    Curve = 0,
    Linear = 1,
    EPCGPathfindingSplineMode_MAX = 2,
}

---@enum EPCGPinDirection
local EPCGPinDirection = {
    Input = 0,
    Output = 1,
    EPCGPinDirection_MAX = 2,
}

---@enum EPCGPinInitMode
local EPCGPinInitMode = {
    FromInputPins = 0,
    Custom = 1,
    EPCGPinInitMode_MAX = 2,
}

---@enum EPCGPinStatus
local EPCGPinStatus = {
    Normal = 0,
    Required = 1,
    Advanced = 2,
    OverrideOrUserParam = 3,
    EPCGPinStatus_MAX = 4,
}

---@enum EPCGPinUsage
local EPCGPinUsage = {
    Normal = 0,
    Loop = 1,
    Feedback = 2,
    DependencyOnly = 3,
    EPCGPinUsage_MAX = 4,
}

---@enum EPCGPointExtentsModifierMode
local EPCGPointExtentsModifierMode = {
    Set = 0,
    Minimum = 1,
    Maximum = 2,
    Add = 3,
    Multiply = 4,
    EPCGPointExtentsModifierMode_MAX = 5,
}

---@enum EPCGPointNativeProperties
local EPCGPointNativeProperties = {
    None = 0,
    Transform = 1,
    Density = 2,
    BoundsMin = 4,
    BoundsMax = 8,
    Color = 16,
    Steepness = 32,
    Seed = 64,
    MetadataEntry = 128,
    All = 255,
    AllProperties = 127,
    EPCGPointNativeProperties_MAX = 256,
}

---@enum EPCGPointNeighborhoodDensityMode
local EPCGPointNeighborhoodDensityMode = {
    None = 0,
    SetNormalizedDistanceToDensity = 1,
    SetAverageDensity = 2,
    EPCGPointNeighborhoodDensityMode_MAX = 3,
}

---@enum EPCGPointPosition
local EPCGPointPosition = {
    CellCenter = 0,
    CellCorners = 1,
    EPCGPointPosition_MAX = 2,
}

---@enum EPCGPointProperties
local EPCGPointProperties = {
    Density = 0,
    BoundsMin = 1,
    BoundsMax = 2,
    Extents = 3,
    Color = 4,
    Position = 5,
    Rotation = 6,
    Scale = 7,
    Transform = 8,
    Steepness = 9,
    LocalCenter = 10,
    Seed = 11,
    LocalSize = 12,
    ScaledLocalSize = 13,
    Invalid = 255,
    EPCGPointProperties_MAX = 256,
}

---@enum EPCGPolygon2DDataProperties
local EPCGPolygon2DDataProperties = {
    Transform = 0,
    Area = 1,
    Perimeter = 2,
    BoundsMin = 3,
    BoundsMax = 4,
    SegmentCount = 5,
    OuterSegmentCount = 6,
    HoleCount = 7,
    LongestOuterSegmentIndex = 8,
    IsClockwise = 9,
    EPCGPolygon2DDataProperties_MAX = 10,
}

---@enum EPCGPolygon2DProperties
local EPCGPolygon2DProperties = {
    Position = 0,
    Rotation = 1,
    SegmentIndex = 2,
    HoleIndex = 3,
    SegmentLength = 4,
    LocalPosition = 5,
    LocalRotation = 6,
    EPCGPolygon2DProperties_MAX = 7,
}

---@enum EPCGPolygonEndType
local EPCGPolygonEndType = {
    Polygon = 0,
    Butt = 1,
    Square = 2,
    Round = 3,
    EPCGPolygonEndType_MAX = 4,
}

---@enum EPCGPolygonJoinType
local EPCGPolygonJoinType = {
    Square = 0,
    Round = 1,
    Miter = 2,
    EPCGPolygonJoinType_MAX = 3,
}

---@enum EPCGPolygonOffsetOperation
local EPCGPolygonOffsetOperation = {
    Offset = 0,
    Open = 1,
    Close = 2,
    EPCGPolygonOffsetOperation_MAX = 3,
}

---@enum EPCGPolygonOperation
local EPCGPolygonOperation = {
    Union = 0,
    Difference = 1,
    Intersection = 2,
    PairwiseIntersection = 3,
    InnerIntersection = 4,
    ExclusiveOr = 5,
    CutWithPaths = 6,
    EPCGPolygonOperation_MAX = 7,
}

---@enum EPCGPolygonOperationMetadataMode
local EPCGPolygonOperationMetadataMode = {
    None = 0,
    SourceOnly = 1,
    Full = 2,
    EPCGPolygonOperationMetadataMode_MAX = 3,
}

---@enum EPCGPrintVerbosity
local EPCGPrintVerbosity = {
    NoLogging = 0,
    Log = 5,
    Warning = 3,
    Error = 2,
    Display = 4,
    EPCGPrintVerbosity_MAX = 6,
}

---@enum EPCGProjectionColorBlendMode
local EPCGProjectionColorBlendMode = {
    SourceValue = 0,
    TargetValue = 1,
    Add = 2,
    Subtract = 3,
    Multiply = 4,
    EPCGProjectionColorBlendMode_MAX = 5,
}

---@enum EPCGProjectionTagMergeMode
local EPCGProjectionTagMergeMode = {
    Source = 0,
    Target = 1,
    Both = 2,
    EPCGProjectionTagMergeMode_MAX = 3,
}

---@enum EPCGPropertyInheritanceMode
local EPCGPropertyInheritanceMode = {
    FromInput = 0,
    Custom = 1,
    EPCGPropertyInheritanceMode_MAX = 2,
}

---@enum EPCGProxyInterfaceMode
local EPCGProxyInterfaceMode = {
    ByNativeElement = 0,
    ByBlueprintElement = 1,
    BySettings = 2,
    EPCGProxyInterfaceMode_MAX = 3,
}

---@enum EPCGRenderTargetFormat
local EPCGRenderTargetFormat = {
    R8 = 0,
    RG8 = 1,
    RGBA8 = 2,
    R16f = 4,
    RG16f = 5,
    RGBA16f = 6,
    R32f = 7,
    RG32f = 8,
    RGBA32f = 9,
    EPCGRenderTargetFormat_MAX = 10,
}

---@enum EPCGReverseSplineOperation
local EPCGReverseSplineOperation = {
    Reverse = 0,
    ForceClockwise = 1,
    ForceCounterClockwise = 2,
    EPCGReverseSplineOperation_MAX = 3,
}

---@enum EPCGSceneCaptureOrientationMode
local EPCGSceneCaptureOrientationMode = {
    FromExecutionSource = 0,
    FromBoundingShape = 1,
    Explicit = 2,
    EPCGSceneCaptureOrientationMode_MAX = 3,
}

---@enum EPCGSchedulingPolicyNetworkMode
local EPCGSchedulingPolicyNetworkMode = {
    Client = 0,
    Server = 1,
    All = 2,
    EPCGSchedulingPolicyNetworkMode_MAX = 3,
}

---@enum EPCGSelectGrammarComparator
local EPCGSelectGrammarComparator = {
    BinaryOps = 32,
    Select = 33,
    LessThan = 34,
    LessThanEqualTo = 35,
    EqualTo = 36,
    GreaterThanEqualTo = 37,
    GreaterThan = 38,
    TernaryOps = 64,
    RangeExclusive = 65,
    RangeInclusive = 66,
    EPCGSelectGrammarComparator_MAX = 67,
}

---@enum EPCGSelfPruningType
local EPCGSelfPruningType = {
    LargeToSmall = 0,
    SmallToLarge = 1,
    AllEqual = 2,
    None = 3,
    RemoveDuplicates = 4,
    EPCGSelfPruningType_MAX = 5,
}

---@enum EPCGSettingDefaultValueExtraFlags
local EPCGSettingDefaultValueExtraFlags = {
    None = 0,
    WideText = 1,
    MultiLineText = 2,
    EPCGSettingDefaultValueExtraFlags_MAX = 3,
}

---@enum EPCGSettingsExecutionMode
local EPCGSettingsExecutionMode = {
    Enabled = 0,
    Debug = 1,
    Isolated = 2,
    Disabled = 3,
    EPCGSettingsExecutionMode_MAX = 4,
}

---@enum EPCGSettingsType
local EPCGSettingsType = {
    InputOutput = 0,
    Spatial = 1,
    Density = 2,
    Blueprint = 3,
    Metadata = 4,
    Filter = 5,
    Sampler = 6,
    Spawner = 7,
    Subgraph = 8,
    Debug = 9,
    Generic = 10,
    Param = 11,
    HierarchicalGeneration = 12,
    ControlFlow = 13,
    PointOps = 14,
    GraphParameters = 15,
    Reroute = 16,
    GPU = 17,
    DynamicMesh = 18,
    DataLayers = 19,
    Resource = 20,
    EPCGSettingsType_MAX = 21,
}

---@enum EPCGSortMethod
local EPCGSortMethod = {
    Ascending = 0,
    Descending = 1,
    EPCGSortMethod_MAX = 2,
}

---@enum EPCGSpatialKeyTarget
local EPCGSpatialKeyTarget = {
    Position = 0,
    Transform = 1,
    AABB = 2,
    EPCGSpatialKeyTarget_MAX = 3,
}

---@enum EPCGSpawnActorGenerationTrigger
local EPCGSpawnActorGenerationTrigger = {
    Default = 0,
    ForceGenerate = 1,
    DoNotGenerateInEditor = 2,
    DoNotGenerate = 3,
    EPCGSpawnActorGenerationTrigger_MAX = 4,
}

---@enum EPCGSpawnActorOption
local EPCGSpawnActorOption = {
    CollapseActors = 0,
    MergePCGOnly = 1,
    NoMerging = 2,
    EPCGSpawnActorOption_MAX = 3,
}

---@enum EPCGSphereGeneration
local EPCGSphereGeneration = {
    Geodesic = 0,
    Angle = 1,
    Segments = 2,
    Random = 3,
    Poisson = 4,
    EPCGSphereGeneration_MAX = 5,
}

---@enum EPCGSpherePointOrientation
local EPCGSpherePointOrientation = {
    Radial = 0,
    Centric = 1,
    None = 2,
    EPCGSpherePointOrientation_MAX = 3,
}

---@enum EPCGSplineDataProperties
local EPCGSplineDataProperties = {
    SplineTransform = 0,
    IsClosed = 1,
    Length = 2,
    EPCGSplineDataProperties_MAX = 3,
}

---@enum EPCGSplineIntersectionOutput
local EPCGSplineIntersectionOutput = {
    IntersectionPointsOnly = 0,
    OriginalSplinesWithIntersections = 1,
    EPCGSplineIntersectionOutput_MAX = 2,
}

---@enum EPCGSplineIntersectionPointType
local EPCGSplineIntersectionPointType = {
    NotAnIntersection = 0,
    SinglePointIntersection = 1,
    IntersectionStart = 2,
    IntersectionEnd = 3,
    EPCGSplineIntersectionPointType_MAX = 4,
}

---@enum EPCGSplineIntersectionType
local EPCGSplineIntersectionType = {
    Self = 0,
    AgainstOtherSplines = 1,
    EPCGSplineIntersectionType_MAX = 2,
}

---@enum EPCGSplineMeshForwardAxis
local EPCGSplineMeshForwardAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    EPCGSplineMeshForwardAxis_MAX = 3,
}

---@enum EPCGSplineSamplingDimension
local EPCGSplineSamplingDimension = {
    OnSpline = 0,
    OnHorizontal = 1,
    OnVertical = 2,
    OnVolume = 3,
    OnInterior = 4,
    EPCGSplineSamplingDimension_MAX = 5,
}

---@enum EPCGSplineSamplingFill
local EPCGSplineSamplingFill = {
    Fill = 0,
    EdgesOnly = 1,
    EPCGSplineSamplingFill_MAX = 2,
}

---@enum EPCGSplineSamplingInteriorOrientation
local EPCGSplineSamplingInteriorOrientation = {
    Uniform = 0,
    FollowCurvature = 1,
    EPCGSplineSamplingInteriorOrientation_MAX = 2,
}

---@enum EPCGSplineSamplingMode
local EPCGSplineSamplingMode = {
    Subdivision = 0,
    Distance = 1,
    NumberOfSamples = 2,
    EPCGSplineSamplingMode_MAX = 3,
}

---@enum EPCGSplineSamplingSeedingMode
local EPCGSplineSamplingSeedingMode = {
    SeedFromPosition = 0,
    SeedFromIndex = 1,
    EPCGSplineSamplingSeedingMode_MAX = 2,
}

---@enum EPCGSplineStructProperties
local EPCGSplineStructProperties = {
    Position = 0,
    Rotation = 1,
    Scale = 2,
    Transform = 3,
    ArriveTangent = 4,
    LeaveTangent = 5,
    InterpType = 6,
    LocalPosition = 7,
    LocalRotation = 8,
    LocalScale = 9,
    LocalTransform = 10,
    EPCGSplineStructProperties_MAX = 11,
}

---@enum EPCGSplitAxis
local EPCGSplitAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    EPCGSplitAxis_MAX = 3,
}

---@enum EPCGSplitSplineDataBehavior
local EPCGSplitSplineDataBehavior = {
    KeepAllSplines = 0,
    KeepCutSplines = 1,
    KeepInteriorSplinesOnly = 2,
    EPCGSplitSplineDataBehavior_MAX = 3,
}

---@enum EPCGSplitSplineMode
local EPCGSplitSplineMode = {
    ByKey = 0,
    ByDistance = 1,
    ByAlpha = 2,
    ByPredicateOnControlPoints = 3,
    EPCGSplitSplineMode_MAX = 4,
}

---@enum EPCGStringMatchingOperator
local EPCGStringMatchingOperator = {
    Equal = 0,
    Substring = 1,
    Matches = 2,
    EPCGStringMatchingOperator_MAX = 3,
}

---@enum EPCGStructExtractorBehavior
local EPCGStructExtractorBehavior = {
    ExtractRootOnly = 0,
    NoExtract = 1,
    Extract = 2,
    EPCGStructExtractorBehavior_MAX = 3,
}

---@enum EPCGSubgraphDepthMode
local EPCGSubgraphDepthMode = {
    Depth = 0,
    RecursiveDepth = 1,
    EPCGSubgraphDepthMode_MAX = 2,
}

---@enum EPCGTagFilterOperation
local EPCGTagFilterOperation = {
    KeepOnlySelectedTags = 0,
    DeleteSelectedTags = 1,
    EPCGTagFilterOperation_MAX = 2,
}

---@enum EPCGTextureAddressMode
local EPCGTextureAddressMode = {
    Clamp = 0,
    Wrap = 1,
    EPCGTextureAddressMode_MAX = 2,
}

---@enum EPCGTextureColorChannel
local EPCGTextureColorChannel = {
    Red = 0,
    Green = 1,
    Blue = 2,
    Alpha = 3,
    EPCGTextureColorChannel_MAX = 4,
}

---@enum EPCGTextureDensityFunction
local EPCGTextureDensityFunction = {
    Ignore = 0,
    Multiply = 1,
    EPCGTextureDensityFunction_MAX = 2,
}

---@enum EPCGTextureFilter
local EPCGTextureFilter = {
    Point = 0,
    Bilinear = 1,
    EPCGTextureFilter_MAX = 2,
}

---@enum EPCGTextureMappingMethod
local EPCGTextureMappingMethod = {
    Planar = 0,
    UVCoordinates = 1,
    EPCGTextureMappingMethod_MAX = 2,
}

---@enum EPCGTextureResourceType
local EPCGTextureResourceType = {
    TextureObject = 0,
    ExportedTexture = 1,
    Invalid = 2,
    EPCGTextureResourceType_MAX = 3,
}

---@enum EPCGTransformLerpMode
local EPCGTransformLerpMode = {
    QuatInterp = 0,
    EulerInterp = 1,
    DualQuatInterp = 2,
    EPCGTransformLerpMode_MAX = 3,
}

---@enum EPCGTypeConversion
local EPCGTypeConversion = {
    NoConversionRequired = 0,
    CollapseToPoint = 1,
    Filter = 2,
    MakeConcrete = 3,
    SplineToSurface = 4,
    Failed = 5,
    EPCGTypeConversion_MAX = 6,
}

---@enum EPCGUnionDensityFunction
local EPCGUnionDensityFunction = {
    Maximum = 0,
    ClampedAddition = 1,
    Binary = 2,
    EPCGUnionDensityFunction_MAX = 3,
}

---@enum EPCGUnionType
local EPCGUnionType = {
    LeftToRightPriority = 0,
    RightToLeftPriority = 1,
    KeepAll = 2,
    EPCGUnionType_MAX = 3,
}

---@enum EPCGUnitTestDummyEnum
local EPCGUnitTestDummyEnum = {
    One = 0,
    Two = 1,
    Three = 2,
    EPCGUnitTestDummyEnum_MAX = 3,
}

---@enum EPCGUserParameterSource
local EPCGUserParameterSource = {
    Current = 0,
    Upstream = 1,
    Root = 2,
    EPCGUserParameterSource_MAX = 3,
}

---@enum EPCGWorldQueryFilter
local EPCGWorldQueryFilter = {
    None = 0,
    Include = 1,
    Exclude = 2,
    Require = 3,
    NoTagFilter = 0,
    IncludeTagged = 1,
    ExcludeTagged = 2,
    EPCGWorldQueryFilter_MAX = 4,
}

---@enum EPCGWorldQueryFilterByTag
local EPCGWorldQueryFilterByTag = {
    NoTagFilter = 0,
    IncludeTagged = 1,
    ExcludeTagged = 2,
    EPCGWorldQueryFilterByTag_MAX = 3,
}

---@enum EPCGWorldQuerySelectLandscapeHits
local EPCGWorldQuerySelectLandscapeHits = {
    Exclude = 0,
    Include = 1,
    Require = 2,
    EPCGWorldQuerySelectLandscapeHits_MAX = 3,
}

---@enum EPCGWorldRaycastMode
local EPCGWorldRaycastMode = {
    Infinite = 0,
    ScaledVector = 1,
    NormalizedWithLength = 2,
    Segments = 3,
    EPCGWorldRaycastMode_MAX = 4,
}

---@enum PCGDistanceShape
local PCGDistanceShape = {
    SphereBounds = 0,
    BoxBounds = 1,
    Center = 2,
    PCGDistanceShape_MAX = 3,
}

---@enum PCGNormalToDensityMode
local PCGNormalToDensityMode = {
    Set = 0,
    Minimum = 1,
    Maximum = 2,
    Add = 3,
    Subtract = 4,
    Multiply = 5,
    Divide = 6,
    PCGNormalToDensityMode_MAX = 7,
}

---@enum PCGSpatialNoiseMask2DMode
local PCGSpatialNoiseMask2DMode = {
    Perlin = 0,
    Caustic = 1,
    FractionalBrownian = 2,
    PCGSpatialNoiseMask2DMode_MAX = 3,
}

---@enum PCGSpatialNoiseMode
local PCGSpatialNoiseMode = {
    Perlin2D = 0,
    Caustic2D = 1,
    Voronoi2D = 2,
    FractionalBrownian2D = 3,
    EdgeMask2D = 4,
    PCGSpatialNoiseMode_MAX = 5,
}

