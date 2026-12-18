---@meta

---@class FBreakAttributeKeyDataflowNode : FDataflowNode
---@field AttributeKeyIn FCollectionAttributeKey
---@field AttributeOut FString
---@field GroupOut FString
local FBreakAttributeKeyDataflowNode = {}



---@class FDataflowAbsFloatSampler : FDataflowFloatSamplerBase
local FDataflowAbsFloatSampler = {}


---@class FDataflowAbsSamplerNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
local FDataflowAbsSamplerNode = {}



---@class FDataflowAbsVectorSampler : FDataflowVectorSamplerBase
local FDataflowAbsVectorSampler = {}


---@class FDataflowAddFloatSampler : FDataflowFloatSamplerBase
local FDataflowAddFloatSampler = {}


---@class FDataflowAddSamplerNode : FDataflowMultiInputSamplerNodeBase
local FDataflowAddSamplerNode = {}


---@class FDataflowAddVectorSampler : FDataflowVectorSamplerBase
local FDataflowAddVectorSampler = {}


---@class FDataflowAttributeProxy
local FDataflowAttributeProxy = {}


---@class FDataflowCharge
---@field position FVector
---@field Charge double
local FDataflowCharge = {}



---@class FDataflowClampFloatSampler : FDataflowFloatSamplerBase
---@field min float
---@field max float
local FDataflowClampFloatSampler = {}



---@class FDataflowClampFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field ClampSampler FDataflowClampFloatSampler
local FDataflowClampFloatSamplerNode = {}



---@class FDataflowCollectionAddScalarVertexPropertyNode : FDataflowVertexAttributeEditableNode
---@field Collection FManagedArrayCollection
---@field Name FString
---@field AttributeKey FCollectionAttributeKey
---@field VertexWeights TArray<float>
---@field TargetGroup FScalarVertexPropertyGroup
---@field OverrideType EDataflowWeightMapOverrideType
local FDataflowCollectionAddScalarVertexPropertyNode = {}



---@class FDataflowCollectionEditSkeletonBonesNode : FDataflowPrimitiveNode
---@field Collection FManagedArrayCollection
---@field VertexGroup FScalarVertexPropertyGroup
---@field Skeleton USkeleton
---@field ToolSkeleton USkeleton
---@field SkeletalMeshes TArray<USkeletalMesh>
local FDataflowCollectionEditSkeletonBonesNode = {}



---@class FDataflowCollectionEditSkinWeightsNode : FDataflowPrimitiveNode
---@field Collection FManagedArrayCollection
---@field BoneIndicesName FString
---@field BoneWeightsName FString
---@field VertexGroup FScalarVertexPropertyGroup
---@field BoneIndicesKey FCollectionAttributeKey
---@field BoneWeightsKey FCollectionAttributeKey
---@field SkeletalMesh USkeletalMesh
---@field bCompressSkinWeights boolean
---@field SkinWeights TArray<FDataflowSkinWeightData>
---@field VertexSkinWeights FDataflowVertexSkinWeightData
---@field SkinWeightsRefSkeletonHash int32
---@field SkeletalMeshes TArray<USkeletalMesh>
---@field DynamicMeshes TArray<UDynamicMesh>
local FDataflowCollectionEditSkinWeightsNode = {}



---@class FDataflowCollectionSetSkinningSkeletalMesh : FDataflowNode
---@field Collection FManagedArrayCollection
---@field SkeletalMesh USkeletalMesh
---@field LODIndex int32
---@field GeometrySelection FDataflowGeometrySelection
local FDataflowCollectionSetSkinningSkeletalMesh = {}



---@class FDataflowCollectionVerticesToPointsNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field bCopyAttributes boolean
---@field Selection FDataflowVertexSelection
---@field bScatterExtraPoints boolean
---@field bDeterministic boolean
---@field RandomSeed int32
---@field PointDensity float
---@field Points FDataflowPoints
local FDataflowCollectionVerticesToPointsNode = {}



---@class FDataflowColorRampSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field ColorSampler FDataflowVectorSampler
---@field ColorRampSampler FDataflowColorRampVectorSampler
local FDataflowColorRampSamplerNode = {}



---@class FDataflowColorRampVectorSampler : FDataflowVectorSamplerBase
---@field min float
---@field max float
---@field ColorRamp FLinearColorRamp
local FDataflowColorRampVectorSampler = {}



---@class FDataflowCombineFloatSamplerNode : FDataflowNode
---@field FloatSamplerX FDataflowFloatSampler
---@field FloatSamplerY FDataflowFloatSampler
---@field FloatSamplerZ FDataflowFloatSampler
---@field VectorSampler FDataflowVectorSampler
local FDataflowCombineFloatSamplerNode = {}



