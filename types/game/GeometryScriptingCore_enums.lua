---@enum EBonesToCopyFromSource
local EBonesToCopyFromSource = {
    AllBones = 0,
    OnlyBoundAndParents = 1,
    OnlyBoundAndRoot = 2,
    EBonesToCopyFromSource_MAX = 3,
}

---@enum ECopyMeshToAssetUseNewMaterialsOptions
local ECopyMeshToAssetUseNewMaterialsOptions = {
    ReplaceAssetMaterials = 0,
    SetLODMaterials = 1,
    ECopyMeshToAssetUseNewMaterialsOptions_MAX = 2,
}

---@enum EDistanceFieldComputeMode
local EDistanceFieldComputeMode = {
    NarrowBand = 0,
    FullGrid = 1,
    EDistanceFieldComputeMode_MAX = 2,
}

---@enum EDistanceFieldUnits
local EDistanceFieldUnits = {
    NumberOfVoxels = 0,
    Distance = 1,
    EDistanceFieldUnits_MAX = 2,
}

---@enum EGeometryScriptAxis
local EGeometryScriptAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    EGeometryScriptAxis_MAX = 3,
}

---@enum EGeometryScriptBakeBitDepth
local EGeometryScriptBakeBitDepth = {
    ChannelBits8 = 0,
    ChannelBits16 = 1,
    EGeometryScriptBakeBitDepth_MAX = 2,
}

---@enum EGeometryScriptBakeCurvatureClampMode
local EGeometryScriptBakeCurvatureClampMode = {
    None = 0,
    OnlyPositive = 1,
    OnlyNegative = 2,
    EGeometryScriptBakeCurvatureClampMode_MAX = 3,
}

---@enum EGeometryScriptBakeCurvatureColorMode
local EGeometryScriptBakeCurvatureColorMode = {
    Grayscale = 0,
    RedBlue = 1,
    RedGreenBlue = 2,
    EGeometryScriptBakeCurvatureColorMode_MAX = 3,
}

---@enum EGeometryScriptBakeCurvatureTypeMode
local EGeometryScriptBakeCurvatureTypeMode = {
    Mean = 0,
    Max = 1,
    Min = 2,
    Gaussian = 3,
}

---@enum EGeometryScriptBakeFilteringType
local EGeometryScriptBakeFilteringType = {
    BSpline = 0,
    Box = 1,
    EGeometryScriptBakeFilteringType_MAX = 2,
}

---@enum EGeometryScriptBakeHeightRangeMode
local EGeometryScriptBakeHeightRangeMode = {
    Absolute = 0,
    RelativeBounds = 1,
    EGeometryScriptBakeHeightRangeMode_MAX = 2,
}

---@enum EGeometryScriptBakeNormalSpace
local EGeometryScriptBakeNormalSpace = {
    Tangent = 0,
    Object = 1,
    EGeometryScriptBakeNormalSpace_MAX = 2,
}

---@enum EGeometryScriptBakeOutputMode
local EGeometryScriptBakeOutputMode = {
    RGBA = 0,
    PerChannel = 1,
    EGeometryScriptBakeOutputMode_MAX = 2,
}

---@enum EGeometryScriptBakeResolution
local EGeometryScriptBakeResolution = {
    Resolution16 = 0,
    Resolution32 = 1,
    Resolution64 = 2,
    Resolution128 = 3,
    Resolution256 = 4,
    Resolution512 = 5,
    Resolution1024 = 6,
    Resolution2048 = 7,
    Resolution4096 = 8,
    Resolution8192 = 9,
    EGeometryScriptBakeResolution_MAX = 10,
}

---@enum EGeometryScriptBakeSamplesPerPixel
local EGeometryScriptBakeSamplesPerPixel = {
    Sample1 = 0,
    Sample4 = 1,
    Sample16 = 2,
    Sample64 = 3,
    Samples256 = 4,
    EGeometryScriptBakeSamplesPerPixel_MAX = 5,
}

