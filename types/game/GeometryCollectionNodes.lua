---@meta

---@class FAbsDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FAbsDataflowNode = {}



---@class FAddCustomCollectionAttributeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field GroupName EStandardGroupNameEnum
---@field CustomGroupName FString
---@field AttrName FString
---@field CustomAttributeType ECustomAttributeTypeEnum
---@field NumElements int32
local FAddCustomCollectionAttributeDataflowNode = {}



---@class FAddDataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field ReturnValue float
local FAddDataflowNode = {}



---@class FAddMaterialToCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FaceSelection FDataflowFaceSelection
---@field Materials TArray<UMaterial>
---@field OutsideMaterial UMaterial
---@field InsideMaterial UMaterial
---@field bAssignOutsideMaterial boolean
---@field bAssignInsideMaterial boolean
local FAddMaterialToCollectionDataflowNode = {}



---@class FAddRootProxyMeshToArrayDataflowNode : FDataflowNode
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
---@field RootProxyMesh FDataflowRootProxyMesh
local FAddRootProxyMeshToArrayDataflowNode = {}



---@class FAddToMaterialInterfaceArrayDataflowNode : FDataflowNode
---@field MaterialArray TArray<UMaterialInterface>
---@field MaterialsToAdd TArray<UMaterialInterface>
local FAddToMaterialInterfaceArrayDataflowNode = {}



---@class FAddUVChannelDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field UVChannel int32
---@field DefaultValue FVector2f
local FAddUVChannelDataflowNode = {}



---@class FAppendCollectionAssetsDataflowNode : FDataflowNode
---@field Collection1 FManagedArrayCollection
---@field Collection2 FManagedArrayCollection
---@field GeometryGroupGuidsOut1 TArray<FString>
---@field GeometryGroupGuidsOut2 TArray<FString>
local FAppendCollectionAssetsDataflowNode = {}



---@class FAppendMeshesToCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AddedSelection FDataflowTransformSelection
---@field Meshes TArray<UDynamicMesh>
---@field ParentIndex int32
local FAppendMeshesToCollectionDataflowNode = {}



---@class FAppendPointsDataflowNode : FDataflowNode
---@field PointsA TArray<FVector>
---@field PointsB TArray<FVector>
---@field Points TArray<FVector>
local FAppendPointsDataflowNode = {}



---@class FApplyMeshProcessorToGeometryCollectionDataflowNode : FMeshProcessorDataflowNodeBase
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field bWeldVertices boolean
---@field bPreserveIsolatedVertices boolean
local FApplyMeshProcessorToGeometryCollectionDataflowNode = {}



---@class FApplyMeshProcessorToMeshDataflowNode : FMeshProcessorDataflowNodeBase
---@field Mesh UDynamicMesh
local FApplyMeshProcessorToMeshDataflowNode = {}



---@class FArcCosDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FArcCosDataflowNode = {}



---@class FArcSinDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FArcSinDataflowNode = {}



---@class FArcTan2DataflowNode : FDataflowNode
---@field Y float
---@field X float
---@field ReturnValue float
local FArcTan2DataflowNode = {}



---@class FArcTanDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FArcTanDataflowNode = {}



---@class FAssetRandomSeedDataflowNode : FDataflowNode
---@field Seed int32
---@field RandomSeed int32
local FAssetRandomSeedDataflowNode = {}



---@class FAssignMaterialInterfaceToCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FaceSelection FDataflowFaceSelection
---@field MaterialArray TArray<UMaterialInterface>
---@field Material UMaterialInterface
---@field MaterialIndex int32
---@field bMergeDuplicateMaterials boolean
local FAssignMaterialInterfaceToCollectionDataflowNode = {}



---@class FAutoClusterDataflowNode : FDataflowNode
---@field ClusterSizeMethod EClusterSizeMethodEnum
---@field ClusterSites int32
---@field ClusterFraction float
---@field SiteSize float
---@field ClusterGridWidth int32
---@field ClusterGridDepth int32
---@field ClusterGridHeight int32
---@field DriftIterations int32
---@field MinimumSize float
---@field bPreferConvexity boolean
---@field ConcavityTolerance float
---@field AutoCluster boolean
---@field EnforceSiteParameters boolean
---@field AvoidIsolated boolean
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FAutoClusterDataflowNode = {}



---@class FAutoUnwrapUVDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FaceSelection FDataflowFaceSelection
---@field UVChannel int32
---@field GutterSize int32
local FAutoUnwrapUVDataflowNode = {}



---@class FBakeTextureFromCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Image FDataflowImage
---@field FaceSelection FDataflowFaceSelection
---@field Resolution EDataflowImageResolution
---@field bFullyPadGutter boolean
---@field GutterSize int32
---@field bClearGutterAlpha boolean
---@field UVChannel int32
---@field RedChannel ECollectionBakeTextureAttribute
---@field GreenChannel ECollectionBakeTextureAttribute
---@field BlueChannel ECollectionBakeTextureAttribute
---@field AlphaChannel ECollectionBakeTextureAttribute
---@field MaxDistance float
---@field OcclusionRays int32
---@field OcclusionBlurRadius float
---@field CurvatureBlurRadius float
---@field VoxelResolution int32
---@field SmoothingIterations int32
---@field ThicknessFactor float
---@field MaxCurvature float
local FBakeTextureFromCollectionDataflowNode = {}



---@class FBakeTransformsInCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
local FBakeTransformsInCollectionDataflowNode = {}



---@class FBindSkeletonToMeshDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field Skeleton FDataflowSkeleton
---@field BindMethod EDataflowBindSkeletonMethod
---@field Stiffness float
---@field MaxInfluences int32
---@field VoxelResolution int32
local FBindSkeletonToMeshDataflowNode = {}



---@class FBindSkeletonToMeshDataflowNode_v2 : FDataflowNode
---@field Mesh UDataflowMesh
---@field Skeleton FDataflowSkeleton
---@field BindMethod EDataflowBindSkeletonMethod
---@field Stiffness float
---@field MaxInfluences int32
---@field VoxelResolution int32
local FBindSkeletonToMeshDataflowNode_v2 = {}



---@class FBlueprintToCollectionDataflowNode : FDataflowNode
---@field Blueprint UBlueprint
---@field bSplitComponents boolean
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterial>
---@field MaterialInstances TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
local FBlueprintToCollectionDataflowNode = {}



---@class FBlueprintToCollectionDataflowNode_v2 : FDataflowNode
---@field Blueprint UBlueprint
---@field bSplitComponents boolean
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
local FBlueprintToCollectionDataflowNode_v2 = {}



---@class FBoolArrayToFaceSelectionDataflowNode : FDataflowNode
---@field BoolAttributeData TArray<boolean>
---@field FaceSelection FDataflowFaceSelection
local FBoolArrayToFaceSelectionDataflowNode = {}



---@class FBoolToIntDataflowNode : FDataflowNode
---@field bool boolean
---@field Int int32
local FBoolToIntDataflowNode = {}



---@class FBoolToStringDataflowNode : FDataflowNode
---@field bool boolean
---@field String FString
local FBoolToStringDataflowNode = {}



---@class FBooleanOperationDataflowNode : FDataflowNode
---@field Operation EBooleanOperationEnum
---@field bBoolA boolean
---@field bBoolB boolean
---@field bResult boolean
local FBooleanOperationDataflowNode = {}



---@class FBoundingBoxAverageExtentsDataflowNode : FDataflowNode
---@field BoundingBox FBox
---@field AverageExtents float
---@field AverageHalfExtents float
---@field MinLength float
---@field MaxLength float
---@field LengthRatio float
local FBoundingBoxAverageExtentsDataflowNode = {}



---@class FBoundingBoxDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingBox FBox
---@field Center FVector
---@field Dimensions FVector
local FBoundingBoxDataflowNode = {}



---@class FBoundingBoxRatioDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field ReferenceBoxSize float
---@field BoundingBox FBox
---@field Dimensions FVector
---@field BoxRatio float
local FBoundingBoxRatioDataflowNode = {}



---@class FBoundingSphereDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingSphere FSphere
local FBoundingSphereDataflowNode = {}



---@class FBoxFalloffFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Box FBox
---@field Transform FTransform
---@field Magnitude float
---@field MinRange float
---@field MaxRange float
---@field Default float
---@field FalloffType EDataflowFieldFalloffType
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
---@field FieldSelectionMask FDataflowVertexSelection
---@field NumSamplePositions int32
local FBoxFalloffFieldDataflowNode = {}



---@class FBoxProjectUVDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field UVChannel int32
---@field GutterSize int32
---@field ProjectionScale FVector
---@field UVOffset FVector2f
---@field bAutoFitToBounds boolean
---@field bCenterBoxAtPivot boolean
---@field bUniformProjectionScale boolean
local FBoxProjectUVDataflowNode = {}



---@class FBoxToMeshDataflowNode : FDataflowNode
---@field Box FBox
---@field Mesh UDynamicMesh
---@field TriangleCount int32
local FBoxToMeshDataflowNode = {}



---@class FBranchCollectionDataflowNode : FDataflowNode
---@field TrueCollection FManagedArrayCollection
---@field FalseCollection FManagedArrayCollection
---@field bCondition boolean
---@field ChosenCollection FManagedArrayCollection
local FBranchCollectionDataflowNode = {}



---@class FBranchFloatDataflowNode : FDataflowNode
---@field A float
---@field B float
---@field bCondition boolean
---@field ReturnValue float
local FBranchFloatDataflowNode = {}



---@class FBranchIntDataflowNode : FDataflowNode
---@field A int32
---@field B int32
---@field bCondition boolean
---@field ReturnValue int32
local FBranchIntDataflowNode = {}



---@class FBranchMeshDataflowNode : FDataflowNode
---@field MeshA UDynamicMesh
---@field MeshB UDynamicMesh
---@field bCondition boolean
---@field Mesh UDynamicMesh
local FBranchMeshDataflowNode = {}



---@class FBreakTransformDataflowNode : FDataflowNode
---@field Transform FTransform
---@field Translation FDataflowVectorTypes
---@field Rotation FVector
---@field Rotator FRotator
---@field Quat FQuat
---@field Scale FDataflowVectorTypes
local FBreakTransformDataflowNode = {}



---@class FBrickCutterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingBox FBox
---@field TransformSelection FDataflowTransformSelection
---@field Transform FTransform
---@field Bond EFractureBrickBondEnum
---@field BrickLength float
---@field BrickHeight float
---@field BrickDepth float
---@field RandomSeed int32
---@field ChanceToFracture float
---@field SplitIslands boolean
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
---@field NewGeometryTransformSelection FDataflowTransformSelection
local FBrickCutterDataflowNode = {}



---@class FCeilDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FCeilDataflowNode = {}



---@class FClampDataflowNode : FDataflowNode
---@field float float
---@field min float
---@field max float
---@field ReturnValue float
local FClampDataflowNode = {}



---@class FClearConvexHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FClearConvexHullsDataflowNode = {}



---@class FCloseGeometryOnCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
local FCloseGeometryOnCollectionDataflowNode = {}



---@class FClusterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FClusterDataflowNode = {}



---@class FClusterFlattenDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field OptionalTransformSelection FDataflowTransformSelection
local FClusterFlattenDataflowNode = {}



---@class FClusterIsolatedRootsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
local FClusterIsolatedRootsDataflowNode = {}



---@class FClusterMagnetDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field Iterations int32
local FClusterMagnetDataflowNode = {}



---@class FClusterMergeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FClusterMergeDataflowNode = {}



---@class FClusterMergeToNeighborsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field NeighborSelectionMethod EClusterNeighborSelectionMethodEnum
---@field MinVolumeCubeRoot float
---@field bOnlyToConnected boolean
---@field bOnlySameParent boolean
local FClusterMergeToNeighborsDataflowNode = {}



---@class FClusterScatterPointsDataflowNode : FDataflowNode
---@field NumberClustersMin int32
---@field NumberClustersMax int32
---@field PointsPerClusterMin int32
---@field PointsPerClusterMax int32
---@field ClusterRadiusFractionMin float
---@field ClusterRadiusFractionMax float
---@field ClusterRadiusOffset float
---@field RandomSeed int32
---@field BoundingBox FBox
---@field Points TArray<FVector>
local FClusterScatterPointsDataflowNode = {}



---@class FClusterUnclusterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FClusterUnclusterDataflowNode = {}



---@class FCollectionFaceSelectionCustomDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FaceIndicies FString
---@field FaceSelection FDataflowFaceSelection
local FCollectionFaceSelectionCustomDataflowNode = {}



---@class FCollectionFaceSelectionInvertDataflowNode : FDataflowNode
---@field FaceSelection FDataflowFaceSelection
local FCollectionFaceSelectionInvertDataflowNode = {}



---@class FCollectionInfoDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field MaxLevel int32
local FCollectionInfoDataflowNode = {}



---@class FCollectionSelectInternalFacesDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field FaceSelection FDataflowFaceSelection
local FCollectionSelectInternalFacesDataflowNode = {}



---@class FCollectionSelectTransformStringDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Attribute FString
---@field SearchText FString
---@field Method EDataflowCollectionSelectionByNameMethod
---@field TransformSelection FDataflowTransformSelection
local FCollectionSelectTransformStringDataflowNode = {}



---@class FCollectionSelectionAllDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionAllDataflowNode = {}



---@class FCollectionSelectionByAttrDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AttributeKey FCollectionAttributeKey
---@field Group ESelectionByAttrGroup
---@field Attribute FString
---@field Operation ESelectionByAttrOperation
---@field Value FString
---@field VertexSelection FDataflowVertexSelection
---@field FaceSelection FDataflowFaceSelection
---@field TransformSelection FDataflowTransformSelection
---@field GeometrySelection FDataflowGeometrySelection
---@field MaterialSelection FDataflowMaterialSelection
---@field CurveSelection FDataflowCurveSelection
local FCollectionSelectionByAttrDataflowNode = {}



---@class FCollectionSelectionByAttributeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Attribute FString
---@field Operation ESelectionByAttrOperation
---@field Value FString
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionByAttributeDataflowNode = {}



---@class FCollectionSelectionByMeshDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Mesh UDynamicMesh
---@field FilterMethod ESelectionByMeshMethodFlags
---@field bKeepInside boolean
---@field WindingThreshold float
---@field MinDistance float
---@field MaxDistance float
---@field bUseSignedDistance boolean
---@field bAllElementsMustBeSelected boolean
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionByMeshDataflowNode = {}



---@class FCollectionSelectionByPercentageDataflowNode : FDataflowNode
---@field Selection FDataflowSelectionTypes
---@field Percentage int32
---@field bDeterministic boolean
---@field RandomSeed int32
local FCollectionSelectionByPercentageDataflowNode = {}



---@class FCollectionSelectionByPrimitiveDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Primitive FDataflowPrimitiveTypes
---@field Transform FTransform
---@field bAllElementsMustBeSelected boolean
---@field bPositiveSide boolean
---@field PlaneSize float
---@field VertexPerEdge int32
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionByPrimitiveDataflowNode = {}



---@class FCollectionSelectionConvertDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field FaceSelection FDataflowFaceSelection
---@field VertexSelection FDataflowVertexSelection
---@field bAllElementsMustBeSelected boolean
local FCollectionSelectionConvertDataflowNode = {}



---@class FCollectionSelectionConvertDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
---@field bAllElementsMustBeSelected boolean
local FCollectionSelectionConvertDataflowNode_v2 = {}



---@class FCollectionSelectionCustomDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Indices FString
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionCustomDataflowNode = {}



---@class FCollectionSelectionInvertDataflowNode : FDataflowNode
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionInvertDataflowNode = {}



---@class FCollectionSelectionNoneDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionNoneDataflowNode = {}



---@class FCollectionSelectionRandomDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field bDeterministic boolean
---@field RandomSeed int32
---@field RandomThreshold float
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionRandomDataflowNode = {}



---@class FCollectionSelectionSetOperationDataflowNode : FDataflowNode
---@field Operation ESetOperationEnum
---@field SelectionA FDataflowSelectionTypes
---@field SelectionB FDataflowSelectionTypes
---@field Selection FDataflowSelectionTypes
local FCollectionSelectionSetOperationDataflowNode = {}



---@class FCollectionSelectionToAttributeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
---@field AttributeType ESelectionToAttributeTypeFlags
---@field Attribute FString
---@field DefaultValue FString
---@field Value FString
local FCollectionSelectionToAttributeDataflowNode = {}



---@class FCollectionSelectionToMeshesDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field bConvertSelectionToLeaves boolean
---@field bWeldVertices boolean
---@field bPreserveIsolatedVertices boolean
---@field Meshes TArray<UDynamicMesh>
local FCollectionSelectionToMeshesDataflowNode = {}



---@class FCollectionSetPivotDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Transform FTransform
local FCollectionSetPivotDataflowNode = {}



---@class FCollectionSetTransformStringValueDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field Attribute FString
---@field TextToSet FString
local FCollectionSetTransformStringValueDataflowNode = {}



---@class FCollectionToMeshDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field bCenterPivot boolean
---@field Mesh UDynamicMesh
---@field TransformSelection FDataflowTransformSelection
---@field bWeldVertices boolean
---@field bPreserveIsolatedVertices boolean
local FCollectionToMeshDataflowNode = {}



---@class FCollectionToMeshDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field bCenterPivot boolean
---@field TransformSelection FDataflowTransformSelection
---@field bWeldVertices boolean
---@field bPreserveIsolatedVertices boolean
---@field Mesh UDataflowMesh
local FCollectionToMeshDataflowNode_v2 = {}



---@class FCollectionToPointsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Points TArray<FVector>
local FCollectionToPointsDataflowNode = {}



---@class FCollectionToSkeletalMeshDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field SkeletalMesh USkeletalMesh
---@field Skeleton USkeleton
local FCollectionToSkeletalMeshDataflowNode = {}



---@class FCollectionTransformSelectionAllDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionAllDataflowNode = {}



---@class FCollectionTransformSelectionByFloatAttrDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field GroupName FString
---@field AttrName FString
---@field min float
---@field max float
---@field RangeSetting ERangeSettingEnum
---@field bInclusive boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionByFloatAttrDataflowNode = {}



---@class FCollectionTransformSelectionByIntAttrDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field GroupName FString
---@field AttrName FString
---@field min int32
---@field max int32
---@field RangeSetting ERangeSettingEnum
---@field bInclusive boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionByIntAttrDataflowNode = {}



---@class FCollectionTransformSelectionByPercentageDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Percentage int32
---@field bDeterministic boolean
---@field RandomSeed float
local FCollectionTransformSelectionByPercentageDataflowNode = {}



---@class FCollectionTransformSelectionBySizeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SizeMin float
---@field SizeMax float
---@field RangeSetting ERangeSettingEnum
---@field bInclusive boolean
---@field bUseRelativeSize boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionBySizeDataflowNode = {}



---@class FCollectionTransformSelectionByVolumeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field VolumeMin float
---@field VolumeMax float
---@field RangeSetting ERangeSettingEnum
---@field bInclusive boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionByVolumeDataflowNode = {}



---@class FCollectionTransformSelectionChildrenDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Collection FManagedArrayCollection
local FCollectionTransformSelectionChildrenDataflowNode = {}



---@class FCollectionTransformSelectionClusterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionClusterDataflowNode = {}



---@class FCollectionTransformSelectionClusterDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionClusterDataflowNode_v2 = {}



---@class FCollectionTransformSelectionContactDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Collection FManagedArrayCollection
---@field bAllowContactInParentLevels boolean
local FCollectionTransformSelectionContactDataflowNode = {}



---@class FCollectionTransformSelectionCustomDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoneIndicies FString
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionCustomDataflowNode = {}



---@class FCollectionTransformSelectionCustomDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoneIndices FString
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionCustomDataflowNode_v2 = {}



---@class FCollectionTransformSelectionFromIndexArrayDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoneIndices TArray<int32>
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionFromIndexArrayDataflowNode = {}



---@class FCollectionTransformSelectionInBoxDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Box FBox
---@field Transform FTransform
---@field Type ESelectSubjectTypeEnum
---@field bAllVerticesMustContainedInBox boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionInBoxDataflowNode = {}



---@class FCollectionTransformSelectionInSphereDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Sphere FSphere
---@field Transform FTransform
---@field Type ESelectSubjectTypeEnum
---@field bAllVerticesMustContainedInSphere boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionInSphereDataflowNode = {}



---@class FCollectionTransformSelectionInfoDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Collection FManagedArrayCollection
---@field String FString
local FCollectionTransformSelectionInfoDataflowNode = {}



---@class FCollectionTransformSelectionInvertDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionInvertDataflowNode = {}



---@class FCollectionTransformSelectionLeafDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionLeafDataflowNode = {}



---@class FCollectionTransformSelectionLevelDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Collection FManagedArrayCollection
local FCollectionTransformSelectionLevelDataflowNode = {}



---@class FCollectionTransformSelectionNoneDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionNoneDataflowNode = {}



---@class FCollectionTransformSelectionParentDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Collection FManagedArrayCollection
local FCollectionTransformSelectionParentDataflowNode = {}



---@class FCollectionTransformSelectionRandomDataflowNode : FDataflowNode
---@field bDeterministic boolean
---@field RandomSeed float
---@field RandomThreshold float
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionRandomDataflowNode = {}



---@class FCollectionTransformSelectionRootDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionRootDataflowNode = {}



---@class FCollectionTransformSelectionSetOperationDataflowNode : FDataflowNode
---@field Operation ESetOperationEnum
---@field TransformSelectionA FDataflowTransformSelection
---@field TransformSelectionB FDataflowTransformSelection
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionSetOperationDataflowNode = {}



---@class FCollectionTransformSelectionSiblingsDataflowNode : FDataflowNode
---@field TransformSelection FDataflowTransformSelection
---@field Collection FManagedArrayCollection
local FCollectionTransformSelectionSiblingsDataflowNode = {}



---@class FCollectionTransformSelectionTargetLevelDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TargetLevel int32
---@field bSkipEmbedded boolean
---@field TransformSelection FDataflowTransformSelection
local FCollectionTransformSelectionTargetLevelDataflowNode = {}



---@class FCollectionVertexSelectionByBoxDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Box FBox
---@field BoxTransform FTransform
---@field VertexSelection FDataflowVertexSelection
local FCollectionVertexSelectionByBoxDataflowNode = {}



---@class FCollectionVertexSelectionByPercentageDataflowNode : FDataflowNode
---@field VertexSelection FDataflowVertexSelection
---@field Percentage int32
---@field bDeterministic boolean
---@field RandomSeed float
local FCollectionVertexSelectionByPercentageDataflowNode = {}



---@class FCollectionVertexSelectionByPlaneDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field PlaneTransform FTransform
---@field bPositiveSide boolean
---@field VertexSelection FDataflowVertexSelection
---@field PlaneSize float
---@field PlaneResolution int32
local FCollectionVertexSelectionByPlaneDataflowNode = {}



---@class FCollectionVertexSelectionBySphereDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Sphere FSphere
---@field VertexSelection FDataflowVertexSelection
local FCollectionVertexSelectionBySphereDataflowNode = {}



---@class FCollectionVertexSelectionCustomDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field VertexIndicies FString
---@field VertexSelection FDataflowVertexSelection
local FCollectionVertexSelectionCustomDataflowNode = {}



---@class FCollectionVertexSelectionSetOperationDataflowNode : FDataflowNode
---@field Operation ESetOperationEnum
---@field VertexSelectionA FDataflowVertexSelection
---@field VertexSelectionB FDataflowVertexSelection
---@field VertexSelection FDataflowVertexSelection
local FCollectionVertexSelectionSetOperationDataflowNode = {}



---@class FCompareFloatDataflowNode : FDataflowNode
---@field Operation ECompareOperationEnum
---@field FloatA float
---@field FloatB float
---@field Result boolean
local FCompareFloatDataflowNode = {}



---@class FCompareIntDataflowNode : FDataflowNode
---@field Operation ECompareOperationEnum
---@field IntA int32
---@field IntB int32
---@field Result boolean
local FCompareIntDataflowNode = {}



---@class FComputeVolumeStatsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformIndex int32
---@field GeometryVolume float
---@field ConvexVolume float
---@field VolumeRatio float
---@field VolumePercentage float
---@field EmptySpaceCubeSize float
local FComputeVolumeStatsDataflowNode = {}



---@class FConvertMedialSkeletonToAnimationSkeletonDataflowNode : FDataflowNode
---@field MedialSkeleton FDataflowMedialSkeleton
---@field AvoidIntersectingMesh UDynamicMesh
---@field Skeleton FDataflowSkeleton
---@field EdgeWeightMethod EDataflowMedialSkeletonConversionEdgeWeightMethod
---@field MergeDisconnectedMethod EDataflowMedialSkeletonConversionMergeDisconnectedMethod
---@field SelectRootMethod EDataflowMedialSkeletonConversionSelectRootMethod
---@field RootSelectionPoint FVector
---@field RootSelectionDirection FVector
---@field RootClusterIndex int32
---@field bAddCustomAnimationRoot boolean
---@field CustomAnimationRootPosition FVector
local FConvertMedialSkeletonToAnimationSkeletonDataflowNode = {}