---@class FDataflowCombineVectorSampler : FDataflowVectorSamplerBase
local FDataflowCombineVectorSampler = {}


---@class FDataflowDistanceFromBoxFloatSampler : FDataflowFloatSamplerBase
---@field Box FBox
local FDataflowDistanceFromBoxFloatSampler = {}



---@class FDataflowDistanceFromBoxFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field DistanceFromBoxSampler FDataflowDistanceFromBoxFloatSampler
local FDataflowDistanceFromBoxFloatSamplerNode = {}



---@class FDataflowDistanceFromPlaneFloatSampler : FDataflowFloatSamplerBase
---@field Plane FDataflowPlane
local FDataflowDistanceFromPlaneFloatSampler = {}



---@class FDataflowDistanceFromPlaneFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field DistanceFromPlaneSampler FDataflowDistanceFromPlaneFloatSampler
local FDataflowDistanceFromPlaneFloatSamplerNode = {}



---@class FDataflowDistanceFromSphereFloatSampler : FDataflowFloatSamplerBase
---@field Sphere FSphere
local FDataflowDistanceFromSphereFloatSampler = {}



---@class FDataflowDistanceFromSphereFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field DistanceFromSphereSampler FDataflowDistanceFromSphereFloatSampler
local FDataflowDistanceFromSphereFloatSamplerNode = {}



---@class FDataflowElectricFieldVectorSampler : FDataflowVectorSamplerBase
---@field Charges TArray<FDataflowCharge>
---@field Scalar double
---@field bClamp boolean
---@field MaxMagnitude double
---@field ChargesFromSampler FDataflowPoints
---@field RenderBounds FBox
local FDataflowElectricFieldVectorSampler = {}



---@class FDataflowElectricFieldVectorSamplerNode : FDataflowNode
---@field Charges FDataflowPoints
---@field Sampler FDataflowVectorSampler
---@field ElectricFieldSampler FDataflowElectricFieldVectorSampler
local FDataflowElectricFieldVectorSamplerNode = {}



---@class FDataflowFloatSampler : FDataflowFloatSamplerBase
local FDataflowFloatSampler = {}


---@class FDataflowFloatSamplerBase
local FDataflowFloatSamplerBase = {}


---@class FDataflowFloatSamplerToAttributeNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Sampler FDataflowFloatSampler
---@field AttributeName FString
---@field VertexGroup FScalarVertexPropertyGroup
local FDataflowFloatSamplerToAttributeNode = {}



---@class FDataflowGetCollectionBoundsNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
---@field Bounds FBox
---@field Sphere FSphere
---@field VertexGroup FScalarVertexPropertyGroup
local FDataflowGetCollectionBoundsNode = {}



---@class FDataflowGetPointsBoundsNode : FDataflowNode
---@field Points FDataflowPoints
---@field Selection FDataflowVertexSelection
---@field Bounds FBox
---@field Sphere FSphere
local FDataflowGetPointsBoundsNode = {}



---@class FDataflowLerpFloatSampler : FDataflowFloatSamplerBase
---@field Blend float
local FDataflowLerpFloatSampler = {}



---@class FDataflowLerpSamplerNode : FDataflowNode
---@field SamplerA FDataflowSamplerTypes
---@field SamplerB FDataflowSamplerTypes
---@field BlendSampler FDataflowFloatSampler
---@field Blend float
local FDataflowLerpSamplerNode = {}



---@class FDataflowLerpVectorSampler : FDataflowVectorSamplerBase
---@field Blend float
local FDataflowLerpVectorSampler = {}



---@class FDataflowLinearGradientFloatSampler : FDataflowFloatSamplerBase
---@field StartPoint FVector3f
---@field StartValue float
---@field Endpoint FVector3f
---@field EndValue float
---@field bClamp boolean
local FDataflowLinearGradientFloatSampler = {}



---@class FDataflowLinearGradientFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field Gradient FDataflowLinearGradientFloatSampler
local FDataflowLinearGradientFloatSamplerNode = {}



---@class FDataflowLinearGradientFromBoxFloatSampler : FDataflowFloatSamplerBase
---@field Box FBox
---@field Transform FTransform
---@field Axis EAxis::Type
---@field bClamp boolean
---@field ColorRamp FLinearColorRamp
local FDataflowLinearGradientFromBoxFloatSampler = {}



---@class FDataflowLinearGradientFromBoxFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field Gradient FDataflowLinearGradientFromBoxFloatSampler
local FDataflowLinearGradientFromBoxFloatSamplerNode = {}



---@class FDataflowMaxFloatSampler : FDataflowFloatSamplerBase
local FDataflowMaxFloatSampler = {}


---@class FDataflowMaxSamplerNode : FDataflowMultiInputSamplerNodeBase
local FDataflowMaxSamplerNode = {}