---@enum EGeometryScriptBakeTypes
local EGeometryScriptBakeTypes = {
    None = 0,
    TangentSpaceNormal = 1,
    ObjectSpaceNormal = 2,
    FaceNormal = 3,
    BentNormal = 4,
    Position = 5,
    Curvature = 6,
    AmbientOcclusion = 7,
    Texture = 8,
    MultiTexture = 9,
    VertexColor = 10,
    MaterialID = 11,
    Constant = 12,
    UVShell = 13,
    Height = 14,
    EGeometryScriptBakeTypes_MAX = 15,
}

---@enum EGeometryScriptBakeVertexTopology
local EGeometryScriptBakeVertexTopology = {
    CreateNew = 0,
    UseExisting = 1,
    EGeometryScriptBakeVertexTopology_MAX = 2,
}

---@enum EGeometryScriptBlurColorMode
local EGeometryScriptBlurColorMode = {
    Uniform = 0,
    EdgeLength = 1,
    CotanWeights = 2,
    EGeometryScriptBlurColorMode_MAX = 3,
}

---@enum EGeometryScriptBoneHierarchyMismatchHandling
local EGeometryScriptBoneHierarchyMismatchHandling = {
    DoNothing = 0,
    RemapGeometryToReferenceSkeleton = 1,
    CreateNewReferenceSkeleton = 2,
    EGeometryScriptBoneHierarchyMismatchHandling_MAX = 3,
}

---@enum EGeometryScriptBooleanOperation
local EGeometryScriptBooleanOperation = {
    Union = 0,
    Intersection = 1,
    Subtract = 2,
    TrimInside = 3,
    TrimOutside = 4,
    NewPolyGroupInside = 5,
    NewPolyGroupOutside = 6,
    EGeometryScriptBooleanOperation_MAX = 7,
}

---@enum EGeometryScriptBooleanOutputSpace
local EGeometryScriptBooleanOutputSpace = {
    TargetTransformSpace = 0,
    ToolTransformSpace = 1,
    SharedTransformSpace = 2,
    EGeometryScriptBooleanOutputSpace_MAX = 3,
}

---@enum EGeometryScriptClusterSimplifyConstraintLevel
local EGeometryScriptClusterSimplifyConstraintLevel = {
    Fixed = 0,
    Constrained = 1,
    Free = 2,
    EGeometryScriptClusterSimplifyConstraintLevel_MAX = 3,
}

---@enum EGeometryScriptCollisionGenerationMethod
local EGeometryScriptCollisionGenerationMethod = {
    AlignedBoxes = 0,
    OrientedBoxes = 1,
    MinimalSpheres = 2,
    Capsules = 3,
    ConvexHulls = 4,
    SweptHulls = 5,
    MinVolumeShapes = 6,
    LevelSets = 7,
    EGeometryScriptCollisionGenerationMethod_MAX = 8,
}

---@enum EGeometryScriptCombineAttributesMode
local EGeometryScriptCombineAttributesMode = {
    EnableAllMatching = 0,
    UseTarget = 1,
    UseSource = 2,
    EGeometryScriptCombineAttributesMode_MAX = 3,
}

---@enum EGeometryScriptCombineSelectionMode
local EGeometryScriptCombineSelectionMode = {
    Add = 0,
    Subtract = 1,
    Intersection = 2,
    EGeometryScriptCombineSelectionMode_MAX = 3,
}

---@enum EGeometryScriptContainmentOutcomePins
local EGeometryScriptContainmentOutcomePins = {
    Inside = 0,
    Outside = 1,
    EGeometryScriptContainmentOutcomePins_MAX = 2,
}

---@enum EGeometryScriptConvexHullSimplifyMethod
local EGeometryScriptConvexHullSimplifyMethod = {
    MeshQSlim = 0,
    AngleTolerance = 1,
    EGeometryScriptConvexHullSimplifyMethod_MAX = 2,
}