---@class FConvertMedialSkeletonToAnimationSkeletonDataflowNode_v2 : FDataflowNode
---@field MedialSkeleton FDataflowMedialSkeleton
---@field AvoidIntersectingMesh UDataflowMesh
---@field Skeleton FDataflowSkeleton
---@field EdgeWeightMethod EDataflowMedialSkeletonConversionEdgeWeightMethod
---@field MergeDisconnectedMethod EDataflowMedialSkeletonConversionMergeDisconnectedMethod
---@field SelectRootMethod EDataflowMedialSkeletonConversionSelectRootMethod
---@field RootSelectionPoint FVector
---@field RootSelectionDirection FVector
---@field RootClusterIndex int32
---@field bAddCustomAnimationRoot boolean
---@field CustomAnimationRootPosition FVector
local FConvertMedialSkeletonToAnimationSkeletonDataflowNode_v2 = {}



---@class FConvexHullToMeshDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field bUseRobustHulls boolean
---@field Mesh UDynamicMesh
---@field Meshes TArray<UDynamicMesh>
local FConvexHullToMeshDataflowNode = {}



---@class FCopyConvexHullsFromRootDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FromCollection FManagedArrayCollection
---@field bSkipIfEmpty boolean
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
local FCopyConvexHullsFromRootDataflowNode = {}



---@class FCosDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FCosDataflowNode = {}



---@class FCreateColorArrayFromFloatArrayDataflowNode : FDataflowNode
---@field FloatArray TArray<float>
---@field ColorArray TArray<FLinearColor>
---@field bNormalizeInput boolean
---@field Color FLinearColor
local FCreateColorArrayFromFloatArrayDataflowNode = {}



---@class FCreateGeometryCollectionFromSourcesDataflowNode : FDataflowNode
---@field Sources TArray<FGeometryCollectionSource>
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterial>
---@field MaterialInstances TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
local FCreateGeometryCollectionFromSourcesDataflowNode = {}



---@class FCreateGeometryCollectionFromSourcesDataflowNode_v2 : FDataflowNode
---@field Sources TArray<FGeometryCollectionSource>
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
local FCreateGeometryCollectionFromSourcesDataflowNode_v2 = {}



---@class FCreateLeafConvexHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SphereCovering FDataflowSphereCovering
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field GenerateMethod EGenerateConvexMethod
---@field IntersectIfComputedIsSmallerByFactor float
---@field MinExternalVolumeToIntersect float
---@field bComputeIntersectionsBeforeHull boolean
---@field SimplificationDistanceThreshold float
---@field ConvexDecompositionSettings FDataflowConvexDecompositionSettings
---@field RequireNegativeSpaceCovering FDataflowSphereCovering
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
---@field SphereCoveringDebugDrawRenderSettings FDataflowNodeSphereCoveringDebugDrawSettings
local FCreateLeafConvexHullsDataflowNode = {}



---@class FCreateNegativeSpaceSphereCovering : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SphereCovering FDataflowSphereCovering
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field SampleMethod ENegativeSpaceSampleMethodDataflowEnum
---@field bRequireSearchSampleCoverage boolean
---@field bOnlyConnectedToHull boolean
---@field TargetNumSamples int32
---@field MinSampleSpacing double
---@field NegativeSpaceTolerance double
---@field MinRadius double
---@field SphereCoveringDebugDrawRenderSettings FDataflowNodeSphereCoveringDebugDrawSettings
local FCreateNegativeSpaceSphereCovering = {}



---@class FCreateNonOverlappingConvexHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field CanExceedFraction float
---@field SimplificationDistanceThreshold float
---@field OverlapRemovalMethod EConvexOverlapRemovalMethodEnum
---@field OverlapRemovalShrinkPercent float
---@field CanRemoveFraction float
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
local FCreateNonOverlappingConvexHullsDataflowNode = {}



---@class FCrossProductDataflowNode : FDataflowNode
---@field VectorA FVector
---@field VectorB FVector
---@field ReturnValue FVector
local FCrossProductDataflowNode = {}



---@class FCubeDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FCubeDataflowNode = {}



---@class FDataflowConvertToArrayNode : FDataflowNode
---@field Array FDataflowArrayTypes
---@field Element FDataflowAllTypes
local FDataflowConvertToArrayNode = {}



---@class FDataflowConvexDecompositionSettings
---@field MinSizeToDecompose float
---@field MaxGeoToHullVolumeRatioToDecompose float
---@field ErrorTolerance float
---@field MaxHullsPerGeometry int32
---@field MinThicknessTolerance float
---@field NumAdditionalSplits int32
---@field bProtectNegativeSpace boolean
---@field bOnlyConnectedToHull boolean
---@field NegativeSpaceTolerance float
---@field NegativeSpaceMinRadius float
local FDataflowConvexDecompositionSettings = {}



---@class FDataflowGetArrayElementNode : FDataflowNode
---@field Array FDataflowArrayTypes
---@field Index int32
---@field Element FDataflowAllTypes
local FDataflowGetArrayElementNode = {}



---@class FDataflowGetArraySizeNode : FDataflowNode
---@field Array FDataflowArrayTypes
---@field Size int32
local FDataflowGetArraySizeNode = {}



---@class FDataflowMakeArrayNode : FDataflowNode
---@field Array FDataflowArrayTypes
---@field Elements TArray<FDataflowAllTypes>
local FDataflowMakeArrayNode = {}



---@class FDataflowMakeManagedArrayCollectionArrayNode : FDataflowNode
---@field Array TArray<FManagedArrayCollection>
---@field Element FManagedArrayCollection
local FDataflowMakeManagedArrayCollectionArrayNode = {}



---@class FDataflowMaterialFloatParameter
---@field Name FName
---@field Value float
local FDataflowMaterialFloatParameter = {}



---@class FDataflowMaterialParameters
---@field FloatParameters TArray<FDataflowMaterialFloatParameter>
---@field VectorParameters TArray<FDataflowMaterialVectorParameter>
---@field TextureParameters TArray<FDataflowMaterialTextureParameter>
local FDataflowMaterialParameters = {}



---@class FDataflowMaterialTextureParameter
---@field Name FName
---@field Value UTexture
local FDataflowMaterialTextureParameter = {}



---@class FDataflowMaterialVectorParameter
---@field Name FName
---@field Value FVector4
local FDataflowMaterialVectorParameter = {}



---@class FDataflowMeshAppendDataflowNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field AppendMesh UDataflowMesh
local FDataflowMeshAppendDataflowNode = {}



---@class FDataflowRootProxyMesh
---@field Mesh UStaticMesh
---@field Transform FTransform
---@field OverrideMaterials TArray<UMaterialInterface>
local FDataflowRootProxyMesh = {}



---@class FDataflowSphereCovering
local FDataflowSphereCovering = {}


---@class FDegreesToRadiansDataflowNode : FDataflowNode
---@field Degrees float
---@field Radians float
local FDegreesToRadiansDataflowNode = {}



---@class FDistanceDataflowNode : FDataflowNode
---@field PointA FVector
---@field PointB FVector
---@field ReturnValue float
local FDistanceDataflowNode = {}



---@class FDivideDataflowNode : FSafeDivideDataflowNode
local FDivideDataflowNode = {}


---@class FDivisionDataflowNode : FDataflowNode
---@field Dividend float
---@field Divisor float
---@field Remainder float
---@field ReturnValue int32
local FDivisionDataflowNode = {}



---@class FDotProductDataflowNode : FDataflowNode
---@field VectorA FVector
---@field VectorB FVector
---@field ReturnValue float
local FDotProductDataflowNode = {}



---@class FDuplicateMeshUVChannelNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field SourceUVChannel int32
---@field NewUVChannel int32
local FDuplicateMeshUVChannelNode = {}



---@class FEFitDataflowNode : FDataflowNode
---@field float float
---@field OldMin float
---@field OldMax float
---@field NewMin float
---@field NewMax float
---@field ReturnValue float
local FEFitDataflowNode = {}



---@class FExpDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FExpDataflowNode = {}



---@class FExpandBoundingBoxDataflowNode : FDataflowNode
---@field BoundingBox FBox
---@field min FVector
---@field max FVector
---@field Center FVector
---@field HalfExtents FVector
---@field Dimensions FVector
---@field Volume float
local FExpandBoundingBoxDataflowNode = {}



---@class FExpandBoundingSphereDataflowNode : FDataflowNode
---@field BoundingSphere FSphere
---@field Center FVector
---@field Radius float
---@field Volume float
local FExpandBoundingSphereDataflowNode = {}



---@class FExpandVectorDataflowNode : FDataflowNode
---@field Vector FVector
---@field X float
---@field Y float
---@field Z float
local FExpandVectorDataflowNode = {}



---@class FExplodedViewDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field UniformScale float
---@field Scale FVector
---@field Offset FVector
local FExplodedViewDataflowNode = {}



---@class FFieldMakeDenseFloatArrayDataflowNode : FDataflowNode
---@field FieldFloatInput TArray<float>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
---@field Default float
---@field FieldFloatResult TArray<float>
local FFieldMakeDenseFloatArrayDataflowNode = {}



---@class FFilterPointSetWithMeshDataflowNode : FDataflowNode
---@field TargetMesh UDynamicMesh
---@field FilterMethod uint8
---@field bKeepInside boolean
---@field WindingThreshold float
---@field MinDistance float
---@field MaxDistance float
---@field bUseSignedDistance boolean
---@field SamplePoints TArray<FVector>
local FFilterPointSetWithMeshDataflowNode = {}



---@class FFilterPointSetWithMeshDataflowNode_v2 : FDataflowNode
---@field TargetMesh UDataflowMesh
---@field FilterMethod uint8
---@field bKeepInside boolean
---@field WindingThreshold float
---@field MinDistance float
---@field MaxDistance float
---@field bUseSignedDistance boolean
---@field SamplePoints FDataflowPoints
local FFilterPointSetWithMeshDataflowNode_v2 = {}



---@class FFitDataflowNode : FDataflowNode
---@field float float
---@field OldMin float
---@field OldMax float
---@field NewMin float
---@field NewMax float
---@field ReturnValue float
local FFitDataflowNode = {}



---@class FFixTinyGeoDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field MergeType EFixTinyGeoMergeType
---@field bOnFractureLevel boolean
---@field bOnlyClusters boolean
---@field bOnlySameParent boolean
---@field bGeometryOnlySameParent boolean
---@field bFractureLevelIsAll boolean
---@field NeighborSelection EFixTinyGeoNeighborSelectionMethod
---@field bOnlyToConnected boolean
---@field bUseCollectionProximityForConnections boolean
---@field UseBoneSelection EFixTinyGeoUseBoneSelection
---@field SelectionMethod EFixTinyGeoGeometrySelectionMethod
---@field MinVolumeCubeRoot float
---@field RelativeVolume float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
local FFixTinyGeoDataflowNode = {}



---@class FFloatArrayComputeStatisticsDataflowNode : FDataflowNode
---@field FloatArray TArray<float>
---@field TransformSelection FDataflowTransformSelection
---@field OperationName EStatisticsOperationEnum
---@field Value float
---@field Indices TArray<int32>
local FFloatArrayComputeStatisticsDataflowNode = {}



---@class FFloatArrayNormalizeDataflowNode : FDataflowNode
---@field InFloatArray TArray<float>
---@field Selection FDataflowVertexSelection
---@field MinRange float
---@field MaxRange float
---@field OutFloatArray TArray<float>
local FFloatArrayNormalizeDataflowNode = {}



---@class FFloatArrayToIntArrayDataflowNode : FDataflowNode
---@field Function EFloatArrayToIntArrayFunctionEnum
---@field FloatArray TArray<float>
---@field IntArray TArray<int32>
local FFloatArrayToIntArrayDataflowNode = {}



---@class FFloatArrayToVertexSelectionDataflowNode : FDataflowNode
---@field FloatArray TArray<float>
---@field Operation ECompareOperation1Enum
---@field Threshold float
---@field VertexSelection FDataflowVertexSelection
local FFloatArrayToVertexSelectionDataflowNode = {}



---@class FFloatMathExpressionDataflowNode : FDataflowNode
---@field A float
---@field B float
---@field C float
---@field D float
---@field Expression FString
---@field ReturnValue float
local FFloatMathExpressionDataflowNode = {}



---@class FFloatToDoubleDataflowNode : FDataflowNode
---@field float float
---@field Double double
local FFloatToDoubleDataflowNode = {}



---@class FFloatToIntDataflowNode : FDataflowNode
---@field Function EFloatToIntFunctionEnum
---@field float float
---@field Int int32
local FFloatToIntDataflowNode = {}



---@class FFloatToStringDataflowNode : FDataflowNode
---@field float float
---@field String FString
local FFloatToStringDataflowNode = {}



---@class FFloorDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FFloorDataflowNode = {}



---@class FFracDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FFracDataflowNode = {}