---@class FDataflowMaxVectorSampler : FDataflowVectorSamplerBase
local FDataflowMaxVectorSampler = {}


---@class FDataflowMeshFloatSampler : FDataflowFloatSamplerBase
---@field Mesh UDataflowMesh
---@field OutputType EDataflowMeshFloatSamplerOutputType
local FDataflowMeshFloatSampler = {}



---@class FDataflowMeshFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field MeshSampler FDataflowMeshFloatSampler
local FDataflowMeshFloatSamplerNode = {}



---@class FDataflowMeshSelectionCustomDataflowNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field Indices FString
---@field Selection FDataflowMeshSelectionTypes
local FDataflowMeshSelectionCustomDataflowNode = {}



---@class FDataflowMeshVectorSampler : FDataflowVectorSamplerBase
---@field Mesh UDataflowMesh
---@field OutputType EDataflowMeshVectorSamplerOutputType
---@field UVLayer int32
local FDataflowMeshVectorSampler = {}



---@class FDataflowMeshVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field MeshSampler FDataflowMeshVectorSampler
local FDataflowMeshVectorSamplerNode = {}



---@class FDataflowMinFloatSampler : FDataflowFloatSamplerBase
local FDataflowMinFloatSampler = {}


---@class FDataflowMinSamplerNode : FDataflowMultiInputSamplerNodeBase
local FDataflowMinSamplerNode = {}


---@class FDataflowMinVectorSampler : FDataflowVectorSamplerBase
local FDataflowMinVectorSampler = {}


---@class FDataflowModuloFloatSampler : FDataflowFloatSamplerBase
---@field base float
---@field Offset float
local FDataflowModuloFloatSampler = {}



---@class FDataflowModuloFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field ModuloSampler FDataflowModuloFloatSampler
local FDataflowModuloFloatSamplerNode = {}



---@class FDataflowModuloVectorSampler : FDataflowVectorSamplerBase
---@field base FVector
---@field Offset FVector
local FDataflowModuloVectorSampler = {}



---@class FDataflowModuloVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field ModuloSampler FDataflowModuloVectorSampler
local FDataflowModuloVectorSamplerNode = {}



---@class FDataflowMorphTargetProxy : FDataflowAttributeProxy
---@field SourceType EProxySourceType
---@field Source FName
---@field Destination FName
local FDataflowMorphTargetProxy = {}



---@class FDataflowMultiInputSamplerNodeBase : FDataflowNode
---@field InputSamplers TArray<FDataflowSamplerTypes>
---@field Sampler FDataflowSamplerTypes
local FDataflowMultiInputSamplerNodeBase = {}



---@class FDataflowMultiplyFloatSampler : FDataflowFloatSamplerBase
local FDataflowMultiplyFloatSampler = {}


---@class FDataflowMultiplySamplerNode : FDataflowMultiInputSamplerNodeBase
local FDataflowMultiplySamplerNode = {}


---@class FDataflowMultiplyVectorSampler : FDataflowVectorSamplerBase
local FDataflowMultiplyVectorSampler = {}


---@class FDataflowNegateFloatSampler : FDataflowFloatSamplerBase
local FDataflowNegateFloatSampler = {}


---@class FDataflowNegateSamplerNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
local FDataflowNegateSamplerNode = {}



---@class FDataflowNegateVectorSampler : FDataflowVectorSamplerBase
local FDataflowNegateVectorSampler = {}


---@class FDataflowNormalizeFloatSampler : FDataflowFloatSamplerBase
---@field min float
---@field max float
local FDataflowNormalizeFloatSampler = {}



---@class FDataflowNormalizeSamplerNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
local FDataflowNormalizeSamplerNode = {}



---@class FDataflowNormalizeVectorSampler : FDataflowVectorSamplerBase
local FDataflowNormalizeVectorSampler = {}


---@class FDataflowOneMinusFloatSampler : FDataflowFloatSamplerBase
local FDataflowOneMinusFloatSampler = {}


---@class FDataflowOneMinusFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field OneMinusSampler FDataflowOneMinusFloatSampler
local FDataflowOneMinusFloatSamplerNode = {}



---@class FDataflowPerlinNoiseFloatSampler : FDataflowFloatSamplerBase
---@field Amplitude float
---@field Frequency float
---@field Offset FVector
---@field RenderBounds FBox
local FDataflowPerlinNoiseFloatSampler = {}



---@class FDataflowPerlinNoiseFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field PerlinNoiseSampler FDataflowPerlinNoiseFloatSampler
local FDataflowPerlinNoiseFloatSamplerNode = {}



---@class FDataflowPerlinNoiseVectorSampler : FDataflowVectorSamplerBase
---@field Amplitude float
---@field Frequency float
---@field Offset FVector
---@field RenderBounds FBox
local FDataflowPerlinNoiseVectorSampler = {}



---@class FDataflowPerlinNoiseVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field PerlinNoiseSampler FDataflowPerlinNoiseVectorSampler
local FDataflowPerlinNoiseVectorSamplerNode = {}



---@class FDataflowPointsToPointsDataflowNode : FDataflowNode
---@field Points FDataflowPoints
---@field OutPoints TArray<FVector>
local FDataflowPointsToPointsDataflowNode = {}



---@class FDataflowPolygroupProxy : FDataflowAttributeProxy
---@field SourceType EProxySourceType
---@field Source FName
---@field Destination FName
local FDataflowPolygroupProxy = {}



---@class FDataflowPrimitiveNode : FDataflowNode
local FDataflowPrimitiveNode = {}


---@class FDataflowRadialGradientFloatSampler : FDataflowFloatSamplerBase
---@field Center FVector3f
---@field Radius float
---@field CenterValue float
---@field EdgeValue float
---@field bClamp boolean
local FDataflowRadialGradientFloatSampler = {}



---@class FDataflowRadialGradientFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field Gradient FDataflowRadialGradientFloatSampler
local FDataflowRadialGradientFloatSamplerNode = {}



---@class FDataflowRandomFloatSampler : FDataflowFloatSamplerBase
---@field Seed int32
---@field min float
---@field max float
---@field RenderBounds FBox
local FDataflowRandomFloatSampler = {}



---@class FDataflowRandomFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field RandomSampler FDataflowRandomFloatSampler
local FDataflowRandomFloatSamplerNode = {}



---@class FDataflowRandomVectorSampler : FDataflowVectorSamplerBase
---@field Seed int32
---@field min float
---@field max float
---@field RenderBounds FBox
local FDataflowRandomVectorSampler = {}



---@class FDataflowRandomVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field RandomSampler FDataflowRandomVectorSampler
local FDataflowRandomVectorSamplerNode = {}



---@class FDataflowRemapFloatSampler : FDataflowFloatSamplerBase
---@field OriginalMin float
---@field OriginalMax float
---@field NewMin float
---@field NewMax float
---@field Power float
---@field bClamp boolean
local FDataflowRemapFloatSampler = {}



---@class FDataflowRemapFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field RemapSampler FDataflowRemapFloatSampler
local FDataflowRemapFloatSamplerNode = {}



---@class FDataflowSLerpSamplerNode : FDataflowNode
---@field SamplerA FDataflowVectorSampler
---@field SamplerB FDataflowVectorSampler
---@field BlendSampler FDataflowFloatSampler
---@field Blend float
local FDataflowSLerpSamplerNode = {}



---@class FDataflowSLerpVectorSampler : FDataflowVectorSamplerBase
---@field Blend float
local FDataflowSLerpVectorSampler = {}



---@class FDataflowSamplerToAttributeNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Sampler FDataflowSamplerTypes
---@field AttributeName FString
---@field bSaveAsColor boolean
---@field VertexGroup FScalarVertexPropertyGroup
---@field VertexSelection FDataflowVertexSelection
---@field bUseDefaultValue boolean
---@field DefaultValue float
---@field DefaultVectorValue FVector
local FDataflowSamplerToAttributeNode = {}



---@class FDataflowSamplerToImageNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
---@field Center FVector
---@field Extent FVector
---@field Plane EDataflowSlicePlaneOrientation
---@field Offset float
---@field bNormalize boolean
---@field Resolution EDataflowImageResolution
---@field Image FDataflowImage
local FDataflowSamplerToImageNode = {}



---@class FDataflowSamplerToPointsNode : FDataflowNode
---@field Points FDataflowPoints
---@field Sampler FDataflowSamplerTypes
---@field Attribute FString
local FDataflowSamplerToPointsNode = {}



---@class FDataflowSamplerTypes : FDataflowAnyType
---@field Value FDataflowSamplerTypesStorage
local FDataflowSamplerTypes = {}



---@class FDataflowSamplerTypesStorage
local FDataflowSamplerTypesStorage = {}


---@class FDataflowScaleVectorSampler : FDataflowVectorSamplerBase
local FDataflowScaleVectorSampler = {}


---@class FDataflowScaleVectorSamplerNode : FDataflowNode
---@field VectorSampler FDataflowVectorSampler
---@field FloatSampler FDataflowFloatSampler
local FDataflowScaleVectorSamplerNode = {}



---@class FDataflowSelectionToolNode : FDataflowToolNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
local FDataflowSelectionToolNode = {}



---@class FDataflowSignFloatSampler : FDataflowFloatSamplerBase
local FDataflowSignFloatSampler = {}


---@class FDataflowSignSamplerNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
local FDataflowSignSamplerNode = {}



