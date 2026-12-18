---@meta

---@class FAnimNode_RigLogic : FAnimNode_Base
---@field AnimSequence FPoseLink
---@field CacheAnimCurveNames boolean
---@field LODThreshold int32
local FAnimNode_RigLogic = {}



---@class FBoneIndexControlAttributeMapping
local FBoneIndexControlAttributeMapping = {}


---@class FCoordinateSystem
---@field XAxis EDirection
---@field YAxis EDirection
---@field ZAxis EDirection
local FCoordinateSystem = {}



---@class FDNAConfig
---@field Layers int32
---@field MaxLODPerPlatform FPerPlatformInt
---@field MinLODPerPlatform FPerPlatformInt
---@field ExactLODs TArray<uint8>
---@field InternalExactLODs TArray<uint16>
---@field CoordinateSystemTransformPolicy ECoordinateSystemTransformPolicy
---@field CoordinateSystem FCoordinateSystem
---@field RotationSign FRotationSign
---@field RotationSequence ERotationSequence
---@field FaceWindingOrder EFaceWindingOrder
local FDNAConfig = {}



---@class FMeshBlendShapeChannelMapping
---@field MeshIndex int32
---@field BlendShapeChannelIndex int32
local FMeshBlendShapeChannelMapping = {}



---@class FPerPlatformERigLogicCalculationType : FPerPlatformInt
local FPerPlatformERigLogicCalculationType = {}


---@class FPerPlatformERigLogicFloatingPointType : FPerPlatformInt
local FPerPlatformERigLogicFloatingPointType = {}


---@class FRigLogicConfiguration
---@field CalculationType ERigLogicCalculationType
---@field CalculationTypePerPlatform FPerPlatformERigLogicCalculationType
---@field FloatingPointTypePerPlatform FPerPlatformERigLogicFloatingPointType
---@field EnableMultiThreadMLComputePerPlatform FPerPlatformBool
---@field LoadJoints boolean
---@field LoadBlendShapes boolean
---@field LoadAnimatedMaps boolean
---@field LoadMachineLearnedBehavior boolean
---@field LoadRBFBehavior boolean
---@field LoadTwistSwingBehavior boolean
---@field TranslationType ERigLogicTranslationType
---@field RotationType ERigLogicRotationType
---@field RotationOrder ERigLogicRotationOrder
---@field ScaleType ERigLogicScaleType
---@field TranslationPruningThreshold float
---@field RotationPruningThreshold float
---@field ScalePruningThreshold float
local FRigLogicConfiguration = {}



---@class FRigUnit_RigLogic : FRigUnitMutable
---@field Data FRigUnit_RigLogic_Data
---@field bIsInitialized boolean
local FRigUnit_RigLogic = {}



---@class FRigUnit_RigLogic_Data
---@field SkelMeshComponent TWeakObjectPtr<USkeletalMeshComponent>
---@field InputCurveIndices TArray<int32>
---@field MLMaskCurveIndices TArray<int32>
---@field HierarchyBoneIndices TArray<int32>
---@field DriverJointsToControlAttributesMap TArray<FBoneIndexControlAttributeMapping>
---@field MorphTargetCurveIndices TArray<FRigUnit_RigLogic_IntArray>
---@field BlendShapeIndices TArray<FRigUnit_RigLogic_IntArray>
---@field CurveElementIndicesForAnimMaps TArray<FRigUnit_RigLogic_IntArray>
---@field RigLogicIndicesForAnimMaps TArray<FRigUnit_RigLogic_IntArray>
---@field CurrentLOD uint32
local FRigUnit_RigLogic_Data = {}



---@class FRigUnit_RigLogic_IntArray
---@field Values TArray<int32>
local FRigUnit_RigLogic_IntArray = {}



---@class FRigUnit_RigLogic_IntMatrix
---@field Values TArray<FRigUnit_RigLogic_IntArray>
local FRigUnit_RigLogic_IntMatrix = {}



---@class FRotationSign
---@field XAxis ERotationDirection
---@field YAxis ERotationDirection
---@field ZAxis ERotationDirection
local FRotationSign = {}



---@class FTextureCoordinate
---@field U float
---@field V float
local FTextureCoordinate = {}



---@class FVertexLayout
---@field position int32
---@field TextureCoordinate int32
---@field Normal int32
local FVertexLayout = {}



---@class UDEPRECATED_DNAIndexMapping : UAssetUserData
local UDEPRECATED_DNAIndexMapping = {}


---@class UDNA : UObject
---@field DNAConfig FDNAConfig
---@field bKeepDNAAfterInitialization boolean
---@field bUseOptimizedCooking boolean
---@field MetaData TMap<FString, FString>
---@field RigLogicConfiguration FRigLogicConfiguration
local UDNA = {}



---@class UDNAAsset : UAssetUserData
---@field DnaFileName FString
---@field bKeepDNAAfterInitialization boolean
---@field MetaData TMap<FString, FString>
---@field RigLogicConfiguration FRigLogicConfiguration
local UDNAAsset = {}



---@class UDNAAssetUserData : UAssetUserData
---@field DNAAsset UDNA
local UDNAAssetUserData = {}



---@class UDNAConfigHolder : UObject
---@field Config FDNAConfig
local UDNAConfigHolder = {}



---@class USkelMeshDNAUtils : UObject
local USkelMeshDNAUtils = {}