---@enum EGeometryScriptCoordinateSpace
local EGeometryScriptCoordinateSpace = {
    Local = 0,
    World = 1,
    EGeometryScriptCoordinateSpace_MAX = 2,
}

---@enum EGeometryScriptDebugMessageType
local EGeometryScriptDebugMessageType = {
    ErrorMessage = 0,
    WarningMessage = 1,
    EGeometryScriptDebugMessageType_MAX = 2,
}

---@enum EGeometryScriptEmptySelectionBehavior
local EGeometryScriptEmptySelectionBehavior = {
    FullMeshSelection = 0,
    EmptySelection = 1,
    EGeometryScriptEmptySelectionBehavior_MAX = 2,
}

---@enum EGeometryScriptErrorType
local EGeometryScriptErrorType = {
    NoError = 0,
    UnknownError = 1,
    InvalidInputs = 2,
    OperationFailed = 3,
    EGeometryScriptErrorType_MAX = 4,
}

---@enum EGeometryScriptEvaluateSplineRange
local EGeometryScriptEvaluateSplineRange = {
    FullSpline = 0,
    DistanceRange = 1,
    TimeRange_ConstantSpeed = 2,
    TimeRange_VariableSpeed = 3,
    EGeometryScriptEvaluateSplineRange_MAX = 4,
}

---@enum EGeometryScriptFillHolesMethod
local EGeometryScriptFillHolesMethod = {
    Automatic = 0,
    MinimalFill = 1,
    PolygonTriangulation = 2,
    TriangleFan = 3,
    PlanarProjection = 4,
    EGeometryScriptFillHolesMethod_MAX = 5,
}

---@enum EGeometryScriptFlareType
local EGeometryScriptFlareType = {
    SinMode = 0,
    SinSquaredMode = 1,
    TriangleMode = 2,
    EGeometryScriptFlareType_MAX = 3,
}

---@enum EGeometryScriptGenerateLightmapUVOptions
local EGeometryScriptGenerateLightmapUVOptions = {
    MatchTargetLODSetting = 0,
    GenerateLightmapUVs = 1,
    DoNotGenerateLightmapUVs = 2,
    EGeometryScriptGenerateLightmapUVOptions_MAX = 3,
}

---@enum EGeometryScriptGridSizingMethod
local EGeometryScriptGridSizingMethod = {
    GridCellSize = 0,
    GridResolution = 1,
    EGeometryScriptGridSizingMethod_MAX = 2,
}

---@enum EGeometryScriptIndexType
local EGeometryScriptIndexType = {
    Any = 0,
    Triangle = 1,
    Edge = 2,
    Vertex = 3,
    MaterialID = 4,
    PolygroupID = 5,
    EGeometryScriptIndexType_MAX = 6,
}

---@enum EGeometryScriptInitKMeansMethod
local EGeometryScriptInitKMeansMethod = {
    Random = 0,
    UniformSpacing = 1,
    EGeometryScriptInitKMeansMethod_MAX = 2,
}

---@enum EGeometryScriptLODType
local EGeometryScriptLODType = {
    MaxAvailable = 0,
    HiResSourceModel = 1,
    SourceModel = 2,
    RenderData = 3,
    EGeometryScriptLODType_MAX = 4,
}

---@enum EGeometryScriptLinearExtrudeDirection
local EGeometryScriptLinearExtrudeDirection = {
    FixedDirection = 0,
    AverageFaceNormal = 1,
    EGeometryScriptLinearExtrudeDirection_MAX = 2,
}

---@enum EGeometryScriptMathWarpType
local EGeometryScriptMathWarpType = {
    SinWave1D = 0,
    SinWave2D = 1,
    SinWave3D = 2,
    EGeometryScriptMathWarpType_MAX = 3,
}