---@class FDataflowSignVectorSampler : FDataflowVectorSamplerBase
local FDataflowSignVectorSampler = {}


---@class FDataflowSkeletonProxy : FDataflowAttributeProxy
local FDataflowSkeletonProxy = {}


---@class FDataflowSkinWeightData
---@field BoneWeights TArray<float>
---@field BoneIndices TArray<int32>
local FDataflowSkinWeightData = {}



---@class FDataflowSkinWeightsProxy : FDataflowAttributeProxy
---@field SourceType EProxySourceType
---@field Source FName
---@field Destination FName
local FDataflowSkinWeightsProxy = {}



---@class FDataflowSmoothStepFloatSampler : FDataflowFloatSamplerBase
---@field MinValue float
---@field MaxValue float
---@field ValueA float
---@field ValueB float
local FDataflowSmoothStepFloatSampler = {}



---@class FDataflowSmoothStepFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field SmoothStepSampler FDataflowSmoothStepFloatSampler
local FDataflowSmoothStepFloatSamplerNode = {}



---@class FDataflowSmoothStepVectorSampler : FDataflowVectorSamplerBase
---@field MinValue FVector
---@field MaxValue FVector
---@field ValueA FVector
---@field ValueB FVector
local FDataflowSmoothStepVectorSampler = {}



---@class FDataflowSmoothStepVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field SmoothStepSampler FDataflowSmoothStepVectorSampler
local FDataflowSmoothStepVectorSamplerNode = {}



---@class FDataflowSplitVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field SamplerX FDataflowFloatSampler
---@field SamplerY FDataflowFloatSampler
---@field SamplerZ FDataflowFloatSampler
local FDataflowSplitVectorSamplerNode = {}



---@class FDataflowStaticMeshTerminalNode : FDataflowTerminalNode
---@field Mesh UDynamicMesh
---@field Materials TArray<UMaterialInterface>
---@field AssetPath FString
---@field StaticMeshAsset UStaticMesh
local FDataflowStaticMeshTerminalNode = {}



---@class FDataflowStepFloatSampler : FDataflowFloatSamplerBase
---@field Step float
---@field ValueA float
---@field ValueB float
local FDataflowStepFloatSampler = {}



---@class FDataflowStepFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field StepSampler FDataflowStepFloatSampler
local FDataflowStepFloatSamplerNode = {}



---@class FDataflowStepVectorSampler : FDataflowVectorSamplerBase
---@field Step FVector
---@field ValueA FVector
---@field ValueB FVector
local FDataflowStepVectorSampler = {}



---@class FDataflowStepVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field StepSampler FDataflowStepVectorSampler
local FDataflowStepVectorSamplerNode = {}



---@class FDataflowTextureToAttributeNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Texture UTexture2D
---@field UVChannel int32
---@field AttributeName FString
---@field VertexGroup FScalarVertexPropertyGroup
---@field bMultithreadProcessing boolean
local FDataflowTextureToAttributeNode = {}



---@class FDataflowTextureVectorSampler : FDataflowVectorSamplerBase
---@field Texture UTexture2D
local FDataflowTextureVectorSampler = {}



---@class FDataflowTextureVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field TextureSampler FDataflowTextureVectorSampler
local FDataflowTextureVectorSamplerNode = {}



---@class FDataflowTilingFloatSampler : FDataflowFloatSamplerBase
---@field Offset FVector
---@field TileSize FVector
local FDataflowTilingFloatSampler = {}



---@class FDataflowTilingSamplerNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
---@field Offset FVector
---@field TileSize FVector
local FDataflowTilingSamplerNode = {}



---@class FDataflowTilingVectorSampler : FDataflowVectorSamplerBase
---@field Offset FVector
---@field TileSize FVector
local FDataflowTilingVectorSampler = {}



---@class FDataflowToolNode : FDataflowNode
---@field Snapshots FDataflowToolNodeSnapshotSet
local FDataflowToolNode = {}



---@class FDataflowToolNodeSnapshot
---@field Name FString
---@field Description FString
---@field Data FManagedArrayCollection
---@field Date FDateTime
---@field bLocked boolean
local FDataflowToolNodeSnapshot = {}



---@class FDataflowToolNodeSnapshotSet
---@field ActiveSnapshot int32
---@field Snapshots TArray<FDataflowToolNodeSnapshot>
local FDataflowToolNodeSnapshotSet = {}



---@class FDataflowTransformFloatSampler : FDataflowFloatSamplerBase
---@field Transform FTransform
---@field bInverseTransform boolean
local FDataflowTransformFloatSampler = {}



---@class FDataflowTransformFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field TransformSampler FDataflowTransformFloatSampler
local FDataflowTransformFloatSamplerNode = {}



