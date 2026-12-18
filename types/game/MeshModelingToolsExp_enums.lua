---@enum EAlignObjectsAlignToOptions
local EAlignObjectsAlignToOptions = {
    FirstSelected = 0,
    LastSelected = 1,
    Combined = 2,
    EAlignObjectsAlignToOptions_MAX = 3,
}

---@enum EAlignObjectsAlignTypes
local EAlignObjectsAlignTypes = {
    Pivots = 0,
    BoundingBoxes = 1,
    EAlignObjectsAlignTypes_MAX = 2,
}

---@enum EAlignObjectsBoxPoint
local EAlignObjectsBoxPoint = {
    Center = 0,
    Bottom = 1,
    Top = 2,
    Left = 3,
    Right = 4,
    Front = 5,
    Back = 6,
    Min = 7,
    Max = 8,
}

---@enum EBakeCurvatureClampMode
local EBakeCurvatureClampMode = {
    None = 0,
    OnlyPositive = 1,
    OnlyNegative = 2,
    EBakeCurvatureClampMode_MAX = 3,
}

---@enum EBakeCurvatureColorMode
local EBakeCurvatureColorMode = {
    Grayscale = 0,
    RedBlue = 1,
    RedGreenBlue = 2,
    EBakeCurvatureColorMode_MAX = 3,
}

---@enum EBakeCurvatureTypeMode
local EBakeCurvatureTypeMode = {
    MeanAverage = 0,
    Max = 1,
    Min = 2,
    Gaussian = 3,
}

---@enum EBakeHeightRangeMode
local EBakeHeightRangeMode = {
    Absolute = 0,
    RelativeBounds = 1,
    EBakeHeightRangeMode_MAX = 2,
}

---@enum EBakeMapType
local EBakeMapType = {
    None = 0,
    TangentSpaceNormal = 1,
    ObjectSpaceNormal = 2,
    FaceNormal = 4,
    BentNormal = 8,
    Position = 16,
    Curvature = 32,
    AmbientOcclusion = 64,
    Texture = 128,
    MultiTexture = 256,
    VertexColor = 512,
    MaterialID = 1024,
    PolyGroupID = 2048,
    One = 4096,
    Zero = 8192,
    UVShell = 16384,
    Height = 32768,
    All = 32767,
    EBakeMapType_MAX = 32769,
}

---@enum EBakeNormalSpace
local EBakeNormalSpace = {
    Tangent = 0,
    Object = 1,
    EBakeNormalSpace_MAX = 2,
}

---@enum EBakeScaleMethod
local EBakeScaleMethod = {
    BakeFullScale = 0,
    BakeNonuniformScale = 1,
    DoNotBakeScale = 2,
    EBakeScaleMethod_MAX = 3,
}

---@enum EBakeVertexChannel
local EBakeVertexChannel = {
    R = 0,
    G = 1,
    B = 2,
    A = 3,
    RGBA = 4,
    EBakeVertexChannel_MAX = 5,
}

---@enum EBakeVertexOutput
local EBakeVertexOutput = {
    RGBA = 0,
    PerChannel = 1,
    EBakeVertexOutput_MAX = 2,
}

---@enum EBakeVertexTopology
local EBakeVertexTopology = {
    CreateNew = 0,
    UseExisting = 1,
    EBakeVertexTopology_MAX = 2,
}

---@enum ECollisionGeometryMode
local ECollisionGeometryMode = {
    Default = 0,
    SimpleAndComplex = 1,
    UseSimpleAsComplex = 2,
    UseComplexAsSimple = 3,
    ECollisionGeometryMode_MAX = 4,
}

---@enum ECollisionGeometryType
local ECollisionGeometryType = {
    CopyFromInputs = 0,
    AlignedBoxes = 1,
    OrientedBoxes = 2,
    MinimalSpheres = 3,
    Capsules = 4,
    ConvexHulls = 5,
    ConvexDecompositions = 8,
    SweptHulls = 6,
    LevelSets = 7,
    MinVolume = 10,
    Empty = 11,
    ECollisionGeometryType_MAX = 12,
}

---@enum EConvexDecompositionMethod
local EConvexDecompositionMethod = {
    NavigationDriven = 0,
    VolumetricError = 1,
    EConvexDecompositionMethod_MAX = 2,
}

---@enum ECubeGridToolAction
local ECubeGridToolAction = {
    NoAction = 0,
    Push = 1,
    Pull = 2,
    Flip = 3,
    SlideForward = 4,
    SlideBack = 5,
    DecreaseGridPower = 6,
    IncreaseGridPower = 7,
    CornerMode = 8,
    ResetFromActor = 9,
    AcceptAndStartNew = 10,
    ECubeGridToolAction_MAX = 11,
}

---@enum ECubeGridToolFaceSelectionMode
local ECubeGridToolFaceSelectionMode = {
    OutsideBasedOnNormal = 0,
    InsideBasedOnNormal = 1,
    OutsideBasedOnViewRay = 2,
    InsideBasedOnViewRay = 3,
    ECubeGridToolFaceSelectionMode_MAX = 4,
}

