---@enum EAnchorStateEnum
local EAnchorStateEnum = {
    Dataflow_AnchorState_Anchored = 0,
    Dataflow_AnchorState_NotAnchored = 1,
    Dataflow_Max = 2,
}

---@enum EBooleanOperationEnum
local EBooleanOperationEnum = {
    Dataflow_And = 0,
    Dataflow_Or = 1,
    Dataflow_Not = 2,
    Dataflow_Max = 3,
}

---@enum EBoxLengthMeasurementMethod
local EBoxLengthMeasurementMethod = {
    XAxis = 0,
    YAxis = 1,
    ZAxis = 2,
    ShortestAxis = 3,
    LongestAxis = 4,
    Diagonal = 5,
    EBoxLengthMeasurementMethod_MAX = 6,
}

---@enum EClusterNeighborSelectionMethodEnum
local EClusterNeighborSelectionMethodEnum = {
    Dataflow_ClusterNeighborSelectionMethod_LargestNeighbor = 0,
    Dataflow_ClusterNeighborSelectionMethod_NearestCenter = 1,
    Dataflow_ClusterNeighborSelectionMethod_MAX = 2,
}

---@enum EClusterSizeMethodEnum
local EClusterSizeMethodEnum = {
    Dataflow_ClusterSizeMethod_ByNumber = 0,
    Dataflow_ClusterSizeMethod_ByFractionOfInput = 1,
    Dataflow_ClusterSizeMethod_BySize = 2,
    Dataflow_ClusterSizeMethod_ByGrid = 3,
    Dataflow_Max = 4,
}

---@enum ECollectionBakeTextureAttribute
local ECollectionBakeTextureAttribute = {
    None = 0,
    DistanceToExternal = 1,
    AmbientOcclusion = 2,
    Curvature = 3,
    NormalX = 4,
    NormalY = 5,
    NormalZ = 6,
    PositionX = 7,
    PositionY = 8,
    PositionZ = 9,
    ECollectionBakeTextureAttribute_MAX = 10,
}

---@enum ECompareOperation1Enum
local ECompareOperation1Enum = {
    Dataflow_Compare_Equal = 0,
    Dataflow_Compare_Smaller = 1,
    Dataflow_Compare_SmallerOrEqual = 2,
    Dataflow_Compare_Greater = 3,
    Dataflow_Compare_GreaterOrEqual = 4,
    Dataflow_Max = 5,
}

---@enum ECompareOperationEnum
local ECompareOperationEnum = {
    Dataflow_Compare_Equal = 0,
    Dataflow_Compare_Smaller = 1,
    Dataflow_Compare_SmallerOrEqual = 2,
    Dataflow_Compare_Greater = 3,
    Dataflow_Compare_GreaterOrEqual = 4,
    Dataflow_Compare_NotEqual = 5,
    Dataflow_Max = 6,
}

---@enum EConnectionContactAreaMethodEnum
local EConnectionContactAreaMethodEnum = {
    Dataflow_ConnectionContactAreaMethod_None = 0,
    Dataflow_ProximityContactFilteringMethod_ConvexHullArea = 1,
    Dataflow_Max = 2,
}

---@enum EConvexOverlapRemovalMethodEnum
local EConvexOverlapRemovalMethodEnum = {
    Dataflow_EConvexOverlapRemovalMethod_None = 0,
    Dataflow_EConvexOverlapRemovalMethod_All = 1,
    Dataflow_EConvexOverlapRemovalMethod_OnlyClusters = 2,
    Dataflow_EConvexOverlapRemovalMethod_OnlyClustersVsClusters = 3,
    Dataflow_Max = 4,
}