---@class FDataflowTriangleLabelsProxy : FDataflowAttributeProxy
---@field SourceType EProxySourceType
---@field Source FName
---@field Destination FName
local FDataflowTriangleLabelsProxy = {}



---@class FDataflowTurbulenceFloatSampler : FDataflowFloatSamplerBase
---@field Amplitude float
---@field Frequency float
---@field Offset FVector
---@field Octaves int32
---@field Lacunarity float
---@field Gain float
---@field RenderBounds FBox
local FDataflowTurbulenceFloatSampler = {}



---@class FDataflowTurbulenceFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field TurbulenceSampler FDataflowTurbulenceFloatSampler
local FDataflowTurbulenceFloatSamplerNode = {}



---@class FDataflowUniformFloatSampler : FDataflowFloatSamplerBase
---@field Value float
---@field RenderBounds FBox
local FDataflowUniformFloatSampler = {}



---@class FDataflowUniformFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field UniformSampler FDataflowUniformFloatSampler
local FDataflowUniformFloatSamplerNode = {}



---@class FDataflowUniformVectorSampler : FDataflowVectorSamplerBase
---@field Value FVector3f
---@field RenderBounds FBox
local FDataflowUniformVectorSampler = {}



---@class FDataflowUniformVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field UniformSampler FDataflowUniformVectorSampler
local FDataflowUniformVectorSamplerNode = {}



---@class FDataflowVectorDeviationFloatSampler : FDataflowFloatSamplerBase
---@field ReferenceVector FVector
local FDataflowVectorDeviationFloatSampler = {}



---@class FDataflowVectorDeviationSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field VectorDeviationSampler FDataflowFloatSampler
---@field ReferenceVector FVector
local FDataflowVectorDeviationSamplerNode = {}



---@class FDataflowVectorLengthFloatSampler : FDataflowFloatSamplerBase
local FDataflowVectorLengthFloatSampler = {}


---@class FDataflowVectorLengthSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field VectorLengthSampler FDataflowFloatSampler
local FDataflowVectorLengthSamplerNode = {}



---@class FDataflowVectorSampler : FDataflowVectorSamplerBase
local FDataflowVectorSampler = {}


---@class FDataflowVectorSamplerBase
local FDataflowVectorSamplerBase = {}


---@class FDataflowVectorToFloatSampler : FDataflowFloatSamplerBase
---@field ElementIndex int32
local FDataflowVectorToFloatSampler = {}



---@class FDataflowVertexAttributeEditableNode : FDataflowToolNode
local FDataflowVertexAttributeEditableNode = {}


---@class FDataflowVertexColorToAttributeNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field ColorChannel EDataflowImageChannel
---@field AttributeName FString
---@field ScalingFactor float
---@field VertexGroup FScalarVertexPropertyGroup
local FDataflowVertexColorToAttributeNode = {}



---@class FDataflowVertexSkinWeightData
local FDataflowVertexSkinWeightData = {}


---@class FDataflowVisualizeAttributeNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field AttributeName FString
---@field VertexGroup FScalarVertexPropertyGroup
local FDataflowVisualizeAttributeNode = {}



---@class FDataflowfBmFloatSampler : FDataflowFloatSamplerBase
---@field Amplitude float
---@field Frequency float
---@field Offset FVector
---@field Octaves int32
---@field Lacunarity float
---@field Gain float
---@field RenderBounds FBox
local FDataflowfBmFloatSampler = {}



---@class FDataflowfBmFloatSamplerNode : FDataflowNode
---@field Sampler FDataflowFloatSampler
---@field fBmSampler FDataflowfBmFloatSampler
local FDataflowfBmFloatSamplerNode = {}



---@class FDataflowfBmVectorSampler : FDataflowVectorSamplerBase
---@field Amplitude float
---@field Frequency float
---@field Offset FVector
---@field Octaves int32
---@field Lacunarity float
---@field Gain float
---@field RenderBounds FBox
local FDataflowfBmVectorSampler = {}



---@class FDataflowfBmVectorSamplerNode : FDataflowNode
---@field Sampler FDataflowVectorSampler
---@field fBmSampler FDataflowfBmVectorSampler
local FDataflowfBmVectorSamplerNode = {}



---@class FDisplaceDataflowMeshDataflowNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field Selection FDataflowVertexSelection
---@field Sampler FDataflowSamplerTypes
---@field bRecomputeNormals boolean
local FDisplaceDataflowMeshDataflowNode = {}



---@class FFilterPointsByAttributeDataflowNode : FDataflowNode
---@field Points FDataflowPoints
---@field Operation EFilterByAttributeOperation
---@field Attribute FString
---@field Value float
---@field Value2 float
---@field FilteredPoints FDataflowPoints
---@field PointSelection FDataflowVertexSelection
local FFilterPointsByAttributeDataflowNode = {}