---@class FGenerateClusterConvexHullsFromChildrenHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SphereCovering FDataflowSphereCovering
---@field ConvexCount int32
---@field ErrorTolerance double
---@field bPreferExternalCollisionShapes boolean
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field MergeProximityFilter EConvexHullProximityFilter
---@field MergeProximityDistanceThreshold float
---@field bAllowMergingLeafHulls boolean
---@field RequireNegativeSpaceCovering FDataflowSphereCovering
---@field bProtectNegativeSpace boolean
---@field SampleMethod ENegativeSpaceSampleMethodDataflowEnum
---@field bRequireSearchSampleCoverage boolean
---@field bOnlyConnectedToHull boolean
---@field TargetNumSamples int32
---@field MinSampleSpacing double
---@field NegativeSpaceTolerance double
---@field MinRadius double
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
---@field SphereCoveringDebugDrawRenderSettings FDataflowNodeSphereCoveringDebugDrawSettings
local FGenerateClusterConvexHullsFromChildrenHullsDataflowNode = {}



---@class FGenerateClusterConvexHullsFromLeafHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SphereCovering FDataflowSphereCovering
---@field ConvexCount int32
---@field ErrorTolerance double
---@field bPreferExternalCollisionShapes boolean
---@field AllowMerges EAllowConvexMergeMethod
---@field MergeProximityFilter EConvexHullProximityFilter
---@field MergeProximityDistanceThreshold float
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field bAllowMergingLeafHulls boolean
---@field RequireNegativeSpaceCovering FDataflowSphereCovering
---@field bProtectNegativeSpace boolean
---@field SampleMethod ENegativeSpaceSampleMethodDataflowEnum
---@field bRequireSearchSampleCoverage boolean
---@field bOnlyConnectedToHull boolean
---@field TargetNumSamples int32
---@field MinSampleSpacing double
---@field NegativeSpaceTolerance double
---@field MinRadius double
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
---@field SphereCoveringDebugDrawRenderSettings FDataflowNodeSphereCoveringDebugDrawSettings
local FGenerateClusterConvexHullsFromLeafHullsDataflowNode = {}



---@class FGeometryCollectionSetKinematicVertexSelectionNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field VertexSelection FDataflowVertexSelection
---@field KinematicValue ESetKinematicVertexSelectionKinematicValue
local FGeometryCollectionSetKinematicVertexSelectionNode = {}



---@class FGeometryCollectionTerminalDataflowNode : FDataflowTerminalNode
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterial>
---@field MaterialInstances TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
local FGeometryCollectionTerminalDataflowNode = {}



---@class FGeometryCollectionTerminalDataflowNode_v2 : FDataflowTerminalNode
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
local FGeometryCollectionTerminalDataflowNode_v2 = {}



---@class FGeometryCollectionToCollectionDataflowNode : FDataflowNode
---@field GeometryCollection UGeometryCollection
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterial>
---@field MaterialInstances TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
local FGeometryCollectionToCollectionDataflowNode = {}



---@class FGeometryCollectionToCollectionDataflowNode_v2 : FDataflowNode
---@field GeometryCollection UGeometryCollection
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
local FGeometryCollectionToCollectionDataflowNode_v2 = {}



---@class FGeometryCollectionTransferVertexAttributeNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FromCollection FManagedArrayCollection
---@field AttributeKey FCollectionAttributeKey
---@field TransferMethod EDataflowTransferVertexAttributeNodeTransferMethod
---@field BoundingVolumeType EDataflowTransferVertexAttributeNodeBoundingVolume
---@field SourceScale EDataflowTransferVertexAttributeNodeSourceScale
---@field Falloff EDataflowTransferVertexAttributeNodeFalloff
---@field FalloffThreshold float
---@field EdgeMultiplier float
---@field BoundMultiplier float
---@field TransformNameSuffix FString
local FGeometryCollectionTransferVertexAttributeNode = {}



---@class FGeometryCollectionTransferVertexSkinWeightsNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FromCollection FManagedArrayCollection
---@field TransferMethod EDataflowTransferVertexAttributeNodeTransferMethod
---@field BoundingVolumeType EDataflowTransferVertexAttributeNodeBoundingVolume
---@field SourceScale EDataflowTransferVertexAttributeNodeSourceScale
---@field Falloff EDataflowTransferVertexAttributeNodeFalloff
---@field FalloffThreshold float
---@field EdgeMultiplier float
---@field BoundMultiplier float
---@field TransformNameSuffix FString
local FGeometryCollectionTransferVertexSkinWeightsNode = {}



---@class FGeometryCollectionVertexScalarToVertexIndicesNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AttributeKey FCollectionAttributeKey
---@field SelectionThreshold float
---@field VertexIndices TArray<int32>
local FGeometryCollectionVertexScalarToVertexIndicesNode = {}



---@class FGeometrySelectionToVertexSelectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field GeometryIndices FString
---@field GeometrySelection FDataflowGeometrySelection
---@field VertexSelection FDataflowVertexSelection
local FGeometrySelectionToVertexSelectionDataflowNode = {}



---@class FGetArrayElementDataflowNode : FDataflowNode
---@field Index int32
---@field Points TArray<FVector>
---@field Point FVector
local FGetArrayElementDataflowNode = {}



---@class FGetBoolOverrideFromAssetDataflowNode : FDataflowOverrideNode
---@field bool boolean
---@field BoolDefault boolean
local FGetBoolOverrideFromAssetDataflowNode = {}



---@class FGetBoundingBoxesFromCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field BoundingBoxes TArray<FBox>
local FGetBoundingBoxesFromCollectionDataflowNode = {}



---@class FGetBoxLengthsDataflowNode : FDataflowNode
---@field Boxes TArray<FBox>
---@field Lengths TArray<float>
---@field MeasurementMethod EBoxLengthMeasurementMethod
local FGetBoxLengthsDataflowNode = {}



---@class FGetCentroidsFromCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field bColorByLevel boolean
---@field Color FLinearColor
---@field bSizeByLevel boolean
---@field Size float
---@field PointSize FRuntimeFloatCurve
---@field Centroids TArray<FVector>
---@field Levels TArray<int32>
local FGetCentroidsFromCollectionDataflowNode = {}



---@class FGetCollectionAttributeDataTypedDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AttributeKey FCollectionAttributeKey
---@field GroupName EStandardGroupNameEnum
---@field CustomGroupName FString
---@field AttrName FString
---@field BoolAttributeData TArray<boolean>
---@field FloatAttributeData TArray<float>
---@field DoubleAttributeData TArray<double>
---@field Int32AttributeData TArray<int32>
---@field StringAttributeData TArray<FString>
---@field Vector3fAttributeData TArray<FVector3f>
---@field Vector3dAttributeData TArray<FVector3d>
---@field LinearColorAttributeData TArray<FLinearColor>
local FGetCollectionAttributeDataTypedDataflowNode = {}



---@class FGetCollectionAttributeDataTypedDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AttributeKey FCollectionAttributeKey
---@field GroupName EStandardGroupNameEnum
---@field CustomGroupName FString
---@field AttrName FString
---@field BoolAttributeData TArray<boolean>
---@field NumericArray FDataflowNumericArrayTypes
---@field VectorArray FDataflowVectorArrayTypes
---@field StringArray FDataflowStringArrayTypes
local FGetCollectionAttributeDataTypedDataflowNode_v2 = {}



---@class FGetCollectionFromAssetDataflowNode : FDataflowNode
---@field CollectionAsset UGeometryCollection
---@field Collection FManagedArrayCollection
local FGetCollectionFromAssetDataflowNode = {}



---@class FGetConvexHullVolumeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field Volume float
---@field bSumChildrenForClustersWithoutHulls boolean
---@field bVolumeOfUnion boolean
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
local FGetConvexHullVolumeDataflowNode = {}



---@class FGetFloatArrayElementDataflowNode : FDataflowNode
---@field Index int32
---@field FloatArray TArray<float>
---@field FloatValue float
local FGetFloatArrayElementDataflowNode = {}



---@class FGetFloatOverrideFromAssetDataflowNode : FDataflowOverrideNode
---@field float float
---@field FloatDefault float
local FGetFloatOverrideFromAssetDataflowNode = {}



---@class FGetFromMaterialInterfaceArrayDataflowNode : FDataflowNode
---@field MaterialArray TArray<UMaterialInterface>
---@field Material UMaterialInterface
---@field Index int32
local FGetFromMaterialInterfaceArrayDataflowNode = {}



---@class FGetGeometryCollectionAssetDataflowNode : FDataflowNode
---@field Asset UGeometryCollection
local FGetGeometryCollectionAssetDataflowNode = {}



---@class FGetGeometryCollectionSourcesDataflowNode : FDataflowNode
---@field Asset UGeometryCollection
---@field Sources TArray<FGeometryCollectionSource>
local FGetGeometryCollectionSourcesDataflowNode = {}



---@class FGetIntOverrideFromAssetDataflowNode : FDataflowOverrideNode
---@field Int int32
---@field IntDefault int32
local FGetIntOverrideFromAssetDataflowNode = {}



---@class FGetMaterialFromMaterialsArrayDataflowNode : FDataflowNode
---@field Materials TArray<UMaterial>
---@field Material UMaterial
---@field MaterialIdx int32
local FGetMaterialFromMaterialsArrayDataflowNode = {}



---@class FGetMaterialInterfaceArraySizeDataflowNode : FDataflowNode
---@field MaterialArray TArray<UMaterialInterface>
---@field Size int32
local FGetMaterialInterfaceArraySizeDataflowNode = {}



---@class FGetMaterialInterfaceAssetDataflowNode : FDataflowNode
---@field Material UMaterialInterface
local FGetMaterialInterfaceAssetDataflowNode = {}



---@class FGetMeshBoundingBoxDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field BoundingBox FBox
---@field Center FVector
---@field Dimensions FVector
local FGetMeshBoundingBoxDataflowNode = {}



---@class FGetMeshBoundingBoxDataflowNode_v2 : FDataflowNode
---@field Mesh UDataflowMesh
---@field BoundingBox FBox
---@field Center FVector
---@field Dimensions FVector
local FGetMeshBoundingBoxDataflowNode_v2 = {}



---@class FGetMeshBoundingSphereDataflowNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field BoundingSphere FSphere
---@field Center FVector
---@field Radius float
local FGetMeshBoundingSphereDataflowNode = {}



---@class FGetMeshDataDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field VertexCount int32
---@field EdgeCount int32
---@field TriangleCount int32
local FGetMeshDataDataflowNode = {}



---@class FGetNumArrayElementsDataflowNode : FDataflowNode
---@field FloatArray TArray<float>
---@field IntArray TArray<int32>
---@field Points TArray<FVector>
---@field Vector3fArray TArray<FVector3f>
---@field NumElements int32
local FGetNumArrayElementsDataflowNode = {}



---@class FGetNumElementsInCollectionGroupDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field GroupName EStandardGroupNameEnum
---@field CustomGroupName FString
---@field NumElements int32
local FGetNumElementsInCollectionGroupDataflowNode = {}



---@class FGetNumElementsInSelectionDataflowNode : FDataflowNode
---@field Selection FDataflowSelectionTypes
---@field NumElements int32
---@field NumSelectedElements int32
local FGetNumElementsInSelectionDataflowNode = {}



---@class FGetRootIndexFromCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field RootIndex int32
local FGetRootIndexFromCollectionDataflowNode = {}



---@class FGetSchemaDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field String FString
local FGetSchemaDataflowNode = {}



---@class FGetStringOverrideFromAssetDataflowNode : FDataflowOverrideNode
---@field String FString
---@field StringDefault FString
local FGetStringOverrideFromAssetDataflowNode = {}



---@class FGridScatterPointsDataflowNode : FDataflowNode
---@field NumberOfPointsInX int32
---@field NumberOfPointsInY int32
---@field NumberOfPointsInZ int32
---@field RandomSeed int32
---@field MaxRandomDisplacementX float
---@field MaxRandomDisplacementY float
---@field MaxRandomDisplacementZ float
---@field BoundingBox FBox
---@field Points TArray<FVector>
local FGridScatterPointsDataflowNode = {}



---@class FHashStringDataflowNode : FDataflowNode
---@field String FString
---@field Hash int32
local FHashStringDataflowNode = {}



---@class FHashVectorDataflowNode : FDataflowNode
---@field Vector FVector
---@field Hash int32
local FHashVectorDataflowNode = {}



---@class FIntToBoolDataflowNode : FDataflowNode
---@field Int int32
---@field bool boolean
local FIntToBoolDataflowNode = {}



---@class FIntToDoubleDataflowNode : FDataflowNode
---@field Int int32
---@field Double double
local FIntToDoubleDataflowNode = {}



---@class FIntToFloatDataflowNode : FDataflowNode
---@field Int int32
---@field float float
local FIntToFloatDataflowNode = {}



---@class FIntToStringDataflowNode : FDataflowNode
---@field Int int32
---@field String FString
local FIntToStringDataflowNode = {}



---@class FInverseSqrtDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FInverseSqrtDataflowNode = {}



---@class FInvertTransformDataflowNode : FDataflowNode
---@field InTransform FTransform
---@field OutTransform FTransform
local FInvertTransformDataflowNode = {}



---@class FIsNearlyZeroDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue boolean
local FIsNearlyZeroDataflowNode = {}



