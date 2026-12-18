---@meta

---@class FAnimNode_BlendProfileLayeredBlend : FAnimNode_Base
---@field BasePose FPoseLink
---@field BlendPose FPoseLink
---@field BlendProfileAsset UBlendProfileStandalone
---@field RotationBlendSpace EBlendProfileRotationBlendSpace
---@field bCustomCurveBlending boolean
---@field CurveBlendingOption ECurveBlendOption::Type
---@field SkeletonGuid FGuid
---@field VirtualBoneGuid FGuid
---@field MaskTableGuid FGuid
---@field BlendWeight float
---@field bBlendRootMotionBasedOnRootBone boolean
---@field CachedBlendProfile UBlendProfileStandalone
local FAnimNode_BlendProfileLayeredBlend = {}



---@class FBlendProfileStandaloneCachedData
---@field Skeleton USkeleton
---@field BoneBlendWeights TArray<float>
---@field SerializedCurveBlendWeights TArray<FMaskedCurveWeightSerialised>
---@field SerializedAttributeBlendWeights TArray<FMaskedAttributeWeightSerialised>
---@field Mode EBlendProfileMode
local FBlendProfileStandaloneCachedData = {}



---@class FHierarchyTable_ElementType_Mask : FHierarchyTable_ElementType
---@field Value float
local FHierarchyTable_ElementType_Mask = {}



---@class FHierarchyTable_TablePayloadType_Skeleton : FHierarchyTable_TablePayloadType
---@field EntryType ESkeletonHierarchyTable_TablePayloadEntryType
local FHierarchyTable_TablePayloadType_Skeleton = {}



---@class FHierarchyTable_TableType_Skeleton : FHierarchyTable_TableType
---@field Skeleton USkeleton
local FHierarchyTable_TableType_Skeleton = {}



---@class FMaskedAttributeWeightSerialised
---@field AttributeNamespace FName
---@field AttributeName FName
---@field AttributeIndex int32
---@field Weight float
local FMaskedAttributeWeightSerialised = {}



---@class FMaskedCurveWeightSerialised
---@field CurveName FName
---@field Weight float
local FMaskedCurveWeightSerialised = {}



---@class UBlendProfileStandalone : UObject
---@field Type EBlendProfileStandaloneType
---@field CachedBlendProfileData FBlendProfileStandaloneCachedData
---@field Skeleton USkeleton
---@field SkeletonHierarchyGuid FGuid
---@field SkeletonVirtualBonesHierarchyGuid FGuid
local UBlendProfileStandalone = {}