---@enum ECustomAttributeTypeEnum
local ECustomAttributeTypeEnum = {
    Dataflow_CustomAttributeType_UInt8 = 0,
    Dataflow_CustomAttributeType_Int32 = 1,
    Dataflow_CustomAttributeType_Float = 2,
    Dataflow_CustomAttributeType_Double = 3,
    Dataflow_CustomAttributeType_Bool = 4,
    Dataflow_CustomAttributeType_String = 5,
    Dataflow_CustomAttributeType_Vector2f = 6,
    Dataflow_CustomAttributeType_Vector3f = 7,
    Dataflow_CustomAttributeType_Vector3d = 8,
    Dataflow_CustomAttributeType_Vector4f = 9,
    Dataflow_CustomAttributeType_LinearColor = 10,
    Dataflow_CustomAttributeType_Transform = 11,
    Dataflow_CustomAttributeType_Quat4f = 12,
    Dataflow_CustomAttributeType_Box = 13,
    Dataflow_CustomAttributeType_Guid = 14,
    Dataflow_CustomAttributeType_Int32Set = 15,
    Dataflow_CustomAttributeType_Int32Array = 16,
    Dataflow_CustomAttributeType_IntVector = 17,
    Dataflow_CustomAttributeType_IntVector2 = 18,
    Dataflow_CustomAttributeType_IntVector4 = 19,
    Dataflow_CustomAttributeType_IntVector2Array = 20,
    Dataflow_CustomAttributeType_FloatArray = 21,
    Dataflow_CustomAttributeType_Vector2fArray = 22,
    Dataflow_CustomAttributeType_FVector3fArray = 23,
    Dataflow_Max = 24,
}

---@enum EDataflowBindSkeletonMethod
local EDataflowBindSkeletonMethod = {
    DirectDistance = 0,
    GeodesicVoxel = 1,
    EDataflowBindSkeletonMethod_MAX = 2,
}

---@enum EDataflowCollectionSelectionByNameMethod
local EDataflowCollectionSelectionByNameMethod = {
    Exact = 0,
    StartsWith = 1,
    EndsWith = 2,
    Contains = 3,
    EDataflowCollectionSelectionByNameMethod_MAX = 4,
}

---@enum EDataflowFieldFalloffType
local EDataflowFieldFalloffType = {
    Dataflow_FieldFalloffType_None = 0,
    Dataflow_FieldFalloffType_Linear = 1,
    Dataflow_FieldFalloffType_Inverse = 2,
    Dataflow_FieldFalloffType_Squared = 3,
    Dataflow_FieldFalloffType_Logarithmic = 4,
    Dataflow_Max = 5,
}

---@enum EDataflowFloatFieldOperationType
local EDataflowFloatFieldOperationType = {
    Dataflow_FloatFieldOperationType_Multiply = 0,
    Dataflow_FloatFieldFalloffType_Divide = 1,
    Dataflow_FloatFieldFalloffType_Add = 2,
    Dataflow_FloatFieldFalloffType_Substract = 3,
    Dataflow_FloatFieldFalloffType_Min = 4,
    Dataflow_FloatFieldFalloffType_Max = 5,
    Dataflow_Max = 6,
}

---@enum EDataflowGeometryCollectionDynamicState
local EDataflowGeometryCollectionDynamicState = {
    None = 0,
    Dynamic = 1,
    Kinematic = 2,
    Static = 3,
    EDataflowGeometryCollectionDynamicState_MAX = 4,
}

---@enum EDataflowMedialSkeletonConversionEdgeWeightMethod
local EDataflowMedialSkeletonConversionEdgeWeightMethod = {
    EdgeLength = 0,
    ArrayOrder = 1,
    AvgRadius = 2,
    EDataflowMedialSkeletonConversionEdgeWeightMethod_MAX = 3,
}

---@enum EDataflowMedialSkeletonConversionMergeDisconnectedMethod
local EDataflowMedialSkeletonConversionMergeDisconnectedMethod = {
    ConnectClosestBones = 0,
    AddTopLevelRoot = 1,
    EDataflowMedialSkeletonConversionMergeDisconnectedMethod_MAX = 2,
}

---@enum EDataflowMedialSkeletonConversionSelectRootMethod
local EDataflowMedialSkeletonConversionSelectRootMethod = {
    ClosestToPoint = 0,
    FarthestInDirection = 1,
    ClosestToBoundsCenter = 2,
    LargestSphere = 3,
    ArrayOrder = 4,
    EDataflowMedialSkeletonConversionSelectRootMethod_MAX = 5,
}

---@enum EDataflowMeshSplitIslandsMethod
local EDataflowMeshSplitIslandsMethod = {
    NoSplit = 0,
    ByMeshTopology = 1,
    ByVertexOverlap = 2,
    EDataflowMeshSplitIslandsMethod_MAX = 3,
}