---@class FLengthDataflowNode : FDataflowNode
---@field Vector FVector
---@field ReturnValue float
local FLengthDataflowNode = {}



---@class FLerpDataflowNode : FDataflowNode
---@field A float
---@field B float
---@field Alpha float
---@field ReturnValue float
local FLerpDataflowNode = {}



---@class FLogDataflowNode : FDataflowNode
---@field base float
---@field A float
---@field ReturnValue float
local FLogDataflowNode = {}



---@class FLogStringDataflowNode : FDataflowNode
---@field bPrintToLog boolean
---@field String FString
local FLogStringDataflowNode = {}



---@class FLogeDataflowNode : FDataflowNode
---@field A float
---@field ReturnValue float
local FLogeDataflowNode = {}



---@class FMakeBoxDataflowNode : FDataflowNode
---@field DataType EMakeBoxDataTypeEnum
---@field min FVector
---@field max FVector
---@field Center FVector
---@field Size FVector
---@field Box FBox
local FMakeBoxDataflowNode = {}



---@class FMakeCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field bAddRootTransform boolean
local FMakeCollectionDataflowNode = {}



---@class FMakeDataflowConvexDecompositionSettingsNode : FDataflowNode
---@field MinSizeToDecompose float
---@field MaxGeoToHullVolumeRatioToDecompose float
---@field ErrorTolerance float
---@field MaxHullsPerGeometry int32
---@field MinThicknessTolerance float
---@field NumAdditionalSplits int32
---@field bProtectNegativeSpace boolean
---@field bOnlyConnectedToHull boolean
---@field NegativeSpaceTolerance float
---@field NegativeSpaceMinRadius float
---@field DecompositionSettings FDataflowConvexDecompositionSettings
local FMakeDataflowConvexDecompositionSettingsNode = {}



---@class FMakeDataflowMeshDataflowNode : FDataflowNode
---@field InMesh UDynamicMesh
---@field InMaterials TArray<UMaterialInterface>
---@field Mesh UDataflowMesh
local FMakeDataflowMeshDataflowNode = {}



---@class FMakeFloatArrayDataflowNode : FDataflowNode
---@field NumElements int32
---@field Value float
---@field FloatArray TArray<float>
local FMakeFloatArrayDataflowNode = {}



---@class FMakeIntArrayDataflowNode : FDataflowNode
---@field Start int32
---@field Count int32
---@field bReverseOrder boolean
---@field IntArray TArray<int32>
local FMakeIntArrayDataflowNode = {}



---@class FMakeIntArrayFromListDataflowNode : FDataflowNode
---@field List FString
---@field bReverseOrder boolean
---@field IntArray TArray<int32>
local FMakeIntArrayFromListDataflowNode = {}



---@class FMakeLiteralBoolDataflowNode : FDataflowNode
---@field Value boolean
---@field bool boolean
local FMakeLiteralBoolDataflowNode = {}



---@class FMakeLiteralBoolDataflowNode_v2 : FDataflowNode
---@field bool boolean
local FMakeLiteralBoolDataflowNode_v2 = {}



---@class FMakeLiteralDoubleDataflowNode : FDataflowNode
---@field Double double
local FMakeLiteralDoubleDataflowNode = {}



---@class FMakeLiteralFloatDataflowNode : FDataflowNode
---@field Value float
---@field float float
local FMakeLiteralFloatDataflowNode = {}



---@class FMakeLiteralFloatDataflowNode_v2 : FDataflowNode
---@field float float
local FMakeLiteralFloatDataflowNode_v2 = {}



---@class FMakeLiteralIntDataflowNode : FDataflowNode
---@field Value int32
---@field Int int32
local FMakeLiteralIntDataflowNode = {}



---@class FMakeLiteralIntDataflowNode_v2 : FDataflowNode
---@field Int int32
local FMakeLiteralIntDataflowNode_v2 = {}



---@class FMakeLiteralStringDataflowNode : FDataflowNode
---@field Value FString
---@field String FString
local FMakeLiteralStringDataflowNode = {}



---@class FMakeLiteralStringDataflowNode_v2 : FDataflowNode
---@field String FString
local FMakeLiteralStringDataflowNode_v2 = {}



---@class FMakeLiteralVectorDataflowNode : FDataflowNode
---@field X float
---@field Y float
---@field Z float
---@field Vector FVector
local FMakeLiteralVectorDataflowNode = {}



---@class FMakeMaterialDataflowNode : FDataflowNode
---@field InMaterial UMaterial
---@field Material UMaterial
local FMakeMaterialDataflowNode = {}



---@class FMakeMaterialInterfaceArrayDataflowNode : FDataflowNode
---@field MaterialArray TArray<UMaterialInterface>
local FMakeMaterialInterfaceArrayDataflowNode = {}



---@class FMakeMaterialsArrayDataflowNode : FDataflowNode
---@field Materials TArray<UMaterial>
local FMakeMaterialsArrayDataflowNode = {}



---@class FMakeNumericArrayDataflowNode : FDataflowNode
---@field NumElements int32
---@field DefaultValue FDataflowNumericTypes
---@field Generator FDataflowValueGenerator
---@field Array FDataflowNumericArrayTypes
local FMakeNumericArrayDataflowNode = {}



---@class FMakePlaneDataflowNode : FDataflowNode
---@field BasePoint FVector
---@field Normal FVector
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field PlaneSizeMultiplier float
---@field Plane FPlane
local FMakePlaneDataflowNode = {}



---@class FMakePlaneDataflowNode_v2 : FDataflowNode
---@field BasePoint FVector
---@field Normal FVector
---@field Plane FDataflowPlane
local FMakePlaneDataflowNode_v2 = {}



---@class FMakePointsDataflowNode : FDataflowNode
---@field Point TArray<FVector>
---@field Points TArray<FVector>
local FMakePointsDataflowNode = {}



---@class FMakePointsDataflowNode_v2 : FDataflowNode
---@field Point TArray<FVector>
---@field Points FDataflowPoints
local FMakePointsDataflowNode_v2 = {}



---@class FMakeQuaternionDataflowNode : FDataflowNode
---@field X float
---@field Y float
---@field Z float
---@field W float
---@field Quaternion FQuat
local FMakeQuaternionDataflowNode = {}



---@class FMakeRootProxyMeshArrayDataflowNode : FDataflowNode
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
local FMakeRootProxyMeshArrayDataflowNode = {}



---@class FMakeRootProxyMeshDataflowNode : FDataflowNode
---@field Mesh UStaticMesh
---@field Transform FTransform
---@field OverrideMaterials TArray<UMaterialInterface>
---@field RootProxyMesh FDataflowRootProxyMesh
local FMakeRootProxyMeshDataflowNode = {}



---@class FMakeRotatorDataflowNode : FDataflowNode
---@field Pitch float
---@field Yaw float
---@field Roll float
---@field Rotator FRotator
local FMakeRotatorDataflowNode = {}



---@class FMakeSphereDataflowNode : FDataflowNode
---@field Center FVector
---@field Radius float
---@field Sphere FSphere
local FMakeSphereDataflowNode = {}



---@class FMakeTransformDataflowNode : FDataflowNode
---@field InTranslation FVector
---@field InRotation FVector
---@field InScale FVector
---@field OutTransform FTransform
local FMakeTransformDataflowNode = {}



---@class FMakeTransformDataflowNode_v2 : FDataflowNode
---@field Translation FVector
---@field Rotation FVector
---@field Rotator FRotator
---@field Quat FQuat
---@field Scale FVector
---@field Transform FTransform
local FMakeTransformDataflowNode_v2 = {}



---@class FMaterialInterfaceSetFloatParameterDataflowNode : FDataflowNode
---@field MaterialParameters FDataflowMaterialParameters
---@field ParameterName FDataflowStringTypes
---@field ParameterValue FDataflowNumericTypes
local FMaterialInterfaceSetFloatParameterDataflowNode = {}



---@class FMaterialInterfaceSetTexture2DParameterDataflowNode : FDataflowNode
---@field MaterialParameters FDataflowMaterialParameters
---@field ParameterName FDataflowStringTypes
---@field ParameterValue UTexture2D
local FMaterialInterfaceSetTexture2DParameterDataflowNode = {}



---@class FMaterialInterfaceSetVectorParameterDataflowNode : FDataflowNode
---@field MaterialParameters FDataflowMaterialParameters
---@field ParameterName FDataflowStringTypes
---@field ParameterValue FDataflowVectorTypes
local FMaterialInterfaceSetVectorParameterDataflowNode = {}



---@class FMaterialInterfaceTerminalDataflowNode : FDataflowTerminalNode
---@field Material UMaterialInterface
---@field AssetPath FString
---@field MaterialParameters FDataflowMaterialParameters
local FMaterialInterfaceTerminalDataflowNode = {}



---@class FMaterialInterfaceTextureOverrideDataflowNode : FDataflowNode
---@field Material UMaterialInterface
---@field TargetTexture UTexture2D
---@field OverrideTexture UTexture2D
local FMaterialInterfaceTextureOverrideDataflowNode = {}



---@class FMaterialsInfoDataflowNode : FDataflowNode
---@field Materials TArray<UMaterial>
---@field String FString
local FMaterialsInfoDataflowNode = {}



---@class FMathConstantsDataflowNode : FDataflowNode
---@field Constant EMathConstantsEnum
---@field ReturnValue float
local FMathConstantsDataflowNode = {}



---@class FMathExpressionDataflowNode : FDataflowNode
---@field A FDataflowNumericTypes
---@field B FDataflowNumericTypes
---@field C FDataflowNumericTypes
---@field D FDataflowNumericTypes
---@field Expression FString
---@field ReturnValue FDataflowNumericTypes
local FMathExpressionDataflowNode = {}



---@class FMax3DataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field FloatC float
---@field ReturnValue float
local FMax3DataflowNode = {}



---@class FMaxDataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field ReturnValue float
local FMaxDataflowNode = {}



---@class FMaxSettings
---@field MaxAttrValue float
---@field MaxColor FLinearColor
local FMaxSettings = {}



---@class FMergeConvexHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SphereCovering FDataflowSphereCovering
---@field MaxConvexCount int32
---@field ErrorTolerance double
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field MergeProximityFilter EConvexHullProximityFilter
---@field MergeProximityDistanceThreshold float
---@field RequireNegativeSpaceCovering FDataflowSphereCovering
---@field bProtectNegativeSpace boolean
---@field bComputeNegativeSpacePerBone boolean
---@field SampleMethod ENegativeSpaceSampleMethodDataflowEnum
---@field bRequireSearchSampleCoverage boolean
---@field bOnlyConnectedToHull boolean
---@field TargetNumSamples int32
---@field MinSampleSpacing double
---@field NegativeSpaceTolerance double
---@field MinRadius double
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
---@field SphereCoveringDebugDrawRenderSettings FDataflowNodeSphereCoveringDebugDrawSettings
local FMergeConvexHullsDataflowNode = {}



---@class FMergeInCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FMergeInCollectionDataflowNode = {}



---@class FMergeUVIslandsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FaceSelection FDataflowFaceSelection
---@field UVChannel int32
---@field AreaDistortionThreshold double
---@field MaxNormalDeviationDeg double
---@field NormalSmoothingRounds int32
---@field NormalSmoothingAlpha double
local FMergeUVIslandsDataflowNode = {}



---@class FMeshAppendDataflowNode : FDataflowNode
---@field Mesh1 UDynamicMesh
---@field Mesh2 UDynamicMesh
---@field Mesh UDynamicMesh
local FMeshAppendDataflowNode = {}



---@class FMeshCopyToPointsDataflowNode : FDataflowNode
---@field Points TArray<FVector>
---@field MeshToCopy UDynamicMesh
---@field Scale float
---@field Mesh UDynamicMesh
---@field Meshes TArray<UDynamicMesh>
local FMeshCopyToPointsDataflowNode = {}



---@class FMeshCutterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingBox FBox
---@field TransformSelection FDataflowTransformSelection
---@field Transform FTransform
---@field CuttingDynamicMeshes TArray<UDynamicMesh>
---@field CuttingStaticMesh UStaticMesh
---@field bUseHiRes boolean
---@field LODLevel int32
---@field CutDistribution EMeshCutterCutDistribution
---@field PerCutMeshSelection EMeshCutterPerCutMeshSelection
---@field NumberToScatter int32
---@field GridX int32
---@field GridY int32
---@field GridZ int32
---@field Variability float
---@field MinScaleFactor float
---@field MaxScaleFactor float
---@field bRandomOrientation boolean
---@field RollRange float
---@field PitchRange float
---@field YawRange float
---@field RandomSeed int32
---@field ChanceToFracture float
---@field SplitIslands boolean
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
---@field NewGeometryTransformSelection FDataflowTransformSelection
local FMeshCutterDataflowNode = {}



---@class FMeshInfoDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field InfoString FString
local FMeshInfoDataflowNode = {}