---@enum EGeometryScriptMeshBevelSelectionMode
local EGeometryScriptMeshBevelSelectionMode = {
    TriangleArea = 0,
    AllPolygroupEdges = 1,
    SharedPolygroupEdges = 2,
    SelectedEdges = 3,
    EGeometryScriptMeshBevelSelectionMode_MAX = 4,
}

---@enum EGeometryScriptMeshDifferenceReason
local EGeometryScriptMeshDifferenceReason = {
    Unknown = 0,
    VertexCount = 1,
    TriangleCount = 2,
    EdgeCount = 3,
    Vertex = 4,
    Triangle = 5,
    Edge = 6,
    Connectivity = 7,
    Normal = 8,
    Color = 9,
    UV = 10,
    Group = 11,
    Attribute = 12,
    EGeometryScriptMeshDifferenceReason_MAX = 13,
}

---@enum EGeometryScriptMeshEditPolygroupMode
local EGeometryScriptMeshEditPolygroupMode = {
    PreserveExisting = 0,
    AutoGenerateNew = 1,
    SetConstant = 2,
    EGeometryScriptMeshEditPolygroupMode_MAX = 3,
}

---@enum EGeometryScriptMeshSelectionConversionType
local EGeometryScriptMeshSelectionConversionType = {
    NoConversion = 0,
    ToVertices = 1,
    ToTriangles = 2,
    ToPolygroups = 3,
    EGeometryScriptMeshSelectionConversionType_MAX = 4,
}

---@enum EGeometryScriptMeshSelectionType
local EGeometryScriptMeshSelectionType = {
    Vertices = 0,
    Edges = 3,
    Triangles = 1,
    Polygroups = 2,
    EGeometryScriptMeshSelectionType_MAX = 4,
}

---@enum EGeometryScriptMeshSimplificationQuadricVariant
local EGeometryScriptMeshSimplificationQuadricVariant = {
    PlaneQuadric = 0,
    TriangleQuadric = 1,
    EGeometryScriptMeshSimplificationQuadricVariant_MAX = 2,
}

---@enum EGeometryScriptMorphologicalOpType
local EGeometryScriptMorphologicalOpType = {
    Dilate = 0,
    Contract = 1,
    Close = 2,
    Open = 3,
    EGeometryScriptMorphologicalOpType_MAX = 4,
}

---@enum EGeometryScriptOffsetFacesType
local EGeometryScriptOffsetFacesType = {
    VertexNormal = 0,
    FaceNormal = 1,
    ParallelFaceOffset = 2,
    EGeometryScriptOffsetFacesType_MAX = 3,
}

---@enum EGeometryScriptOutcomePins
local EGeometryScriptOutcomePins = {
    Failure = 0,
    Success = 1,
    EGeometryScriptOutcomePins_MAX = 2,
}

---@enum EGeometryScriptPathOffsetEndType
local EGeometryScriptPathOffsetEndType = {
    Butt = 0,
    Square = 1,
    Round = 2,
    EGeometryScriptPathOffsetEndType_MAX = 3,
}

---@enum EGeometryScriptPerVertexNormalSource
local EGeometryScriptPerVertexNormalSource = {
    Computed = 0,
    AverageFromOverlay = 1,
    EGeometryScriptPerVertexNormalSource_MAX = 2,
}

---@enum EGeometryScriptPixelSamplingMethod
local EGeometryScriptPixelSamplingMethod = {
    Bilinear = 0,
    Nearest = 1,
    EGeometryScriptPixelSamplingMethod_MAX = 2,
}

---@enum EGeometryScriptPolyOffsetJoinType
local EGeometryScriptPolyOffsetJoinType = {
    Square = 0,
    Round = 1,
    Miter = 2,
    EGeometryScriptPolyOffsetJoinType_MAX = 3,
}

---@enum EGeometryScriptPolyOperationArea
local EGeometryScriptPolyOperationArea = {
    EntireSelection = 0,
    PerPolygroup = 1,
    PerTriangle = 2,
    EGeometryScriptPolyOperationArea_MAX = 3,
}