---@class FFloatOverrideDataflowNode : FDataflowNode
---@field PropertyName FName
---@field KeyName FName
---@field ValueOut float
local FFloatOverrideDataflowNode = {}



---@class FGetPhysicsAssetFromSkeletalMeshDataflowNode : FDataflowNode
---@field SkeletalMesh USkeletalMesh
---@field PhysicsAsset UPhysicsAsset
local FGetPhysicsAssetFromSkeletalMeshDataflowNode = {}



---@class FGetPointsCollectionDataflowNode : FDataflowNode
---@field Points FDataflowPoints
---@field Collection FManagedArrayCollection
local FGetPointsCollectionDataflowNode = {}



---@class FGetSelectionSetDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Attribute FString
---@field Selection FDataflowSelectionTypes
local FGetSelectionSetDataflowNode = {}



---@class FGetSkeletalMeshDataflowNode : FDataflowNode
---@field SkeletalMesh USkeletalMesh
---@field PropertyName FName
local FGetSkeletalMeshDataflowNode = {}



---@class FGetSkeletonDataflowNode : FDataflowNode
---@field Skeleton USkeleton
---@field PropertyName FName
local FGetSkeletonDataflowNode = {}



---@class FGetStaticMeshBoundingBoxDataflowNode : FDataflowNode
---@field StaticMesh UStaticMesh
---@field BoundingBox FBox
---@field Center FVector
---@field Dimensions FVector
local FGetStaticMeshBoundingBoxDataflowNode = {}



---@class FGetStaticMeshDataflowNode : FDataflowNode
---@field StaticMesh UStaticMesh
---@field PropertyName FName
local FGetStaticMeshDataflowNode = {}



---@class FGetStaticMeshDataflowNode_v2 : FDataflowNode
---@field StaticMesh UStaticMesh
local FGetStaticMeshDataflowNode_v2 = {}



---@class FMakeAttributeKeyDataflowNode : FDataflowNode
---@field GroupIn FString
---@field AttributeIn FString
---@field AttributeKeyOut FCollectionAttributeKey
local FMakeAttributeKeyDataflowNode = {}



---@class FMakeBoxMeshDataflowNode : FDataflowNode
---@field Center FVector
---@field Size FVector
---@field SubdivisionsX int32
---@field SubdivisionsY int32
---@field SubdivisionsZ int32
---@field Mesh UDynamicMesh
local FMakeBoxMeshDataflowNode = {}



---@class FMakeBoxMeshDataflowNode_v2 : FDataflowNode
---@field Center FVector
---@field Size FVector
---@field SubdivisionsX int32
---@field SubdivisionsY int32
---@field SubdivisionsZ int32
---@field Mesh UDataflowMesh
local FMakeBoxMeshDataflowNode_v2 = {}



---@class FMakeCapsuleMeshDataflowNode : FDataflowNode
---@field Radius float
---@field SegmentLength float
---@field NumHemisphereArcSteps int32
---@field NumCircleSteps int32
---@field NumSegmentSteps int32
---@field Mesh UDynamicMesh
local FMakeCapsuleMeshDataflowNode = {}



---@class FMakeCapsuleMeshDataflowNode_v2 : FDataflowNode
---@field Radius float
---@field SegmentLength float
---@field NumHemisphereArcSteps int32
---@field NumCircleSteps int32
---@field NumSegmentSteps int32
---@field Mesh UDataflowMesh
local FMakeCapsuleMeshDataflowNode_v2 = {}



---@class FMakeCylinderMeshDataflowNode : FDataflowNode
---@field Radius1 float
---@field Radius2 float
---@field Height float
---@field LengthSamples int32
---@field AngleSamples int32
---@field Mesh UDynamicMesh
local FMakeCylinderMeshDataflowNode = {}



---@class FMakeCylinderMeshDataflowNode_v2 : FDataflowNode
---@field Radius1 float
---@field Radius2 float
---@field Height float
---@field LengthSamples int32
---@field AngleSamples int32
---@field Mesh UDataflowMesh
local FMakeCylinderMeshDataflowNode_v2 = {}



---@class FMakeDiscMeshDataflowNode : FDataflowNode
---@field Radius float
---@field Normal FVector
---@field AngleSamples int32
---@field RadialSamples int32
---@field StartAngle float
---@field EndAngle float
---@field Mesh UDynamicMesh
local FMakeDiscMeshDataflowNode = {}



---@class FMakeDiscMeshDataflowNode_v2 : FDataflowNode
---@field Radius float
---@field Normal FVector
---@field AngleSamples int32
---@field RadialSamples int32
---@field StartAngle float
---@field EndAngle float
---@field Mesh UDataflowMesh
local FMakeDiscMeshDataflowNode_v2 = {}