---@class FMeshMedialSkeletonSamplingDataflowNode : FDataflowNode
---@field TargetMesh UDynamicMesh
---@field MedialSkeleton FDataflowMedialSkeleton
---@field MedialSpheres TArray<FSphere>
---@field MaxSpheres int32
---@field MinClusterErrorToSplit float
---@field MinClusterSizeToKeep int32
---@field bSplitClustersIfEdgesIntersectSurface boolean
---@field ErrorScaleNearEdgeSurfaceIntersection float
---@field PosErrorWt float
local FMeshMedialSkeletonSamplingDataflowNode = {}



---@class FMeshMedialSkeletonSamplingDataflowNode_v2 : FDataflowNode
---@field TargetMesh UDataflowMesh
---@field MedialSkeleton FDataflowMedialSkeleton
---@field MedialSpheres TArray<FSphere>
---@field MaxSpheres int32
---@field MinClusterErrorToSplit float
---@field MinClusterSizeToKeep int32
---@field bSplitClustersIfEdgesIntersectSurface boolean
---@field ErrorScaleNearEdgeSurfaceIntersection float
---@field PosErrorWt float
local FMeshMedialSkeletonSamplingDataflowNode_v2 = {}



---@class FMeshProcessorDataflowNodeBase : FDataflowNode
---@field MeshProcessor TSubclassOf<UDynamicMeshProcessorBlueprint>
---@field MeshProcessorInstance UDynamicMeshProcessorBlueprint
---@field OwningObject UObject
---@field DynamicConnections FDataflowDynamicConnections
---@field PropertyBag FInstancedPropertyBag
local FMeshProcessorDataflowNodeBase = {}



---@class FMeshToCollectionDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field Collection FManagedArrayCollection
---@field bSplitIslands boolean
---@field bConnectIslandsByVertexOverlap boolean
---@field ConnectVerticesThreshold float
---@field VertexToSurfaceBridgeDistance float
---@field bAddClusterRootForSingleMesh boolean
local FMeshToCollectionDataflowNode = {}



---@class FMeshToCollectionDataflowNode_v2 : FDataflowNode
---@field Mesh UDataflowMesh
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field bSplitIslands boolean
---@field bConnectIslandsByVertexOverlap boolean
---@field ConnectVerticesThreshold float
---@field VertexToSurfaceBridgeDistance float
---@field bAddClusterRootForSingleMesh boolean
local FMeshToCollectionDataflowNode_v2 = {}



---@class FMeshToOBJStringDebugDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field bInvertFaces boolean
---@field StringOBJ FString
local FMeshToOBJStringDebugDataflowNode = {}



---@class FMeshToSkeletalMeshTerminalNode : FDataflowTerminalNode
---@field Mesh UDynamicMesh
---@field Materials TArray<UMaterialInterface>
---@field SkeletalMeshAssetPath FString
---@field SkeletonAssetPath FString
---@field SkeletalMeshAsset USkeletalMesh
---@field SkeletonAsset USkeleton
local FMeshToSkeletalMeshTerminalNode = {}



---@class FMeshToSkeletalMeshTerminalNode_v2 : FDataflowTerminalNode
---@field Mesh UDataflowMesh
---@field SkeletalMeshAssetPath FString
---@field SkeletonAssetPath FString
---@field SkeletalMeshAsset USkeletalMesh
---@field SkeletonAsset USkeleton
local FMeshToSkeletalMeshTerminalNode_v2 = {}



---@class FMin3DataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field FloatC float
---@field ReturnValue float
local FMin3DataflowNode = {}



---@class FMinDataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field ReturnValue float
local FMinDataflowNode = {}



---@class FMinSettings
---@field MinAttrValue float
---@field MinColor FLinearColor
local FMinSettings = {}



---@class FMultiplyDataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field ReturnValue float
local FMultiplyDataflowNode = {}



---@class FMultiplyTransformDataflowNode : FDataflowNode
---@field InLeftTransform FTransform
---@field InRightTransform FTransform
---@field OutTransform FTransform
local FMultiplyTransformDataflowNode = {}



---@class FNegateDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FNegateDataflowNode = {}



---@class FNoiseFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field MinRange float
---@field MaxRange float
---@field Transform FTransform
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FNoiseFieldDataflowNode = {}



---@class FNonUniformPointSamplingDataflowNode : FDataflowNode
---@field TargetMesh UDynamicMesh
---@field SamplingRadius float
---@field MaxNumSamples int32
---@field SubSampleDensity float
---@field RandomSeed int32
---@field MaxSamplingRadius float
---@field SizeDistribution ENonUniformSamplingDistributionMode
---@field SizeDistributionPower float
---@field SamplePoints TArray<FVector>
---@field SampleRadii TArray<float>
---@field SampleTriangleIDs TArray<int32>
---@field SampleBarycentricCoords TArray<FVector>
---@field NumSamplePoints int32
local FNonUniformPointSamplingDataflowNode = {}



---@class FNonUniformPointSamplingDataflowNode_v2 : FDataflowNode
---@field TargetMesh UDataflowMesh
---@field SamplingRadius float
---@field MaxNumSamples int32
---@field SubSampleDensity float
---@field RandomSeed int32
---@field MaxSamplingRadius float
---@field SizeDistribution ENonUniformSamplingDistributionMode
---@field SizeDistributionPower float
---@field SamplePoints FDataflowPoints
---@field SampleRadii TArray<float>
---@field SampleTriangleIDs TArray<int32>
---@field SampleBarycentricCoords TArray<FVector>
---@field NumSamplePoints int32
local FNonUniformPointSamplingDataflowNode_v2 = {}



---@class FNormalizeDataflowNode : FDataflowNode
---@field VectorA FVector
---@field Tolerance float
---@field ReturnValue FVector
local FNormalizeDataflowNode = {}



---@class FNormalizeToRangeDataflowNode : FDataflowNode
---@field float float
---@field RangeMin float
---@field RangeMax float
---@field ReturnValue float
local FNormalizeToRangeDataflowNode = {}



---@class FOneMinusDataflowNode : FDataflowNode
---@field A float
---@field ReturnValue float
local FOneMinusDataflowNode = {}



---@class FPlaneCutterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingBox FBox
---@field TransformSelection FDataflowTransformSelection
---@field NumPlanes int32
---@field RandomSeed float
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
local FPlaneCutterDataflowNode = {}



---@class FPlaneCutterDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingBox FBox
---@field TransformSelection FDataflowTransformSelection
---@field Transform FTransform
---@field CutPlanes TArray<FTransform>
---@field NumPlanes int32
---@field RandomSeed int32
---@field ChanceToFracture float
---@field SplitIslands boolean
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
---@field RenderType EDataflowDebugDrawRenderType
---@field PlaneSizeMultiplier float
---@field bTranslucent boolean
---@field bRandomizeColors boolean
---@field ColorRandomSeed int32
---@field LineWidthMultiplier float
---@field NewGeometryTransformSelection FDataflowTransformSelection
local FPlaneCutterDataflowNode_v2 = {}



---@class FPlaneFalloffFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field position FVector
---@field Normal FVector
---@field Distance float
---@field Translation FVector
---@field Magnitude float
---@field MinRange float
---@field MaxRange float
---@field Default float
---@field FalloffType EDataflowFieldFalloffType
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
---@field FieldSelectionMask FDataflowVertexSelection
---@field NumSamplePositions int32
local FPlaneFalloffFieldDataflowNode = {}



---@class FPointsToCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Points TArray<FVector>
local FPointsToCollectionDataflowNode = {}



---@class FPointsToMeshDataflowNode : FDataflowNode
---@field Points TArray<FVector>
---@field Mesh UDynamicMesh
---@field TriangleCount int32
local FPointsToMeshDataflowNode = {}



---@class FPowDataflowNode : FDataflowNode
---@field base float
---@field exp float
---@field ReturnValue float
local FPowDataflowNode = {}



---@class FPrintStringDataflowNode : FDataflowNode
---@field bPrintToScreen boolean
---@field bPrintToLog boolean
---@field Color FColor
---@field Duration float
---@field String FString
local FPrintStringDataflowNode = {}



---@class FProximityDataflowNode : FDataflowNode
---@field ProximityMethod EProximityMethodEnum
---@field DistanceThreshold float
---@field ContactThreshold float
---@field FilterContactMethod EProximityContactFilteringMethodEnum
---@field bUseAsConnectionGraph boolean
---@field ContactAreaMethod EConnectionContactAreaMethodEnum
---@field bRecomputeConvexHulls boolean
---@field Collection FManagedArrayCollection
local FProximityDataflowNode = {}



---@class FPruneInCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FPruneInCollectionDataflowNode = {}



---@class FRadialFalloffFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Sphere FSphere
---@field Translation FVector
---@field Magnitude float
---@field MinRange float
---@field MaxRange float
---@field Default float
---@field FalloffType EDataflowFieldFalloffType
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
---@field FieldSelectionMask FDataflowVertexSelection
---@field NumSamplePositions int32
local FRadialFalloffFieldDataflowNode = {}



---@class FRadialIntMaskFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Sphere FSphere
---@field Translation FVector
---@field InteriorValue int32
---@field ExteriorValue int32
---@field SetMaskConditionType EDataflowSetMaskConditionType
---@field FieldIntResult TArray<int32>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FRadialIntMaskFieldDataflowNode = {}



---@class FRadialScatterPointsDataflowNode : FDataflowNode
---@field Center FVector
---@field Normal FVector
---@field Radius float
---@field AngularSteps int32
---@field RadialSteps int32
---@field AngleOffset float
---@field Variability float
---@field RandomSeed float
---@field Points TArray<FVector>
local FRadialScatterPointsDataflowNode = {}



---@class FRadialScatterPointsDataflowNode_v2 : FDataflowNode
---@field BoundingBox FBox
---@field Center FVector
---@field Normal FVector
---@field RandomSeed int32
---@field AngularSteps int32
---@field AngleOffset float
---@field AngularNoise float
---@field Radius float
---@field RadialSteps int32
---@field RadialStepExponent float
---@field RadialMinStep float
---@field RadialNoise float
---@field RadialVariability float
---@field AngularVariability float
---@field AxialVariability float
---@field Points TArray<FVector>
local FRadialScatterPointsDataflowNode_v2 = {}



---@class FRadialVectorFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Magnitude float
---@field position FVector
---@field FieldVectorResult TArray<FVector>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FRadialVectorFieldDataflowNode = {}



---@class FRadiansToDegreesDataflowNode : FDataflowNode
---@field Radians float
---@field Degrees float
local FRadiansToDegreesDataflowNode = {}



---@class FRandomFloatDataflowNode : FDataflowNode
---@field bDeterministic boolean
---@field RandomSeed float
---@field ReturnValue float
local FRandomFloatDataflowNode = {}



---@class FRandomFloatInRangeDataflowNode : FDataflowNode
---@field bDeterministic boolean
---@field RandomSeed float
---@field min float
---@field max float
---@field ReturnValue float
local FRandomFloatInRangeDataflowNode = {}



---@class FRandomUnitVectorDataflowNode : FDataflowNode
---@field bDeterministic boolean
---@field RandomSeed float
---@field ReturnValue FVector
local FRandomUnitVectorDataflowNode = {}



---@class FRandomUnitVectorInConeDataflowNode : FDataflowNode
---@field bDeterministic boolean
---@field RandomSeed float
---@field ConeDirection FVector
---@field ConeHalfAngle float
---@field ReturnValue FVector
local FRandomUnitVectorInConeDataflowNode = {}



---@class FRandomVectorFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Magnitude float
---@field FieldVectorResult TArray<FVector>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FRandomVectorFieldDataflowNode = {}



---@class FRandomizeFloatArrayDataflowNode : FDataflowNode
---@field FloatArray TArray<float>
---@field RandomRangeMin float
---@field RandomRangeMax float
---@field RandomSeed int32
local FRandomizeFloatArrayDataflowNode = {}



---@class FReAssignMaterialInCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FaceSelection FDataflowFaceSelection
---@field Materials TArray<UMaterial>
---@field OutsideMaterialIdx int32
---@field InsideMaterialIdx int32
---@field bAssignOutsideMaterial boolean
---@field bAssignInsideMaterial boolean
local FReAssignMaterialInCollectionDataflowNode = {}



---@class FRecomputeNormalsInGeometryCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field bOnlyTangents boolean
---@field bRecomputeSharpEdges boolean
---@field SharpEdgeAngleThreshold float
---@field bOnlyInternalSurfaces boolean
local FRecomputeNormalsInGeometryCollectionDataflowNode = {}



---@class FRemoveFloatArrayElementDataflowNode : FDataflowNode
---@field Index int32
---@field bPreserveOrder boolean
---@field FloatArray TArray<float>
local FRemoveFloatArrayElementDataflowNode = {}



---@class FRemoveMeshOverlapsDataflowNode : FDataflowNode
---@field DynamicMeshes TArray<UDynamicMesh>
---@field PerMeshTransforms TArray<FTransform>
---@field SubtractOrder EDataflowRemoveOverlapsMeshSortOrder
---@field bSimplifyNewMeshEdges boolean
local FRemoveMeshOverlapsDataflowNode = {}