---@enum EGeometryScriptPolygonFillMode
local EGeometryScriptPolygonFillMode = {
    All = 0,
    Solid = 1,
    PositiveWinding = 2,
    NonZeroWinding = 3,
    NegativeWinding = 4,
    OddWinding = 5,
    EGeometryScriptPolygonFillMode_MAX = 6,
}

---@enum EGeometryScriptPrimitiveOriginMode
local EGeometryScriptPrimitiveOriginMode = {
    Center = 0,
    Base = 1,
    EGeometryScriptPrimitiveOriginMode_MAX = 2,
}

---@enum EGeometryScriptPrimitivePolygroupMode
local EGeometryScriptPrimitivePolygroupMode = {
    SingleGroup = 0,
    PerFace = 1,
    PerQuad = 2,
    EGeometryScriptPrimitivePolygroupMode_MAX = 3,
}

---@enum EGeometryScriptPrimitiveUVMode
local EGeometryScriptPrimitiveUVMode = {
    Uniform = 0,
    ScaleToFill = 1,
    EGeometryScriptPrimitiveUVMode_MAX = 2,
}

---@enum EGeometryScriptPruneBoneWeightsAssignmentType
local EGeometryScriptPruneBoneWeightsAssignmentType = {
    RenormalizeRemaining = 0,
    ReassignToParent = 1,
    EGeometryScriptPruneBoneWeightsAssignmentType_MAX = 2,
}

---@enum EGeometryScriptRemeshEdgeConstraintType
local EGeometryScriptRemeshEdgeConstraintType = {
    Fixed = 0,
    Refine = 1,
    Free = 2,
    Ignore = 3,
    EGeometryScriptRemeshEdgeConstraintType_MAX = 4,
}

---@enum EGeometryScriptRemeshSmoothingType
local EGeometryScriptRemeshSmoothingType = {
    Uniform = 0,
    UVPreserving = 1,
    Mixed = 2,
    EGeometryScriptRemeshSmoothingType_MAX = 3,
}

---@enum EGeometryScriptRemoveHiddenTrianglesMethod
local EGeometryScriptRemoveHiddenTrianglesMethod = {
    FastWindingNumber = 0,
    RaycastOcclusionTest = 1,
    EGeometryScriptRemoveHiddenTrianglesMethod_MAX = 2,
}

---@enum EGeometryScriptRemoveMeshSimplificationType
local EGeometryScriptRemoveMeshSimplificationType = {
    StandardQEM = 0,
    VolumePreserving = 1,
    AttributeAware = 2,
    AttributeAwareV2 = 3,
    EGeometryScriptRemoveMeshSimplificationType_MAX = 4,
}

---@enum EGeometryScriptRepairMeshMode
local EGeometryScriptRepairMeshMode = {
    DeleteOnly = 0,
    RepairOrDelete = 1,
    RepairOrSkip = 2,
    EGeometryScriptRepairMeshMode_MAX = 3,
}

---@enum EGeometryScriptSampleSpacing
local EGeometryScriptSampleSpacing = {
    UniformDistance = 0,
    UniformTime = 1,
    ErrorTolerance = 2,
    EGeometryScriptSampleSpacing_MAX = 3,
}

---@enum EGeometryScriptSamplingDistributionMode
local EGeometryScriptSamplingDistributionMode = {
    Uniform = 0,
    Smaller = 1,
    Larger = 2,
    EGeometryScriptSamplingDistributionMode_MAX = 3,
}

---@enum EGeometryScriptSamplingWeightMode
local EGeometryScriptSamplingWeightMode = {
    WeightToRadius = 0,
    FilledWeightToRadius = 1,
    WeightedRandom = 2,
    EGeometryScriptSamplingWeightMode_MAX = 3,
}

---@enum EGeometryScriptSearchOutcomePins
local EGeometryScriptSearchOutcomePins = {
    Found = 0,
    NotFound = 1,
    EGeometryScriptSearchOutcomePins_MAX = 2,
}