---@enum EDrawPolyPathExtrudeDirection
local EDrawPolyPathExtrudeDirection = {
    SelectionNormal = 0,
    WorldX = 1,
    WorldY = 2,
    WorldZ = 3,
    LocalX = 4,
    LocalY = 5,
    LocalZ = 6,
    EDrawPolyPathExtrudeDirection_MAX = 7,
}

---@enum EDrawPolyPathExtrudeMode
local EDrawPolyPathExtrudeMode = {
    Flat = 0,
    Fixed = 1,
    Interactive = 2,
    RampFixed = 3,
    RampInteractive = 4,
    EDrawPolyPathExtrudeMode_MAX = 5,
}

---@enum EDrawPolyPathRadiusMode
local EDrawPolyPathRadiusMode = {
    Fixed = 0,
    Interactive = 1,
    EDrawPolyPathRadiusMode_MAX = 2,
}

---@enum EDrawPolyPathWidthMode
local EDrawPolyPathWidthMode = {
    Fixed = 0,
    Interactive = 1,
    EDrawPolyPathWidthMode_MAX = 2,
}

---@enum EEditPivotSnapDragRotationMode
local EEditPivotSnapDragRotationMode = {
    Align = 1,
    AlignFlipped = 2,
    LastValue = 3,
    EEditPivotSnapDragRotationMode_MAX = 4,
}

---@enum EEditPivotToolActions
local EEditPivotToolActions = {
    NoAction = 0,
    Center = 1,
    Bottom = 2,
    Top = 3,
    Left = 4,
    Right = 5,
    Front = 6,
    Back = 7,
    WorldOrigin = 8,
    EEditPivotToolActions_MAX = 9,
}

---@enum EExtractCollisionOutputType
local EExtractCollisionOutputType = {
    Simple = 0,
    Complex = 1,
    EExtractCollisionOutputType_MAX = 2,
}

---@enum EExtractSplineMode
local EExtractSplineMode = {
    PlaneCut = 1,
    OpenBoundary = 2,
    PolygroupLoops = 3,
    EExtractSplineMode_MAX = 4,
}

---@enum EExtrudeMeshSelectionInteractionMode
local EExtrudeMeshSelectionInteractionMode = {
    Interactive = 0,
    Fixed = 1,
    EExtrudeMeshSelectionInteractionMode_MAX = 2,
}

---@enum EExtrudeMeshSelectionRegionModifierMode
local EExtrudeMeshSelectionRegionModifierMode = {
    OriginalShape = 0,
    FlattenToPlane = 1,
    RaycastToPlane = 2,
    EExtrudeMeshSelectionRegionModifierMode_MAX = 3,
}

---@enum EMeshFacesColorMode
local EMeshFacesColorMode = {
    None = 0,
    ByGroup = 1,
    ByMaterialID = 2,
    ByUVIsland = 3,
    EMeshFacesColorMode_MAX = 4,
}

---@enum EMeshInspectorMaterialMode
local EMeshInspectorMaterialMode = {
    Original = 0,
    FlatShaded = 1,
    Grey = 2,
    Transparent = 3,
    TangentNormal = 4,
    VertexColor = 5,
    GroupColor = 6,
    Checkerboard = 7,
    Override = 8,
    EMeshInspectorMaterialMode_MAX = 9,
}

---@enum EMeshInspectorToolDrawIndexMode
local EMeshInspectorToolDrawIndexMode = {
    None = 0,
    VertexID = 1,
    TriangleID = 2,
    GroupID = 3,
    EdgeID = 4,
    EMeshInspectorToolDrawIndexMode_MAX = 5,
}

---@enum EMeshMirrorWeldNormalMode
local EMeshMirrorWeldNormalMode = {
    MirrorNormals = 0,
    AverageMirrorNormals = 1,
    EMeshMirrorWeldNormalMode_MAX = 2,
}

---@enum EMeshSelectionToolActions
local EMeshSelectionToolActions = {
    NoAction = 0,
    SelectAll = 1,
    SelectAllByMaterial = 2,
    ClearSelection = 3,
    InvertSelection = 4,
    GrowSelection = 5,
    ShrinkSelection = 6,
    ExpandToConnected = 7,
    SelectLargestComponentByTriCount = 8,
    SelectLargestComponentByArea = 9,
    OptimizeSelection = 10,
    DeleteSelected = 11,
    DisconnectSelected = 12,
    SeparateSelected = 13,
    DuplicateSelected = 14,
    FlipSelected = 15,
    CreateGroup = 16,
    SmoothBoundary = 17,
    CycleSelectionMode = 18,
    CycleViewMode = 19,
    EMeshSelectionToolActions_MAX = 20,
}