---@class FRemoveOnBreakDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field bEnabledRemoval boolean
---@field PostBreakTimer FVector2f
---@field RemovalTimer FVector2f
---@field bClusterCrumbling boolean
local FRemoveOnBreakDataflowNode = {}



---@class FResampleGeometryCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
local FResampleGeometryCollectionDataflowNode = {}



---@class FRoundDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FRoundDataflowNode = {}



---@class FSafeDivideDataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field ReturnValue float
local FSafeDivideDataflowNode = {}



---@class FSafeReciprocalDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FSafeReciprocalDataflowNode = {}



---@class FScaleVectorDataflowNode : FDataflowNode
---@field Vector FVector
---@field Scale float
---@field ScaledVector FVector
local FScaleVectorDataflowNode = {}



---@class FSelectFloatArrayIndicesInRangeDataflowNode : FDataflowNode
---@field Values TArray<float>
---@field min float
---@field max float
---@field RangeSetting ERangeSettingEnum
---@field bInclusive boolean
---@field Indices TArray<int32>
local FSelectFloatArrayIndicesInRangeDataflowNode = {}



---@class FSelectionToVertexListDataflowNode : FDataflowNode
---@field VertexSelection FDataflowVertexSelection
---@field VertexList TArray<int32>
local FSelectionToVertexListDataflowNode = {}



---@class FSetAnchorStateDataflowNode : FDataflowNode
---@field AnchorState EAnchorStateEnum
---@field bSetNotSelectedBonesToOppositeState boolean
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FSetAnchorStateDataflowNode = {}



---@class FSetCollectionAttributeDataTypedDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AttributeKey FCollectionAttributeKey
---@field GroupName EStandardGroupNameEnum
---@field CustomGroupName FString
---@field AttrName FString
---@field BoolAttributeData TArray<boolean>
---@field FloatAttributeData TArray<float>
---@field DoubleAttributeData TArray<double>
---@field Int32AttributeData TArray<int32>
---@field StringAttributeData TArray<FString>
---@field Vector3fAttributeData TArray<FVector3f>
---@field Vector3dAttributeData TArray<FVector3d>
---@field LinearColorAttributeData TArray<FLinearColor>
local FSetCollectionAttributeDataTypedDataflowNode = {}



---@class FSetDynamicStateDataflowNode : FDataflowNode
---@field DynamicState EDataflowGeometryCollectionDynamicState
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
local FSetDynamicStateDataflowNode = {}



---@class FSetExternalCollisionsFromPrimitiveDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field Shape EPrimitiveCollisionShapeDataflowEnum
---@field Scale float
---@field bAlignToPrincipalAxis boolean
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
local FSetExternalCollisionsFromPrimitiveDataflowNode = {}



---@class FSetFloatAttributeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Attribute FString
---@field Method EDataflowSetFloatArrayMethod
---@field RandomSeed int32
---@field NoiseScale float
---@field FloatArray TArray<float>
local FSetFloatAttributeDataflowNode = {}



---@class FSetIntoMaterialInterfaceArrayDataflowNode : FDataflowNode
---@field MaterialArray TArray<UMaterialInterface>
---@field Material UMaterialInterface
---@field Index int32
local FSetIntoMaterialInterfaceArrayDataflowNode = {}



---@class FSetMaterialInMaterialsArrayDataflowNode : FDataflowNode
---@field Materials TArray<UMaterial>
---@field Material UMaterial
---@field Operation ESetMaterialOperationTypeEnum
---@field MaterialIdx int32
local FSetMaterialInMaterialsArrayDataflowNode = {}



---@class FSetVertexColorFromFloatArrayDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field FloatArray TArray<float>
---@field bNormalizeInput boolean
---@field Color FLinearColor
local FSetVertexColorFromFloatArrayDataflowNode = {}



---@class FSetVertexColorFromVertexIndicesDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field VertexIndicesIn TArray<int32>
---@field SelectedColor FLinearColor
local FSetVertexColorFromVertexIndicesDataflowNode = {}



---@class FSetVertexColorFromVertexSelectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field VertexSelection FDataflowVertexSelection
---@field SelectedColor FLinearColor
local FSetVertexColorFromVertexSelectionDataflowNode = {}



---@class FSetVisibilityInCollectionDataflowNode : FDataflowNode
---@field Visibility EVisibiltyOptionsEnum
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field FaceSelection FDataflowFaceSelection
local FSetVisibilityInCollectionDataflowNode = {}



---@class FSignDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FSignDataflowNode = {}



---@class FSimplifyConvexHullsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field OptionalSelectionFilter FDataflowTransformSelection
---@field SimplifyMethod EConvexHullSimplifyMethod
---@field SimplificationAngleThreshold float
---@field SimplificationDistanceThreshold float
---@field MinTargetTriangleCount int32
---@field bUseExistingVertices boolean
---@field DebugDrawRenderSettings FDataflowNodeDebugDrawSettings
---@field bRandomizeColor boolean
---@field ColorRandomSeed int32
local FSimplifyConvexHullsDataflowNode = {}



---@class FSimplifyMedialSkeletonDataflowNode : FDataflowNode
---@field MedialSkeleton FDataflowMedialSkeleton
---@field TargetMesh UDynamicMesh
---@field MedialSpheres TArray<FSphere>
---@field MinSpheres int32
---@field QEMErrorThresholdSqrt float
---@field EdgeLengthThreshold float
---@field SphereRadiusThreshold float
---@field SphereOverlapThreshold float
---@field bOnlySimplifySurfaces boolean
---@field ClusterSkeletonDistanceWt float
---@field bPreventEdgeSurfaceIntersections boolean
---@field bSplitThinTriEdges boolean
---@field SplitThinTriEdgeAngleThresholdDeg float
---@field SplitThinTriEdgePosErrorWt float
local FSimplifyMedialSkeletonDataflowNode = {}



---@class FSimplifyMedialSkeletonDataflowNode_v2 : FDataflowNode
---@field MedialSkeleton FDataflowMedialSkeleton
---@field TargetMesh UDataflowMesh
---@field MedialSpheres TArray<FSphere>
---@field MinSpheres int32
---@field QEMErrorThresholdSqrt float
---@field EdgeLengthThreshold float
---@field SphereRadiusThreshold float
---@field SphereOverlapThreshold float
---@field bOnlySimplifySurfaces boolean
---@field ClusterSkeletonDistanceWt float
---@field bPreventEdgeSurfaceIntersections boolean
---@field bSplitThinTriEdges boolean
---@field SplitThinTriEdgeAngleThresholdDeg float
---@field SplitThinTriEdgePosErrorWt float
local FSimplifyMedialSkeletonDataflowNode_v2 = {}



---@class FSinDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FSinDataflowNode = {}



---@class FSkeletalMeshTerminalNode : FDataflowTerminalNode
---@field Mesh UDataflowMesh
---@field AssetPath FString
---@field SkeletalMeshAsset USkeletalMesh
local FSkeletalMeshTerminalNode = {}



---@class FSkeletalMeshToCollectionDataflowNode : FDataflowNode
---@field SkeletalMesh USkeletalMesh
---@field Collection FManagedArrayCollection
---@field bImportTransformOnly boolean
local FSkeletalMeshToCollectionDataflowNode = {}



---@class FSkeletonToCollectionDataflowNode : FDataflowNode
---@field Skeleton USkeleton
---@field Collection FManagedArrayCollection
local FSkeletonToCollectionDataflowNode = {}



---@class FSkinMeshViaMedialSkeleton : FDataflowNode
---@field Mesh UDynamicMesh
---@field MedialSkeleton FDataflowMedialSkeleton
---@field EdgeWeightMethod EDataflowMedialSkeletonConversionEdgeWeightMethod
---@field MergeDisconnectedMethod EDataflowMedialSkeletonConversionMergeDisconnectedMethod
---@field SelectRootMethod EDataflowMedialSkeletonConversionSelectRootMethod
---@field RootSelectionPoint FVector
---@field RootSelectionDirection FVector
---@field RootClusterIndex int32
---@field bAddCustomAnimationRoot boolean
---@field CustomAnimationRootPosition FVector
---@field BindMethod EDataflowBindSkeletonMethod
---@field Stiffness float
---@field MaxInfluences int32
---@field VoxelResolution int32
---@field ClusterNeighborSearchRange int32
local FSkinMeshViaMedialSkeleton = {}



---@class FSkinMeshViaMedialSkeleton_v2 : FDataflowNode
---@field Mesh UDataflowMesh
---@field MedialSkeleton FDataflowMedialSkeleton
---@field EdgeWeightMethod EDataflowMedialSkeletonConversionEdgeWeightMethod
---@field MergeDisconnectedMethod EDataflowMedialSkeletonConversionMergeDisconnectedMethod
---@field SelectRootMethod EDataflowMedialSkeletonConversionSelectRootMethod
---@field RootSelectionPoint FVector
---@field RootSelectionDirection FVector
---@field RootClusterIndex int32
---@field bAddCustomAnimationRoot boolean
---@field CustomAnimationRootPosition FVector
---@field BindMethod EDataflowBindSkeletonMethod
---@field Stiffness float
---@field MaxInfluences int32
---@field VoxelResolution int32
---@field ClusterNeighborSearchRange int32
local FSkinMeshViaMedialSkeleton_v2 = {}



---@class FSliceCutterDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundingBox FBox
---@field TransformSelection FDataflowTransformSelection
---@field SlicesX int32
---@field SlicesY int32
---@field SlicesZ int32
---@field SliceAngleVariation float
---@field SliceOffsetVariation float
---@field RandomSeed int32
---@field ChanceToFracture float
---@field SplitIslands boolean
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
---@field NewGeometryTransformSelection FDataflowTransformSelection
local FSliceCutterDataflowNode = {}



---@class FSmoothMeshBoneWeightsDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field Strength float
---@field NumIterations int32
---@field WeightProfile FName
local FSmoothMeshBoneWeightsDataflowNode = {}



---@class FSphereCoveringCountSpheresNode : FDataflowNode
---@field SphereCovering FDataflowSphereCovering
---@field NumSpheres int32
local FSphereCoveringCountSpheresNode = {}



---@class FSphereCoveringToMeshDataflowNode : FDataflowNode
---@field SphereCovering FDataflowSphereCovering
---@field VerticesAlongEachSide int32
---@field Mesh UDynamicMesh
local FSphereCoveringToMeshDataflowNode = {}



---@class FSpheresToMeshDataflowNode : FDataflowNode
---@field Spheres TArray<FSphere>
---@field VerticesAlongEachSide int32
---@field Mesh UDynamicMesh
---@field Meshes TArray<UDynamicMesh>
local FSpheresToMeshDataflowNode = {}



---@class FSpheresToPointsDataflowNode : FDataflowNode
---@field Spheres TArray<FSphere>
---@field Points TArray<FVector>
---@field Radii TArray<float>
local FSpheresToPointsDataflowNode = {}



---@class FSplitDataflowMeshDataflowNode : FDataflowNode
---@field InMesh UDataflowMesh
---@field Mesh UDynamicMesh
---@field MaterialArray TArray<UMaterialInterface>
local FSplitDataflowMeshDataflowNode = {}



---@class FSplitIslandsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
local FSplitIslandsDataflowNode = {}



---@class FSplitMeshIslandsDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field Meshes TArray<UDynamicMesh>
---@field SplitMethod EDataflowMeshSplitIslandsMethod
---@field ConnectVerticesThreshold float
local FSplitMeshIslandsDataflowNode = {}



---@class FSquareDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FSquareDataflowNode = {}



---@class FSquareRootDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FSquareRootDataflowNode = {}



---@class FStaticMeshToCollectionDataflowNode : FDataflowNode
---@field StaticMesh UStaticMesh
---@field MeshTransform FTransform
---@field bSetInternalFromMaterialIndex boolean
---@field bSplitComponents boolean
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterial>
---@field MaterialInstances TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
local FStaticMeshToCollectionDataflowNode = {}



---@class FStaticMeshToCollectionDataflowNode_v2 : FDataflowNode
---@field StaticMesh UStaticMesh
---@field MeshTransform FTransform
---@field Collection FManagedArrayCollection
---@field Materials TArray<UMaterialInterface>
---@field InstancedMeshes TArray<FGeometryCollectionAutoInstanceMesh>
---@field RootProxyMeshes TArray<FDataflowRootProxyMesh>
---@field bSetInternalFromMaterialIndex boolean
---@field bSplitComponents boolean
local FStaticMeshToCollectionDataflowNode_v2 = {}



---@class FStaticMeshToMeshDataflowNode : FDataflowNode
---@field StaticMesh UStaticMesh
---@field bUseHiRes boolean
---@field LODLevel int32
---@field Mesh UDynamicMesh
---@field MaterialArray TArray<UMaterialInterface>
local FStaticMeshToMeshDataflowNode = {}