---@enum EGeometryScriptSmoothBoneWeightsType
local EGeometryScriptSmoothBoneWeightsType = {
    DirectDistance = 0,
    GeodesicVoxel = 1,
    EGeometryScriptSmoothBoneWeightsType_MAX = 2,
}

---@enum EGeometryScriptSweptHullAxis
local EGeometryScriptSweptHullAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    SmallestBoxDimension = 3,
    SmallestVolume = 4,
    EGeometryScriptSweptHullAxis_MAX = 5,
}

---@enum EGeometryScriptTangentTypes
local EGeometryScriptTangentTypes = {
    FastMikkT = 0,
    PerTriangle = 1,
    StandardMikkT = 2,
    EGeometryScriptTangentTypes_MAX = 3,
}

---@enum EGeometryScriptTessellationErrorMode
local EGeometryScriptTessellationErrorMode = {
    Absolute = 0,
    Relative = 1,
    EGeometryScriptTessellationErrorMode_MAX = 2,
}

---@enum EGeometryScriptTexelDensityMode
local EGeometryScriptTexelDensityMode = {
    ApplyToIslands = 0,
    ApplyToWhole = 1,
    Normalize = 2,
    EGeometryScriptTexelDensityMode_MAX = 3,
}

---@enum EGeometryScriptTopologyConnectionType
local EGeometryScriptTopologyConnectionType = {
    Geometric = 0,
    Polygroup = 1,
    MaterialID = 2,
    EGeometryScriptTopologyConnectionType_MAX = 3,
}

---@enum EGeometryScriptUVFlattenMethod
local EGeometryScriptUVFlattenMethod = {
    ExpMap = 0,
    Conformal = 1,
    SpectralConformal = 2,
    EGeometryScriptUVFlattenMethod_MAX = 3,
}

---@enum EGeometryScriptUVIslandSource
local EGeometryScriptUVIslandSource = {
    PolyGroups = 0,
    UVIslands = 1,
    EGeometryScriptUVIslandSource_MAX = 2,
}

---@enum EGeometryScriptUVLayoutType
local EGeometryScriptUVLayoutType = {
    Transform = 0,
    Stack = 1,
    Repack = 2,
    Normalize = 3,
    EGeometryScriptUVLayoutType_MAX = 4,
}

---@enum EGeometryScriptUniformRemeshTargetType
local EGeometryScriptUniformRemeshTargetType = {
    TriangleCount = 0,
    TargetEdgeLength = 1,
    EGeometryScriptUniformRemeshTargetType_MAX = 2,
}

---@enum ENegativeSpaceSampleMethod
local ENegativeSpaceSampleMethod = {
    Uniform = 0,
    VoxelSearch = 1,
    NavigableVoxelSearch = 2,
    ENegativeSpaceSampleMethod_MAX = 3,
}

---@enum EOutputTargetMeshBones
local EOutputTargetMeshBones = {
    SourceBones = 0,
    TargetBones = 1,
    EOutputTargetMeshBones_MAX = 2,
}

---@enum ESelectiveTessellatePatternType
local ESelectiveTessellatePatternType = {
    ConcentricRings = 0,
    ESelectiveTessellatePatternType_MAX = 1,
}

---@enum ETransferBoneWeightsMethod
local ETransferBoneWeightsMethod = {
    ClosestPointOnSurface = 0,
    InpaintWeights = 1,
    ETransferBoneWeightsMethod_MAX = 2,
}

---@enum ETransferVertexColorMethod
local ETransferVertexColorMethod = {
    ClosestPointOnSurface = 0,
    Inpaint = 1,
    ETransferVertexColorMethod_MAX = 2,
}

---@enum FGeometryScriptFitOrientedBoxMethod
local FGeometryScriptFitOrientedBoxMethod = {
    FastIterative = 0,
    Precise = 1,
    FGeometryScriptFitOrientedBoxMethod_MAX = 2,
}