---@enum EDataflowRemoveOverlapsMeshSortOrder
local EDataflowRemoveOverlapsMeshSortOrder = {
    IncreasingVolume = 0,
    DecreasingVolume = 1,
    InputOrder = 2,
    ReverseInputOrder = 3,
    EDataflowRemoveOverlapsMeshSortOrder_MAX = 4,
}

---@enum EDataflowSetFloatArrayMethod
local EDataflowSetFloatArrayMethod = {
    Random = 0,
    Noise = 1,
    ByBoundingBox = 2,
    EDataflowSetFloatArrayMethod_MAX = 3,
}

---@enum EDataflowSetMaskConditionType
local EDataflowSetMaskConditionType = {
    Dataflow_SetMaskConditionType_Always = 0,
    Dataflow_SetMaskConditionType_IFF_NOT_Interior = 1,
    Dataflow_SetMaskConditionType_IFF_NOT_Exterior = 2,
    Dataflow_Max = 3,
}

---@enum EDataflowSubdivideAutogenPolygroupsMode
local EDataflowSubdivideAutogenPolygroupsMode = {
    Never = 0,
    Always = 1,
    IfMissing = 2,
    IfMissingOrInvalid = 3,
    EDataflowSubdivideAutogenPolygroupsMode_MAX = 4,
}

---@enum EDataflowTransferVertexAttributeNodeBoundingVolume
local EDataflowTransferVertexAttributeNodeBoundingVolume = {
    Vertex = 0,
    Triangle = 1,
    Dataflow_Max = 2,
    EDataflowTransferVertexAttributeNodeBoundingVolume_MAX = 3,
}

---@enum EDataflowTransferVertexAttributeNodeFalloff
local EDataflowTransferVertexAttributeNodeFalloff = {
    Squared = 0,
    Linear = 1,
    None = 2,
    Dataflow_Max = 3,
    EDataflowTransferVertexAttributeNodeFalloff_MAX = 4,
}

---@enum EDataflowTransferVertexAttributeNodeSourceScale
local EDataflowTransferVertexAttributeNodeSourceScale = {
    Component_Edge = 0,
    Asset_Edge = 1,
    Asset_Bound = 2,
    Dataflow_Max = 3,
    EDataflowTransferVertexAttributeNodeSourceScale_MAX = 4,
}

---@enum EDataflowTransferVertexAttributeNodeTransferMethod
local EDataflowTransferVertexAttributeNodeTransferMethod = {
    Component = 0,
    Global = 1,
    None = 2,
    Dataflow_Max = 3,
    EDataflowTransferVertexAttributeNodeTransferMethod_MAX = 4,
}

---@enum EDataflowVectorFieldOperationType
local EDataflowVectorFieldOperationType = {
    Dataflow_VectorFieldOperationType_Multiply = 0,
    Dataflow_VectorFieldFalloffType_Divide = 1,
    Dataflow_VectorFieldFalloffType_Add = 2,
    Dataflow_VectorFieldFalloffType_Substract = 3,
    Dataflow_VectorFieldFalloffType_CrossProduct = 4,
    Dataflow_Max = 5,
}

---@enum EDataflowVisualizeFractureColoringType
local EDataflowVisualizeFractureColoringType = {
    ColorByParent = 0,
    ColorByLevel = 1,
    ColorByCluster = 2,
    ColorByLeafLevel = 3,
    ColorByLeaf = 4,
    ColorByAttr = 5,
    EDataflowVisualizeFractureColoringType_MAX = 6,
}

---@enum EDataflowWaveFunctionType
local EDataflowWaveFunctionType = {
    Dataflow_WaveFunctionType_Cosine = 0,
    Dataflow_WaveFunctionType_Gaussian = 1,
    Dataflow_WaveFunctionType_Falloff = 2,
    Dataflow_WaveFunctionType_Decay = 3,
    Dataflow_Max = 4,
}

---@enum EFilterPointSetWithMeshDataflowMethodFlags
local EFilterPointSetWithMeshDataflowMethodFlags = {
    None = 0,
    Winding = 1,
    MinDistance = 2,
    MaxDistance = 4,
    EFilterPointSetWithMeshDataflowMethodFlags_MAX = 5,
}