---@class FStaticMeshToMeshDataflowNode_v2 : FDataflowNode
---@field StaticMesh UStaticMesh
---@field bUseHiRes boolean
---@field LODLevel int32
---@field Mesh UDataflowMesh
local FStaticMeshToMeshDataflowNode_v2 = {}



---@class FStringAppendDataflowNode : FDataflowNode
---@field String1 FString
---@field String2 FString
---@field String FString
local FStringAppendDataflowNode = {}



---@class FStringAppendDataflowNode_v2 : FDataflowNode
---@field Inputs TArray<FDataflowStringConvertibleTypes>
---@field String FString
local FStringAppendDataflowNode_v2 = {}



---@class FSubdivideMedialSkeletonDataflowNode : FDataflowNode
---@field MedialSkeleton FDataflowMedialSkeleton
---@field TargetMesh UDynamicMesh
---@field MedialSpheres TArray<FSphere>
---@field TargetEdgeLengthRadiusFraction float
---@field RadiusReference ESubdivideEdgeRadiusReference
---@field MinTargetEdgeLength float
---@field MaxTargetEdgeLength float
---@field bSubdivideOnSurfaces boolean
---@field ReassignClusterPosErrorWt float
---@field bProjectNewMedialSpheres boolean
local FSubdivideMedialSkeletonDataflowNode = {}



---@class FSubdivideMedialSkeletonDataflowNode_v2 : FDataflowNode
---@field MedialSkeleton FDataflowMedialSkeleton
---@field TargetMesh UDataflowMesh
---@field MedialSpheres TArray<FSphere>
---@field TargetEdgeLengthRadiusFraction float
---@field RadiusReference ESubdivideEdgeRadiusReference
---@field MinTargetEdgeLength float
---@field MaxTargetEdgeLength float
---@field bSubdivideOnSurfaces boolean
---@field ReassignClusterPosErrorWt float
---@field bProjectNewMedialSpheres boolean
local FSubdivideMedialSkeletonDataflowNode_v2 = {}



---@class FSubdivideMeshCatmullClarkDataflowNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field Subdivisions int32
---@field bDefaultLayer boolean
---@field ExtendedLayerIndex int32
---@field AutogenPolygroups EDataflowSubdivideAutogenPolygroupsMode
local FSubdivideMeshCatmullClarkDataflowNode = {}



---@class FSubtractDataflowNode : FDataflowNode
---@field FloatA float
---@field FloatB float
---@field ReturnValue float
local FSubtractDataflowNode = {}



---@class FSumScalarFieldDataflowNode : FDataflowNode
---@field FieldFloatLeft TArray<float>
---@field FieldRemapLeft TArray<int32>
---@field FieldFloatRight TArray<float>
---@field FieldRemapRight TArray<int32>
---@field Magnitude float
---@field Operation EDataflowFloatFieldOperationType
---@field bSwapInputs boolean
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
local FSumScalarFieldDataflowNode = {}



---@class FSumVectorFieldDataflowNode : FDataflowNode
---@field FieldFloat TArray<float>
---@field FieldFloatRemap TArray<int32>
---@field FieldVectorLeft TArray<FVector>
---@field FieldRemapLeft TArray<int32>
---@field FieldVectorRight TArray<FVector>
---@field FieldRemapRight TArray<int32>
---@field Magnitude float
---@field Operation EDataflowVectorFieldOperationType
---@field bSwapVectorInputs boolean
---@field FieldVectorResult TArray<FVector>
---@field FieldRemap TArray<int32>
local FSumVectorFieldDataflowNode = {}



---@class FTanDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FTanDataflowNode = {}



---@class FTransformCollectionAttributeDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformIn FTransform
---@field LocalTransform FTransform
---@field GroupName FString
---@field AttributeName FString
local FTransformCollectionAttributeDataflowNode = {}



---@class FTransformCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field Translate FVector
---@field RotationOrder ERotationOrderEnum
---@field Rotate FVector
---@field Scale FVector
---@field UniformScale float
---@field RotatePivot FVector
---@field ScalePivot FVector
---@field bInvertTransformation boolean
local FTransformCollectionDataflowNode = {}



---@class FTransformMeshDataflowNode : FDataflowNode
---@field Mesh UDynamicMesh
---@field Translate FVector
---@field RotationOrder ERotationOrderEnum
---@field Rotate FVector
---@field Scale FVector
---@field UniformScale float
---@field RotatePivot FVector
---@field ScalePivot FVector
---@field bInvertTransformation boolean
local FTransformMeshDataflowNode = {}



---@class FTransformMeshDataflowNode_v2 : FDataflowNode
---@field Mesh UDataflowMesh
---@field Translate FVector
---@field RotationOrder ERotationOrderEnum
---@field Rotate FVector
---@field Scale FVector
---@field UniformScale float
---@field RotatePivot FVector
---@field ScalePivot FVector
---@field bInvertTransformation boolean
local FTransformMeshDataflowNode_v2 = {}



---@class FTransformPointsDataflowNode : FDataflowNode
---@field Points TArray<FVector>
---@field Transform FTransform
local FTransformPointsDataflowNode = {}



---@class FTriangleBoundaryIndicesNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field BoundaryIndicesOut TArray<int32>
local FTriangleBoundaryIndicesNode = {}



---@class FTruncDataflowNode : FDataflowNode
---@field float float
---@field ReturnValue float
local FTruncDataflowNode = {}



---@class FUniformFractureDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field TransformSelection FDataflowTransformSelection
---@field Transform FTransform
---@field MinVoronoiSites int32
---@field MaxVoronoiSites int32
---@field InternalMaterialID int32
---@field RandomSeed int32
---@field ChanceToFracture float
---@field GroupFracture boolean
---@field SplitIslands boolean
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
---@field NewGeometryTransformSelection FDataflowTransformSelection
local FUniformFractureDataflowNode = {}



---@class FUniformIntegerFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Magnitude int32
---@field FieldIntResult TArray<int32>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FUniformIntegerFieldDataflowNode = {}



---@class FUniformPointSamplingDataflowNode : FDataflowNode
---@field TargetMesh UDynamicMesh
---@field SamplingRadius float
---@field MaxNumSamples int32
---@field SubSampleDensity float
---@field RandomSeed int32
---@field SamplePoints TArray<FVector>
---@field SampleTriangleIDs TArray<int32>
---@field SampleBarycentricCoords TArray<FVector>
---@field NumSamplePoints int32
local FUniformPointSamplingDataflowNode = {}



---@class FUniformPointSamplingDataflowNode_v2 : FDataflowNode
---@field TargetMesh UDataflowMesh
---@field SamplingRadius float
---@field MaxNumSamples int32
---@field SubSampleDensity float
---@field RandomSeed int32
---@field SamplePoints FDataflowPoints
---@field SampleTriangleIDs TArray<int32>
---@field SampleBarycentricCoords TArray<FVector>
---@field NumSamplePoints int32
local FUniformPointSamplingDataflowNode_v2 = {}



---@class FUniformScalarFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Magnitude float
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FUniformScalarFieldDataflowNode = {}



---@class FUniformScatterPointsDataflowNode : FDataflowNode
---@field MinNumberOfPoints int32
---@field MaxNumberOfPoints int32
---@field RandomSeed float
---@field BoundingBox FBox
---@field Points TArray<FVector>
local FUniformScatterPointsDataflowNode = {}



---@class FUniformScatterPointsDataflowNode_v2 : FDataflowNode
---@field MinNumberOfPoints int32
---@field MaxNumberOfPoints int32
---@field RandomSeed int32
---@field BoundingBox FBox
---@field Points TArray<FVector>
local FUniformScatterPointsDataflowNode_v2 = {}



---@class FUniformVectorFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Magnitude float
---@field Direction FVector
---@field FieldVectorResult TArray<FVector>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FUniformVectorFieldDataflowNode = {}



---@class FUnionIntArraysDataflowNode : FDataflowNode
---@field InArray1 TArray<int32>
---@field InArray2 TArray<int32>
---@field OutArray TArray<int32>
local FUnionIntArraysDataflowNode = {}



---@class FUpdateVolumeAttributesDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
local FUpdateVolumeAttributesDataflowNode = {}



---@class FValidateGeometryCollectionDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field bRemoveUnreferencedGeometry boolean
---@field bRemoveClustersOfOne boolean
---@field bRemoveDanglingClusters boolean
local FValidateGeometryCollectionDataflowNode = {}



---@class FVectorArrayNormalizeDataflowNode : FDataflowNode
---@field InVectorArray TArray<FVector>
---@field Selection FDataflowVertexSelection
---@field Magnitude float
---@field OutVectorArray TArray<FVector>
local FVectorArrayNormalizeDataflowNode = {}



---@class FVectorToStringDataflowNode : FDataflowNode
---@field Vector FVector
---@field String FString
local FVectorToStringDataflowNode = {}



---@class FVertexWeightedPointSamplingDataflowNode : FDataflowNode
---@field TargetMesh UDynamicMesh
---@field VertexWeights TArray<float>
---@field SamplingRadius float
---@field MaxNumSamples int32
---@field SubSampleDensity float
---@field RandomSeed int32
---@field MaxSamplingRadius float
---@field SizeDistribution ENonUniformSamplingDistributionMode
---@field SizeDistributionPower float
---@field WeightMode ENonUniformSamplingWeightMode
---@field bInvertWeights boolean
---@field SamplePoints TArray<FVector>
---@field SampleRadii TArray<float>
---@field SampleTriangleIDs TArray<int32>
---@field SampleBarycentricCoords TArray<FVector>
---@field NumSamplePoints int32
local FVertexWeightedPointSamplingDataflowNode = {}



---@class FVertexWeightedPointSamplingDataflowNode_v2 : FDataflowNode
---@field TargetMesh UDataflowMesh
---@field VertexWeights TArray<float>
---@field SamplingRadius float
---@field MaxNumSamples int32
---@field SubSampleDensity float
---@field RandomSeed int32
---@field MaxSamplingRadius float
---@field SizeDistribution ENonUniformSamplingDistributionMode
---@field SizeDistributionPower float
---@field WeightMode ENonUniformSamplingWeightMode
---@field bInvertWeights boolean
---@field SamplePoints FDataflowPoints
---@field SampleRadii TArray<float>
---@field SampleTriangleIDs TArray<int32>
---@field SampleBarycentricCoords TArray<FVector>
---@field NumSamplePoints int32
local FVertexWeightedPointSamplingDataflowNode_v2 = {}



---@class FVisualizeFractureDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Level int32
---@field RandomSeed int32
---@field bApplyExplodedView boolean
---@field ExplodeAmount float
---@field Scale FVector
---@field bApplyColor boolean
---@field ColoringType EDataflowVisualizeFractureColoringType
---@field RandomColorRangeMin int32
---@field RandomColorRangeMax int32
---@field Attribute FString
---@field min FMinSettings
---@field max FMaxSettings
---@field Offset FVector
local FVisualizeFractureDataflowNode = {}



---@class FVisualizeTetrahedronsDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Vertices TArray<FVector>
local FVisualizeTetrahedronsDataflowNode = {}



---@class FVoronoiFractureDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Points TArray<FVector>
---@field TransformSelection FDataflowTransformSelection
---@field RandomSeed float
---@field ChanceToFracture float
---@field GroupFracture boolean
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
local FVoronoiFractureDataflowNode = {}



---@class FVoronoiFractureDataflowNode_v2 : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Points TArray<FVector>
---@field TransformSelection FDataflowTransformSelection
---@field Transform FTransform
---@field RandomSeed int32
---@field ChanceToFracture float
---@field SplitIslands boolean
---@field CloseVertexDistance float
---@field VertexToSurfaceBridgeDistance float
---@field Grout float
---@field Amplitude float
---@field Frequency float
---@field Persistence float
---@field Lacunarity float
---@field OctaveNumber int32
---@field PointSpacing float
---@field AddSamplesForCollision boolean
---@field CollisionSampleSpacing float
---@field NewGeometryTransformSelection FDataflowTransformSelection
local FVoronoiFractureDataflowNode_v2 = {}



---@class FWaveScalarFieldDataflowNode : FDataflowNode
---@field SamplePositions TArray<FVector3f>
---@field SampleIndices FDataflowVertexSelection
---@field Magnitude float
---@field position FVector
---@field Translation FVector
---@field WaveLength float
---@field Period float
---@field FunctionType EDataflowWaveFunctionType
---@field FalloffType EDataflowFieldFalloffType
---@field FieldFloatResult TArray<float>
---@field FieldRemap TArray<int32>
---@field NumSamplePositions int32
local FWaveScalarFieldDataflowNode = {}



---@class FWrapDataflowNode : FDataflowNode
---@field float float
---@field min float
---@field max float
---@field ReturnValue float
local FWrapDataflowNode = {}



---@class FWriteStringToFile : FDataflowNode
---@field FilePath FString
---@field FileContents FString
local FWriteStringToFile = {}