---@enum EMeshSelectionToolPrimaryMode
local EMeshSelectionToolPrimaryMode = {
    Brush = 0,
    VolumetricBrush = 1,
    AngleFiltered = 2,
    Visible = 3,
    AllConnected = 4,
    AllInGroup = 5,
    ByMaterial = 6,
    ByMaterialAll = 7,
    ByUVIsland = 8,
    AllWithinAngle = 9,
    EMeshSelectionToolPrimaryMode_MAX = 10,
}

---@enum EMirrorOperationMode
local EMirrorOperationMode = {
    MirrorAndAppend = 0,
    MirrorExisting = 1,
    EMirrorOperationMode_MAX = 2,
}

---@enum EMirrorSaveMode
local EMirrorSaveMode = {
    InputObjects = 0,
    NewObjects = 1,
    EMirrorSaveMode_MAX = 2,
}

---@enum EMirrorToolAction
local EMirrorToolAction = {
    NoAction = 0,
    ShiftToCenter = 1,
    Left = 2,
    Right = 3,
    Up = 4,
    Down = 5,
    Forward = 6,
    Backward = 7,
    EMirrorToolAction_MAX = 8,
}

---@enum EOffsetMeshSelectionDirectionMode
local EOffsetMeshSelectionDirectionMode = {
    VertexNormals = 0,
    FaceNormals = 1,
    ConstantWidth = 2,
    EOffsetMeshSelectionDirectionMode_MAX = 3,
}

---@enum EOffsetMeshSelectionInteractionMode
local EOffsetMeshSelectionInteractionMode = {
    Fixed = 0,
    EOffsetMeshSelectionInteractionMode_MAX = 1,
}

---@enum EPatternToolAxisSpacingMode
local EPatternToolAxisSpacingMode = {
    ByCount = 0,
    StepSize = 1,
    Packed = 2,
    EPatternToolAxisSpacingMode_MAX = 3,
}

---@enum EPatternToolShape
local EPatternToolShape = {
    Line = 0,
    Grid = 1,
    Circle = 2,
    EPatternToolShape_MAX = 3,
}

---@enum EPatternToolSingleAxis
local EPatternToolSingleAxis = {
    XAxis = 0,
    YAxis = 1,
    ZAxis = 2,
    EPatternToolSingleAxis_MAX = 3,
}

---@enum EPatternToolSinglePlane
local EPatternToolSinglePlane = {
    XYPlane = 0,
    XZPlane = 1,
    YZPlane = 2,
    EPatternToolSinglePlane_MAX = 3,
}

---@enum EPlaneCutToolActions
local EPlaneCutToolActions = {
    NoAction = 0,
    Cut = 1,
    FlipPlane = 2,
    EPlaneCutToolActions_MAX = 3,
}

---@enum EProjectedHullAxis
local EProjectedHullAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    SmallestBoxDimension = 3,
    SmallestVolume = 4,
    EProjectedHullAxis_MAX = 5,
}

---@enum ERevolveSplineSampleMode
local ERevolveSplineSampleMode = {
    ControlPointsOnly = 0,
    PolyLineMaxError = 1,
    UniformSpacingAlongCurve = 2,
    ERevolveSplineSampleMode_MAX = 3,
}

---@enum ESetCollisionGeometryInputMode
local ESetCollisionGeometryInputMode = {
    CombineAll = 0,
    PerInputObject = 1,
    PerMeshComponent = 2,
    PerMeshGroup = 3,
    ESetCollisionGeometryInputMode_MAX = 4,
}

---@enum ESimpleCollisionEditorToolAction
local ESimpleCollisionEditorToolAction = {
    NoAction = 0,
    AddSphere = 1,
    AddBox = 2,
    AddCapsule = 3,
    Duplicate = 4,
    DeleteSelected = 5,
    DeleteAll = 6,
    ESimpleCollisionEditorToolAction_MAX = 7,
}

---@enum ESplitMeshesMethod
local ESplitMeshesMethod = {
    ByMeshTopology = 0,
    ByVertexOverlap = 1,
    ByMaterialID = 2,
    ByPolyGroup = 3,
    ESplitMeshesMethod_MAX = 4,
}

---@enum ETransformMeshesSnapDragRotationMode
local ETransformMeshesSnapDragRotationMode = {
    Ignore = 0,
    Align = 1,
    AlignFlipped = 2,
    LastValue = 3,
    ETransformMeshesSnapDragRotationMode_MAX = 4,
}

---@enum ETransformMeshesSnapDragSource
local ETransformMeshesSnapDragSource = {
    ClickPoint = 0,
    Pivot = 1,
    LastValue = 2,
    ETransformMeshesSnapDragSource_MAX = 3,
}

---@enum ETransformMeshesTransformMode
local ETransformMeshesTransformMode = {
    SharedGizmo = 0,
    SharedGizmoLocal = 1,
    PerObjectGizmo = 2,
    LastValue = 3,
    ETransformMeshesTransformMode_MAX = 4,
}

---@enum EVoxelBlendOperation
local EVoxelBlendOperation = {
    Union = 0,
    Subtract = 1,
    EVoxelBlendOperation_MAX = 2,
}