---@enum EFloatArrayToIntArrayFunctionEnum
local EFloatArrayToIntArrayFunctionEnum = {
    Dataflow_FloatToInt_Function_Floor = 0,
    Dataflow_FloatToInt_Function_Ceil = 1,
    Dataflow_FloatToInt_Function_Round = 2,
    Dataflow_FloatToInt_Function_Truncate = 3,
    Dataflow_FloatToInt_NonZeroToIndex = 4,
    Dataflow_FloatToInt_ZeroToIndex = 5,
    Dataflow_Max = 6,
}

---@enum EFloatToIntFunctionEnum
local EFloatToIntFunctionEnum = {
    Dataflow_FloatToInt_Function_Floor = 0,
    Dataflow_FloatToInt_Function_Ceil = 1,
    Dataflow_FloatToInt_Function_Round = 2,
    Dataflow_FloatToInt_Function_Truncate = 3,
    Dataflow_Max = 4,
}

---@enum EMakeBoxDataTypeEnum
local EMakeBoxDataTypeEnum = {
    Dataflow_MakeBox_DataType_MinMax = 0,
    Dataflow_MakeBox_DataType_CenterSize = 1,
    Dataflow_Max = 2,
}

---@enum EMathConstantsEnum
local EMathConstantsEnum = {
    Dataflow_MathConstants_Pi = 0,
    Dataflow_MathConstants_HalfPi = 1,
    Dataflow_MathConstants_TwoPi = 2,
    Dataflow_MathConstants_FourPi = 3,
    Dataflow_MathConstants_InvPi = 4,
    Dataflow_MathConstants_InvTwoPi = 5,
    Dataflow_MathConstants_Sqrt2 = 6,
    Dataflow_MathConstants_InvSqrt2 = 7,
    Dataflow_MathConstants_Sqrt3 = 8,
    Dataflow_MathConstants_InvSqrt3 = 9,
    Dataflow_FloatToInt_Function_E = 10,
    Dataflow_FloatToInt_Function_Gamma = 11,
    Dataflow_FloatToInt_Function_GoldenRatio = 12,
    Dataflow_FloatToInt_Function_ZeroTolerance = 13,
    Dataflow_Max = 14,
}

---@enum ENegativeSpaceSampleMethodDataflowEnum
local ENegativeSpaceSampleMethodDataflowEnum = {
    Uniform = 0,
    VoxelSearch = 1,
    NavigableVoxelSearch = 2,
    ENegativeSpaceSampleMethodDataflowEnum_MAX = 3,
}

---@enum EPrimitiveCollisionShapeDataflowEnum
local EPrimitiveCollisionShapeDataflowEnum = {
    Sphere = 0,
    Box = 1,
    Capsule = 2,
    EPrimitiveCollisionShapeDataflowEnum_MAX = 3,
}

---@enum EProximityContactFilteringMethodEnum
local EProximityContactFilteringMethodEnum = {
    Dataflow_ProximityContactFilteringMethod_ProjectedBoundsOverlap = 0,
    Dataflow_ProximityContactFilteringMethod_ConvexHullSharp = 1,
    Dataflow_ProximityContactFilteringMethod_ConvexHullArea = 2,
    Dataflow_Max = 3,
}

---@enum EProximityMethodEnum
local EProximityMethodEnum = {
    Dataflow_ProximityMethod_Precise = 0,
    Dataflow_ProximityMethod_ConvexHull = 1,
    Dataflow_Max = 2,
}

---@enum ERangeSettingEnum
local ERangeSettingEnum = {
    Dataflow_RangeSetting_InsideRange = 0,
    Dataflow_RangeSetting_OutsideRange = 1,
    Dataflow_Max = 2,
}

---@enum ERotationOrderEnum
local ERotationOrderEnum = {
    Dataflow_RotationOrder_XYZ = 0,
    Dataflow_RotationOrder_YZX = 1,
    Dataflow_RotationOrder_ZXY = 2,
    Dataflow_RotationOrder_XZY = 3,
    Dataflow_RotationOrder_YXZ = 4,
    Dataflow_RotationOrder_ZYX = 5,
    Dataflow_Max = 6,
}