---@class FMakeRectangleMeshDataflowNode : FDataflowNode
---@field Origin FVector
---@field Normal FVector
---@field Width float
---@field Height float
---@field WidthVertexCount int32
---@field HeightVertexCount int32
---@field Mesh UDynamicMesh
local FMakeRectangleMeshDataflowNode = {}



---@class FMakeRectangleMeshDataflowNode_v2 : FDataflowNode
---@field Origin FVector
---@field Normal FVector
---@field Width float
---@field Height float
---@field WidthVertexCount int32
---@field HeightVertexCount int32
---@field Mesh UDataflowMesh
local FMakeRectangleMeshDataflowNode_v2 = {}



---@class FMakeSelectionSetDataflowNode : FDataflowNode
---@field Collection FManagedArrayCollection
---@field Selection FDataflowSelectionTypes
---@field Attribute FString
---@field bStoreAsFloat boolean
local FMakeSelectionSetDataflowNode = {}



---@class FMakeSphereMeshDataflowNode : FDataflowNode
---@field Radius float
---@field NumPhi int32
---@field NumTheta int32
---@field Mesh UDynamicMesh
local FMakeSphereMeshDataflowNode = {}



---@class FMakeSphereMeshDataflowNode_v2 : FDataflowNode
---@field Radius float
---@field NumPhi int32
---@field NumTheta int32
---@field Mesh UDataflowMesh
local FMakeSphereMeshDataflowNode_v2 = {}



---@class FMakeStairMeshDataflowNode : FDataflowNode
---@field StairType EDataflowStairTypeEnum
---@field NumSteps int32
---@field StepWidth float
---@field StepHeight float
---@field StepDepth float
---@field CurveAngle float
---@field InnerRadius float
---@field Mesh UDynamicMesh
local FMakeStairMeshDataflowNode = {}



---@class FMakeStairMeshDataflowNode_v2 : FDataflowNode
---@field StairType EDataflowStairTypeEnum
---@field NumSteps int32
---@field StepWidth float
---@field StepHeight float
---@field StepDepth float
---@field CurveAngle float
---@field InnerRadius float
---@field Mesh UDataflowMesh
local FMakeStairMeshDataflowNode_v2 = {}



---@class FMakeTorusMeshDataflowNode : FDataflowNode
---@field Origin FVector
---@field Radius1 float
---@field ProfileVertexCount int32
---@field Radius2 float
---@field SweepVertexCount int32
---@field Mesh UDynamicMesh
local FMakeTorusMeshDataflowNode = {}



---@class FMakeTorusMeshDataflowNode_v2 : FDataflowNode
---@field Origin FVector
---@field Radius1 float
---@field ProfileVertexCount int32
---@field Radius2 float
---@field SweepVertexCount int32
---@field Mesh UDataflowMesh
local FMakeTorusMeshDataflowNode_v2 = {}



---@class FPointsToDataflowPointsDataflowNode : FDataflowNode
---@field Points TArray<FVector>
---@field OutPoints FDataflowPoints
local FPointsToDataflowPointsDataflowNode = {}



---@class FSamplerRangeDataflowNode : FDataflowNode
---@field Sampler FDataflowSamplerTypes
---@field PointSeparation float
---@field NumSamplePoints int32
---@field MinSampledValue float
---@field MaxSampledValue float
local FSamplerRangeDataflowNode = {}



---@class FScalarVertexPropertyGroup
---@field Name FName
local FScalarVertexPropertyGroup = {}



---@class FSelectionSetDataflowNode : FDataflowNode
---@field Indices FString
---@field IndicesOut TArray<int32>
local FSelectionSetDataflowNode = {}



---@class FSkeletalMeshBoneDataflowNode : FDataflowNode
---@field BoneName FName
---@field SkeletalMesh USkeletalMesh
---@field BoneIndexOut int32
---@field PropertyName FName
local FSkeletalMeshBoneDataflowNode = {}



---@class FSkeletalMeshReferenceTransformDataflowNode : FDataflowNode
---@field SkeletalMeshIn USkeletalMesh
---@field BoneIndexIn int32
---@field TransformOut FTransform
local FSkeletalMeshReferenceTransformDataflowNode = {}



---@class FSkeletonAssetTerminalNode : FDataflowTerminalNode
---@field SourceSkeleton USkeleton
---@field SkeletonAsset USkeleton
local FSkeletonAssetTerminalNode = {}



---@class FTransferMeshAttributesDataflowNode : FDataflowNode
---@field Mesh UDataflowMesh
---@field SourceMesh UDataflowMesh
---@field All FDataflowFunctionProperty
---@field None FDataflowFunctionProperty
---@field AttributeProxies TArray<FInstancedStruct>
local FTransferMeshAttributesDataflowNode = {}