---@enum ESelectSubjectTypeEnum
local ESelectSubjectTypeEnum = {
    Dataflow_SelectSubjectType_Vertices = 0,
    Dataflow_SelectSubjectType_BoundingBox = 1,
    Dataflow_SelectSubjectType_Centroid = 2,
    Dataflow_Max = 3,
}

---@enum ESelectionByAttrGroup
local ESelectionByAttrGroup = {
    Vertices = 0,
    Faces = 1,
    Transform = 2,
    Geometry = 3,
    Material = 4,
    Curves = 5,
    ESelectionByAttrGroup_MAX = 6,
}

---@enum ESelectionByAttrOperation
local ESelectionByAttrOperation = {
    Equal = 0,
    NotEqual = 1,
    Greater = 2,
    GreaterOrEqual = 3,
    Smaller = 4,
    SmallerOrEqual = 5,
    Maximum = 6,
    Minimum = 7,
    ESelectionByAttrOperation_MAX = 8,
}

---@enum ESelectionByMeshMethodFlags
local ESelectionByMeshMethodFlags = {
    None = 0,
    Winding = 1,
    MinDistance = 2,
    MaxDistance = 3,
    ESelectionByMeshMethodFlags_MAX = 4,
}

---@enum ESelectionToAttributeTypeFlags
local ESelectionToAttributeTypeFlags = {
    Int = 0,
    Float = 1,
    Bool = 2,
    Double = 3,
    String = 4,
    Name = 5,
    Vec2f = 6,
    Vec3f = 7,
    Vec4f = 8,
    Vec2i = 9,
    Vec3i = 10,
    Vec4i = 11,
    Color = 12,
    Transform = 13,
    Matrix = 14,
    Quat = 15,
    Box = 16,
    ESelectionToAttributeTypeFlags_MAX = 17,
}

---@enum ESetKinematicVertexSelectionKinematicValue
local ESetKinematicVertexSelectionKinematicValue = {
    SetKinematic = 0,
    SetNonKinematic = 1,
    ESetKinematicVertexSelectionKinematicValue_MAX = 2,
}

---@enum ESetMaterialOperationTypeEnum
local ESetMaterialOperationTypeEnum = {
    Dataflow_SetMaterialOperationType_Add = 0,
    Dataflow_SetMaterialOperationType_Insert = 1,
    Dataflow_Max = 2,
}

---@enum ESetOperationEnum
local ESetOperationEnum = {
    Dataflow_SetOperation_AND = 0,
    Dataflow_SetOperation_OR = 1,
    Dataflow_SetOperation_XOR = 2,
    Dataflow_SetOperation_Subtract = 3,
    Dataflow_Max = 4,
}

---@enum EStandardGroupNameEnum
local EStandardGroupNameEnum = {
    Dataflow_EStandardGroupNameEnum_Transform = 0,
    Dataflow_EStandardGroupNameEnum_Geometry = 1,
    Dataflow_EStandardGroupNameEnum_Faces = 2,
    Dataflow_EStandardGroupNameEnum_Vertices = 3,
    Dataflow_EStandardGroupNameEnum_Material = 4,
    Dataflow_EStandardGroupNameEnum_Breaking = 5,
    Dataflow_EStandardGroupNameEnum_Custom = 6,
    Dataflow_Max = 7,
}

---@enum EStatisticsOperationEnum
local EStatisticsOperationEnum = {
    Dataflow_EStatisticsOperationEnum_Min = 0,
    Dataflow_EStatisticsOperationEnum_Max = 1,
    Dataflow_EStatisticsOperationEnum_Mean = 2,
    Dataflow_EStatisticsOperationEnum_Median = 3,
    Dataflow_EStatisticsOperationEnum_Mode = 4,
    Dataflow_EStatisticsOperationEnum_Sum = 5,
    Dataflow_Max = 6,
}

---@enum ESubdivideEdgeRadiusReference
local ESubdivideEdgeRadiusReference = {
    Larger = 0,
    Smaller = 1,
    Average = 2,
    ESubdivideEdgeRadiusReference_MAX = 3,
}

---@enum EVisibiltyOptionsEnum
local EVisibiltyOptionsEnum = {
    Dataflow_VisibilityOptions_Visible = 0,
    Dataflow_VisibilityOptions_Invisible = 1,
    Dataflow_Max = 2,
}

