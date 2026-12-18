---@meta

---@class FInterchangeAnimationPayLoadKey
---@field UniqueID FString
---@field Type EInterchangeAnimationPayLoadType
local FInterchangeAnimationPayLoadKey = {}



---@class FInterchangeGroomPayloadKey
---@field UniqueID FString
---@field Type EInterchangeGroomPayLoadType
---@field FrameNumber int32
local FInterchangeGroomPayloadKey = {}



---@class FInterchangeMeshPayLoadKey
---@field UniqueID FString
---@field Type EInterchangeMeshPayLoadType
---@field FrameNumber int32
local FInterchangeMeshPayLoadKey = {}



---@class UInterchangeAnimationTrackBaseNode : UInterchangeBaseNode
local UInterchangeAnimationTrackBaseNode = {}

---@param AttributeValue int32
function UInterchangeAnimationTrackBaseNode:SetCustomCompletionMode(AttributeValue) end
---@param AttributeValue int32
function UInterchangeAnimationTrackBaseNode:GetCustomCompletionMode(AttributeValue) end


---@class UInterchangeAnimationTrackNode : UInterchangeAnimationTrackBaseNode
local UInterchangeAnimationTrackNode = {}

---@param PropertyTrack EInterchangePropertyTracks
function UInterchangeAnimationTrackNode:SetCustomPropertyTrack(PropertyTrack) end
---@param AttributeValue int32
function UInterchangeAnimationTrackNode:SetCustomFrameCount(AttributeValue) end
---@param InUniqueId FString
---@param InType EInterchangeAnimationPayLoadType
function UInterchangeAnimationTrackNode:SetCustomAnimationPayloadKey(InUniqueId, InType) end
---@param DependencyUid FString
function UInterchangeAnimationTrackNode:SetCustomActorDependencyUid(DependencyUid) end
---@param PropertyTrack EInterchangePropertyTracks
function UInterchangeAnimationTrackNode:GetCustomPropertyTrack(PropertyTrack) end
---@param AttributeValue int32
function UInterchangeAnimationTrackNode:GetCustomFrameCount(AttributeValue) end
---@param AnimationPayLoadKey FInterchangeAnimationPayLoadKey
function UInterchangeAnimationTrackNode:GetCustomAnimationPayloadKey(AnimationPayLoadKey) end
---@param DependencyUid FString
function UInterchangeAnimationTrackNode:GetCustomActorDependencyUid(DependencyUid) end


---@class UInterchangeAnimationTrackSetInstanceNode : UInterchangeAnimationTrackBaseNode
local UInterchangeAnimationTrackSetInstanceNode = {}

---@param AttributeValue FString
function UInterchangeAnimationTrackSetInstanceNode:SetCustomTrackSetDependencyUid(AttributeValue) end
---@param AttributeValue float
function UInterchangeAnimationTrackSetInstanceNode:SetCustomTimeScale(AttributeValue) end
---@param AttributeValue int32
function UInterchangeAnimationTrackSetInstanceNode:SetCustomStartFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeAnimationTrackSetInstanceNode:SetCustomDuration(AttributeValue) end
---@param AttributeValue FString
function UInterchangeAnimationTrackSetInstanceNode:GetCustomTrackSetDependencyUid(AttributeValue) end
---@param AttributeValue float
function UInterchangeAnimationTrackSetInstanceNode:GetCustomTimeScale(AttributeValue) end
---@param AttributeValue int32
function UInterchangeAnimationTrackSetInstanceNode:GetCustomStartFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeAnimationTrackSetInstanceNode:GetCustomDuration(AttributeValue) end


---@class UInterchangeAnimationTrackSetNode : UInterchangeBaseNode
local UInterchangeAnimationTrackSetNode = {}

---@param AttributeValue float
function UInterchangeAnimationTrackSetNode:SetCustomFrameRate(AttributeValue) end
---@param AnimationTrackUid FString
function UInterchangeAnimationTrackSetNode:RemoveCustomAnimationTrackUid(AnimationTrackUid) end
---@param AttributeValue float
function UInterchangeAnimationTrackSetNode:GetCustomFrameRate(AttributeValue) end
---@param OutAnimationTrackUids TArray<FString>
function UInterchangeAnimationTrackSetNode:GetCustomAnimationTrackUids(OutAnimationTrackUids) end
function UInterchangeAnimationTrackSetNode:GetCustomAnimationTrackUidCount() end
---@param Index int32
---@param OutAnimationTrackUid FString
function UInterchangeAnimationTrackSetNode:GetCustomAnimationTrackUid(Index, OutAnimationTrackUid) end
---@param AnimationTrackUid FString
function UInterchangeAnimationTrackSetNode:AddCustomAnimationTrackUid(AnimationTrackUid) end


---@class UInterchangeAudioSoundWaveNode : UInterchangeBaseNode
local UInterchangeAudioSoundWaveNode = {}


---@class UInterchangeBaseCameraNode : UInterchangeBaseNode
local UInterchangeBaseCameraNode = {}

---@param AttributeValue float
function UInterchangeBaseCameraNode:SetCustomNearClipPlane(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:SetCustomExposureShutterSpeed(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:SetCustomExposureISO(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:SetCustomExposureFstop(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:SetCustomExposureCompensation(AttributeValue) end
---@param AttributeValue EInterchangeAutoExposureMethod
function UInterchangeBaseCameraNode:SetCustomAutoExposureMethod(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:GetCustomNearClipPlane(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:GetCustomExposureShutterSpeed(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:GetCustomExposureISO(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:GetCustomExposureFstop(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraNode:GetCustomExposureCompensation(AttributeValue) end
---@param AttributeValue EInterchangeAutoExposureMethod
function UInterchangeBaseCameraNode:GetCustomAutoExposureMethod(AttributeValue) end


---@class UInterchangeBaseLightNode : UInterchangeBaseNode
local UInterchangeBaseLightNode = {}

---@param AttributeValue boolean
function UInterchangeBaseLightNode:SetCustomUseTemperature(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseLightNode:SetCustomTemperature(AttributeValue) end
---@param AttributeValue FLinearColor
function UInterchangeBaseLightNode:SetCustomLightColor(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseLightNode:SetCustomIntensity(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeBaseLightNode:GetCustomUseTemperature(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseLightNode:GetCustomTemperature(AttributeValue) end
---@param AttributeValue FLinearColor
function UInterchangeBaseLightNode:GetCustomLightColor(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseLightNode:GetCustomIntensity(AttributeValue) end


---@class UInterchangeDecalMaterialNode : UInterchangeShaderNode
local UInterchangeDecalMaterialNode = {}


---@class UInterchangeDecalNode : UInterchangeBaseNode
local UInterchangeDecalNode = {}

---@param AttributeValue int32
function UInterchangeDecalNode:SetCustomSortOrder(AttributeValue) end
---@param AttributeValue FVector
function UInterchangeDecalNode:SetCustomDecalSize(AttributeValue) end
---@param AttributeValue FString
function UInterchangeDecalNode:SetCustomDecalMaterialPathName(AttributeValue) end
---@param AttributeValue int32
function UInterchangeDecalNode:GetCustomSortOrder(AttributeValue) end
---@param AttributeValue FVector
function UInterchangeDecalNode:GetCustomDecalSize(AttributeValue) end
---@param AttributeValue FString
function UInterchangeDecalNode:GetCustomDecalMaterialPathName(AttributeValue) end


---@class UInterchangeDirectionalLightNode : UInterchangeBaseLightNode
local UInterchangeDirectionalLightNode = {}

---@param AttributeValue float
function UInterchangeDirectionalLightNode:SetCustomLightSourceAngle(AttributeValue) end
---@param AttributeValue float
function UInterchangeDirectionalLightNode:GetCustomLightSourceAngle(AttributeValue) end


---@class UInterchangeFunctionCallShaderNode : UInterchangeShaderNode
local UInterchangeFunctionCallShaderNode = {}

---@param AttributeValue FString
function UInterchangeFunctionCallShaderNode:SetCustomMaterialFunction(AttributeValue) end
---@param AttributeValue FString
function UInterchangeFunctionCallShaderNode:GetCustomMaterialFunction(AttributeValue) end


---@class UInterchangeGeometryCacheNode : UInterchangeMeshNode
local UInterchangeGeometryCacheNode = {}

---@param AttributeValue int32
function UInterchangeGeometryCacheNode:SetCustomStartFrame(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheNode:SetCustomHasConstantTopology(AttributeValue) end
---@param AttributeValue double
function UInterchangeGeometryCacheNode:SetCustomFrameRate(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheNode:SetCustomEndFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheNode:GetCustomStartFrame(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheNode:GetCustomHasConstantTopology(AttributeValue) end
---@param AttributeValue double
function UInterchangeGeometryCacheNode:GetCustomFrameRate(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheNode:GetCustomEndFrame(AttributeValue) end


---@class UInterchangeGroomBindingNode : UInterchangeBaseNode
local UInterchangeGroomBindingNode = {}

---@param AttributeValue FString
function UInterchangeGroomBindingNode:SetTargetMeshDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomBindingNode:SetGroomDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomBindingNode:GetTargetMeshDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomBindingNode:GetGroomDependencyUid(AttributeValue) end


---@class UInterchangeGroomComponentNode : UInterchangeSceneComponentNode
local UInterchangeGroomComponentNode = {}

---@param AttributeValue FString
function UInterchangeGroomComponentNode:SetGroomDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomComponentNode:SetGroomBindingDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomComponentNode:GetGroomDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomComponentNode:GetGroomBindingDependencyUid(AttributeValue) end


---@class UInterchangeGroomNode : UInterchangeBaseNode
local UInterchangeGroomNode = {}

---@param PayloadKey FString
---@param PayloadType EInterchangeGroomPayLoadType
function UInterchangeGroomNode:SetPayLoadKey(PayloadKey, PayloadType) end
---@param AttributeValue int32
function UInterchangeGroomNode:SetCustomStartFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomNode:SetCustomNumFrames(AttributeValue) end
---@param AttributeValue EInterchangeGroomCacheAttributes
function UInterchangeGroomNode:SetCustomGroomCacheAttributes(AttributeValue) end
---@param AttributeValue double
function UInterchangeGroomNode:SetCustomFrameRate(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomNode:SetCustomEndFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomNode:GetCustomStartFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomNode:GetCustomNumFrames(AttributeValue) end
---@param AttributeValue EInterchangeGroomCacheAttributes
function UInterchangeGroomNode:GetCustomGroomCacheAttributes(AttributeValue) end
---@param AttributeValue double
function UInterchangeGroomNode:GetCustomFrameRate(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomNode:GetCustomEndFrame(AttributeValue) end


---@class UInterchangeInstancedStaticMeshComponentNode : UInterchangeSceneComponentNode
local UInterchangeInstancedStaticMeshComponentNode = {}

---@param AttributeValue FString
function UInterchangeInstancedStaticMeshComponentNode:SetCustomInstancedAssetUid(AttributeValue) end
---@param OutInstanceTransforms TArray<FTransform>
function UInterchangeInstancedStaticMeshComponentNode:GetInstanceTransforms(OutInstanceTransforms) end
---@param AttributeValue FString
function UInterchangeInstancedStaticMeshComponentNode:GetCustomInstancedAssetUid(AttributeValue) end
---@param InInstanceTransforms TArray<FTransform>
function UInterchangeInstancedStaticMeshComponentNode:AddInstanceTransforms(InInstanceTransforms) end
---@param InstanceTransform FTransform
function UInterchangeInstancedStaticMeshComponentNode:AddInstanceTransform(InstanceTransform) end


---@class UInterchangeJointNode : UInterchangeSceneNode
local UInterchangeJointNode = {}

---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param AttributeValue FTransform
function UInterchangeJointNode:SetTimeZeroLocalTransform(BaseNodeContainer, AttributeValue) end
---@param InMeshToGlobalBindPoseReferences TMap<FString, FMatrix>
function UInterchangeJointNode:SetMeshUIDToGlobalBindPoseReferenceMap(InMeshToGlobalBindPoseReferences) end
---@param bHasInvalidBindPose boolean
function UInterchangeJointNode:SetHasInvalidBindPose(bHasInvalidBindPose) end
---@param AttributeValue FMatrix
function UInterchangeJointNode:SetGlobalMatrixForT0Rebinding(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param AttributeValue FTransform
function UInterchangeJointNode:SetBindPoseLocalTransform(BaseNodeContainer, AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeJointNode:GetTimeZeroLocalTransform(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param GlobalOffsetTransform FTransform
---@param AttributeValue FTransform
function UInterchangeJointNode:GetTimeZeroGlobalTransform(BaseNodeContainer, GlobalOffsetTransform, AttributeValue) end
---@param bHasInvalidBindPose boolean
function UInterchangeJointNode:GetHasInvalidBindPose(bHasInvalidBindPose) end
---@param AttributeValue FMatrix
function UInterchangeJointNode:GetGlobalMatrixForT0Rebinding(AttributeValue) end
---@param MeshUid FString
---@param GlobalBindPoseReference FMatrix
function UInterchangeJointNode:GetGlobalBindPoseReferenceFromMeshUID(MeshUid, GlobalBindPoseReference) end
---@param AttributeValue FTransform
function UInterchangeJointNode:GetBindPoseLocalTransform(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param GlobalOffsetTransform FTransform
---@param AttributeValue FTransform
function UInterchangeJointNode:GetBindPoseGlobalTransform(BaseNodeContainer, GlobalOffsetTransform, AttributeValue) end


---@class UInterchangeLightNode : UInterchangeBaseLightNode
local UInterchangeLightNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeLightNode:SetCustomUseIESBrightness(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FRotator
---@param bAddApplyDelegate boolean
function UInterchangeLightNode:SetCustomRotation(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue EInterchangeLightUnits
function UInterchangeLightNode:SetCustomIntensityUnits(AttributeValue) end
---@param AttributeValue FString
function UInterchangeLightNode:SetCustomIESTexture(AttributeValue) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeLightNode:SetCustomIESBrightnessScale(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeLightNode:SetCustomAttenuationRadius(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeLightNode:GetCustomUseIESBrightness(AttributeValue) end
---@param AttributeValue FRotator
function UInterchangeLightNode:GetCustomRotation(AttributeValue) end
---@param AttributeValue EInterchangeLightUnits
function UInterchangeLightNode:GetCustomIntensityUnits(AttributeValue) end
---@param AttributeValue FString
function UInterchangeLightNode:GetCustomIESTexture(AttributeValue) end
---@param AttributeValue float
function UInterchangeLightNode:GetCustomIESBrightnessScale(AttributeValue) end
---@param AttributeValue float
function UInterchangeLightNode:GetCustomAttenuationRadius(AttributeValue) end


---@class UInterchangeMaterialInstanceNode : UInterchangeBaseNode
local UInterchangeMaterialInstanceNode = {}

---@param AttributeValue boolean
function UInterchangeMaterialInstanceNode:SetCustomTwoSided(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialInstanceNode:SetCustomParent(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMaterialInstanceNode:SetCustomEnableTessellation(AttributeValue) end
---@param AttributeValue int32
function UInterchangeMaterialInstanceNode:SetCustomBlendMode(AttributeValue) end
---@param ParameterName FString
---@param AttributeValue FLinearColor
function UInterchangeMaterialInstanceNode:GetVectorParameterValue(ParameterName, AttributeValue) end
---@param ParameterName FString
---@param AttributeValue FString
function UInterchangeMaterialInstanceNode:GetTextureParameterValue(ParameterName, AttributeValue) end
---@param ParameterName FString
---@param AttributeValue boolean
function UInterchangeMaterialInstanceNode:GetStaticSwitchParameterValue(ParameterName, AttributeValue) end
---@param ParameterName FString
---@param AttributeValue float
function UInterchangeMaterialInstanceNode:GetScalarParameterValue(ParameterName, AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMaterialInstanceNode:GetCustomTwoSided(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialInstanceNode:GetCustomParent(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMaterialInstanceNode:GetCustomEnableTessellation(AttributeValue) end
---@param AttributeValue int32
function UInterchangeMaterialInstanceNode:GetCustomBlendMode(AttributeValue) end
---@param ParameterName FString
---@param AttributeValue FLinearColor
function UInterchangeMaterialInstanceNode:AddVectorParameterValue(ParameterName, AttributeValue) end
---@param ParameterName FString
---@param AttributeValue FString
function UInterchangeMaterialInstanceNode:AddTextureParameterValue(ParameterName, AttributeValue) end
---@param ParameterName FString
---@param AttributeValue boolean
function UInterchangeMaterialInstanceNode:AddStaticSwitchParameterValue(ParameterName, AttributeValue) end
---@param ParameterName FString
---@param AttributeValue float
function UInterchangeMaterialInstanceNode:AddScalarParameterValue(ParameterName, AttributeValue) end


---@class UInterchangeMaterialReferenceNode : UInterchangeBaseNode
local UInterchangeMaterialReferenceNode = {}

---@param AttributeValue FString
function UInterchangeMaterialReferenceNode:SetCustomContentPath(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialReferenceNode:GetCustomContentPath(AttributeValue) end


---@class UInterchangeMeshBundleNode : UInterchangeBaseNode
local UInterchangeMeshBundleNode = {}

---@param AttributeValue FString
function UInterchangeMeshBundleNode:SetCustomSkeletonDependencyUid(AttributeValue) end
function UInterchangeMeshBundleNode:ResetMeshNodeUids() end
---@param MeshLODNodeUid FString
function UInterchangeMeshBundleNode:RemoveMeshNodeUid(MeshLODNodeUid) end
---@param OutMeshNodeUids TArray<FString>
function UInterchangeMeshBundleNode:GetMeshNodeUids(OutMeshNodeUids) end
---@param MeshNodeUid FString
---@param OutNodeTransforms TArray<FTransform>
function UInterchangeMeshBundleNode:GetMeshNodeTransforms(MeshNodeUid, OutNodeTransforms) end
---@param AttributeValue FString
function UInterchangeMeshBundleNode:GetCustomSkeletonDependencyUid(AttributeValue) end
---@param MeshNodeUid FString
---@param Transforms TArray<FTransform>
function UInterchangeMeshBundleNode:AddMeshNodeTransforms(MeshNodeUid, Transforms) end
---@param MeshNodeUid FString
---@param Transform FTransform
function UInterchangeMeshBundleNode:AddMeshNodeTransform(MeshNodeUid, Transform) end


---@class UInterchangeMeshLODContainerNode : UInterchangeBaseNode
local UInterchangeMeshLODContainerNode = {}

function UInterchangeMeshLODContainerNode:ResetMeshLODNodeUids() end
---@param MeshLODNodeUid FString
function UInterchangeMeshLODContainerNode:RemoveMeshLODNodeUid(MeshLODNodeUid) end
---@param OutMeshLODNodeUid TArray<FString>
function UInterchangeMeshLODContainerNode:GetMeshLODNodeUids(OutMeshLODNodeUid) end
---@param OutMeshUids TSet<FString>
function UInterchangeMeshLODContainerNode:GetAllReferencedMeshUids(OutMeshUids) end
---@param MeshLODNodeUid FString
function UInterchangeMeshLODContainerNode:AddMeshLODNodeUid(MeshLODNodeUid) end
---@param LODIndex int32
---@param MeshUid FString
---@param Transform FTransform
function UInterchangeMeshLODContainerNode:AddMeshForLODIndex(LODIndex, MeshUid, Transform) end


---@class UInterchangeMeshNode : UInterchangeBaseNode
local UInterchangeMeshNode = {}

---@param SlotName FString
---@param MaterialDependencyUid FString
function UInterchangeMeshNode:SetSlotMaterialDependencyUid(SlotName, MaterialDependencyUid) end
---@param bIsSkinnedMesh boolean
function UInterchangeMeshNode:SetSkinnedMesh(bIsSkinnedMesh) end
---@param DependencyUid FString
function UInterchangeMeshNode:SetSkeletonDependencyUid(DependencyUid) end
---@param DependencyUid FString
function UInterchangeMeshNode:SetSceneInstanceUid(DependencyUid) end
---@param PayloadKey FString
---@param PayloadType EInterchangeMeshPayLoadType
function UInterchangeMeshNode:SetPayLoadKey(PayloadKey, PayloadType) end
---@param MorphTargetName FString
function UInterchangeMeshNode:SetMorphTargetName(MorphTargetName) end
---@param DependencyUid FString
function UInterchangeMeshNode:SetMorphTargetDependencyUid(DependencyUid) end
---@param bIsMorphTarget boolean
function UInterchangeMeshNode:SetMorphTarget(bIsMorphTarget) end
---@param AttributeValue int32
function UInterchangeMeshNode:SetCustomVertexCount(AttributeValue) end
---@param AttributeValue int32
function UInterchangeMeshNode:SetCustomUVCount(AttributeValue) end
---@param AttributeValue int32
function UInterchangeMeshNode:SetCustomPolygonCount(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:SetCustomHasVertexTangent(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:SetCustomHasVertexNormal(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:SetCustomHasVertexColor(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:SetCustomHasVertexBinormal(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:SetCustomHasSmoothGroup(AttributeValue) end
---@param AttributeValue EInterchangeMeshCollision
function UInterchangeMeshNode:SetCustomCollisionType(AttributeValue) end
---@param AttributeValue FBox
function UInterchangeMeshNode:SetCustomBoundingBox(AttributeValue) end
---@param SlotName FString
function UInterchangeMeshNode:RemoveSlotMaterialDependencyUid(SlotName) end
---@param DependencyUid FString
function UInterchangeMeshNode:RemoveSkeletonDependencyUid(DependencyUid) end
---@param DependencyUid FString
function UInterchangeMeshNode:RemoveSceneInstanceUid(DependencyUid) end
---@param DependencyUid FString
function UInterchangeMeshNode:RemoveMorphTargetDependencyUid(DependencyUid) end
---@param DependencyUid FString
function UInterchangeMeshNode:RemoveAssemblyPartDependencyUid(DependencyUid) end
function UInterchangeMeshNode:IsSkinnedMesh() end
function UInterchangeMeshNode:IsMorphTarget() end
---@param SlotName FString
---@param OutMaterialDependency FString
function UInterchangeMeshNode:GetSlotMaterialDependencyUid(SlotName, OutMaterialDependency) end
---@param OutMaterialDependencies TMap<FString, FString>
function UInterchangeMeshNode:GetSlotMaterialDependencies(OutMaterialDependencies) end
---@param Index int32
---@param OutDependency FString
function UInterchangeMeshNode:GetSkeletonDependency(Index, OutDependency) end
---@param OutDependencies TArray<FString>
function UInterchangeMeshNode:GetSkeletonDependencies(OutDependencies) end
function UInterchangeMeshNode:GetSkeletonDependeciesCount() end
function UInterchangeMeshNode:GetSceneInstanceUidsCount() end
---@param OutDependencies TArray<FString>
function UInterchangeMeshNode:GetSceneInstanceUids(OutDependencies) end
---@param Index int32
---@param OutDependency FString
function UInterchangeMeshNode:GetSceneInstanceUid(Index, OutDependency) end
---@param OutMorphTargetName FString
function UInterchangeMeshNode:GetMorphTargetName(OutMorphTargetName) end
---@param Index int32
---@param OutDependency FString
function UInterchangeMeshNode:GetMorphTargetDependency(Index, OutDependency) end
---@param OutDependencies TArray<FString>
function UInterchangeMeshNode:GetMorphTargetDependencies(OutDependencies) end
function UInterchangeMeshNode:GetMorphTargetDependeciesCount() end
---@param AttributeValue int32
function UInterchangeMeshNode:GetCustomVertexCount(AttributeValue) end
---@param AttributeValue int32
function UInterchangeMeshNode:GetCustomUVCount(AttributeValue) end
---@param AttributeValue int32
function UInterchangeMeshNode:GetCustomPolygonCount(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:GetCustomHasVertexTangent(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:GetCustomHasVertexNormal(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:GetCustomHasVertexColor(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:GetCustomHasVertexBinormal(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshNode:GetCustomHasSmoothGroup(AttributeValue) end
---@param AttributeValue EInterchangeMeshCollision
function UInterchangeMeshNode:GetCustomCollisionType(AttributeValue) end
---@param AttributeValue FBox
function UInterchangeMeshNode:GetCustomBoundingBox(AttributeValue) end
---@param Index int32
---@param OutDependency FString
function UInterchangeMeshNode:GetAssemblyPartDependency(Index, OutDependency) end
function UInterchangeMeshNode:GetAssemblyPartDependenciesCount() end
---@param OutDependencies TArray<FString>
function UInterchangeMeshNode:GetAssemblyPartDependencies(OutDependencies) end
---@param DependencyUid FString
function UInterchangeMeshNode:AddAssemblyPartDependencyUid(DependencyUid) end


---@class UInterchangePhysicalCameraNode : UInterchangeBaseCameraNode
local UInterchangePhysicalCameraNode = {}

---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomSensorWidth(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomSensorVerticalOffset(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomSensorHorizontalOffset(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomSensorHeight(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomFocusDistance(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomFocalLength(AttributeValue) end
---@param AttributeValue boolean
function UInterchangePhysicalCameraNode:SetCustomEnableDepthOfField(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:SetCustomDepthOfFieldFstop(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomSensorWidth(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomSensorVerticalOffset(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomSensorHorizontalOffset(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomSensorHeight(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomFocusDistance(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomFocalLength(AttributeValue) end
---@param AttributeValue boolean
function UInterchangePhysicalCameraNode:GetCustomEnableDepthOfField(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraNode:GetCustomDepthOfFieldFstop(AttributeValue) end


---@class UInterchangePointLightNode : UInterchangeLightNode
local UInterchangePointLightNode = {}

---@param AttributeValue boolean
function UInterchangePointLightNode:SetCustomUseInverseSquaredFalloff(AttributeValue) end
---@param AttributeValue float
function UInterchangePointLightNode:SetCustomSourceRadius(AttributeValue) end
---@param AttributeValue float
function UInterchangePointLightNode:SetCustomLightFalloffExponent(AttributeValue) end
---@param AttributeValue boolean
function UInterchangePointLightNode:GetCustomUseInverseSquaredFalloff(AttributeValue) end
---@param AttributeValue float
function UInterchangePointLightNode:GetCustomSourceRadius(AttributeValue) end
---@param AttributeValue float
function UInterchangePointLightNode:GetCustomLightFalloffExponent(AttributeValue) end


---@class UInterchangeRectLightNode : UInterchangeLightNode
local UInterchangeRectLightNode = {}

---@param AttributeValue float
function UInterchangeRectLightNode:SetCustomSourceWidth(AttributeValue) end
---@param AttributeValue float
function UInterchangeRectLightNode:SetCustomSourceHeight(AttributeValue) end
---@param AttributeValue float
function UInterchangeRectLightNode:GetCustomSourceWidth(AttributeValue) end
---@param AttributeValue float
function UInterchangeRectLightNode:GetCustomSourceHeight(AttributeValue) end


---@class UInterchangeSceneComponentNode : UInterchangeBaseNode
local UInterchangeSceneComponentNode = {}

---@param AttributeValue FTransform
function UInterchangeSceneComponentNode:SetCustomLocalTransform(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSceneComponentNode:SetCustomComponentVisibility(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param SceneNodeTransform FTransform
---@param bForceRecache boolean
function UInterchangeSceneComponentNode:GetParentSceneNodeAndTransform(BaseNodeContainer, SceneNodeTransform, bForceRecache) end
---@param AttributeValue FTransform
function UInterchangeSceneComponentNode:GetCustomLocalTransform(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSceneComponentNode:GetCustomComponentVisibility(AttributeValue) end
---@param OutComponentUids TArray<FString>
function UInterchangeSceneComponentNode:GetComponentUids(OutComponentUids) end
---@param ComponentUid FString
function UInterchangeSceneComponentNode:AddComponentUid(ComponentUid) end


---@class UInterchangeSceneNode : UInterchangeBaseNode
local UInterchangeSceneNode = {}

---@param SlotName FString
---@param MaterialDependencyUid FString
function UInterchangeSceneNode:SetSlotMaterialDependencyUid(SlotName, MaterialDependencyUid) end
---@param MorphTargetName FString
---@param Weight float
function UInterchangeSceneNode:SetMorphTargetCurveWeight(MorphTargetName, Weight) end
---@param GlobalBindPoseReferenceForMeshUIDs TMap<FString, FMatrix>
function UInterchangeSceneNode:SetGlobalBindPoseReferenceForMeshUIDs(GlobalBindPoseReferenceForMeshUIDs) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param AttributeValue FTransform
---@param bResetCache boolean
function UInterchangeSceneNode:SetCustomTimeZeroLocalTransform(BaseNodeContainer, AttributeValue, bResetCache) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:SetCustomPivotNodeTransform(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param AttributeValue FTransform
function UInterchangeSceneNode:SetCustomLocalTransform(BaseNodeContainer, AttributeValue) end
---@param IsSceneRoot boolean
function UInterchangeSceneNode:SetCustomIsSceneRoot(IsSceneRoot) end
---@param bHasBindPose boolean
function UInterchangeSceneNode:SetCustomHasBindPose(bHasBindPose) end
---@param AttributeValue FMatrix
function UInterchangeSceneNode:SetCustomGlobalMatrixForT0Rebinding(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:SetCustomGeometricTransform(AttributeValue) end
---@param bInDoNotInstantiateInLevel boolean
function UInterchangeSceneNode:SetCustomDoNotInstantiateInLevel(bInDoNotInstantiateInLevel) end
---@param bInIsVisible boolean
function UInterchangeSceneNode:SetCustomComponentVisibility(bInIsVisible) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param AttributeValue FTransform
---@param bResetCache boolean
function UInterchangeSceneNode:SetCustomBindPoseLocalTransform(BaseNodeContainer, AttributeValue, bResetCache) end
---@param AttributeValue FString
function UInterchangeSceneNode:SetCustomAssetInstanceUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeSceneNode:SetCustomAnimationAssetUidToPlay(AttributeValue) end
---@param bInIsVisible boolean
function UInterchangeSceneNode:SetCustomActorVisibility(bInIsVisible) end
---@param CurveName FString
---@param AnimationCurveType EInterchangeAnimationPayLoadType
function UInterchangeSceneNode:SetAnimationCurveTypeForCurveName(CurveName, AnimationCurveType) end
---@param SpecializedType FString
function UInterchangeSceneNode:RemoveSpecializedType(SpecializedType) end
---@param SlotName FString
function UInterchangeSceneNode:RemoveSlotMaterialDependencyUid(SlotName) end
---@param SpecializedType FString
function UInterchangeSceneNode:IsSpecializedTypeContains(SpecializedType) end
---@param OutSpecializedTypes TArray<FString>
function UInterchangeSceneNode:GetSpecializedTypes(OutSpecializedTypes) end
function UInterchangeSceneNode:GetSpecializedTypeCount() end
---@param Index int32
---@param OutSpecializedType FString
function UInterchangeSceneNode:GetSpecializedType(Index, OutSpecializedType) end
---@param SlotName FString
---@param OutMaterialDependency FString
function UInterchangeSceneNode:GetSlotMaterialDependencyUid(SlotName, OutMaterialDependency) end
---@param OutMaterialDependencies TMap<FString, FString>
function UInterchangeSceneNode:GetSlotMaterialDependencies(OutMaterialDependencies) end
---@param OutMorphTargetCurveWeights TMap<FString, float>
function UInterchangeSceneNode:GetMorphTargetCurveWeights(OutMorphTargetCurveWeights) end
---@param MeshUid FString
---@param GlobalBindPoseReference FMatrix
function UInterchangeSceneNode:GetGlobalBindPoseReferenceForMeshUID(MeshUid, GlobalBindPoseReference) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:GetCustomTimeZeroLocalTransform(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param GlobalOffsetTransform FTransform
---@param AttributeValue FTransform
---@param bForceRecache boolean
function UInterchangeSceneNode:GetCustomTimeZeroGlobalTransform(BaseNodeContainer, GlobalOffsetTransform, AttributeValue, bForceRecache) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:GetCustomPivotNodeTransform(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:GetCustomLocalTransform(AttributeValue) end
---@param IsSceneRoot boolean
function UInterchangeSceneNode:GetCustomIsSceneRoot(IsSceneRoot) end
---@param bHasBindPose boolean
function UInterchangeSceneNode:GetCustomHasBindPose(bHasBindPose) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param GlobalOffsetTransform FTransform
---@param AttributeValue FTransform
function UInterchangeSceneNode:GetCustomGlobalTransform(BaseNodeContainer, GlobalOffsetTransform, AttributeValue) end
---@param AttributeValue FMatrix
function UInterchangeSceneNode:GetCustomGlobalMatrixForT0Rebinding(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:GetCustomGeometricTransform(AttributeValue) end
---@param bOutDoNotInstantiateInLevel boolean
function UInterchangeSceneNode:GetCustomDoNotInstantiateInLevel(bOutDoNotInstantiateInLevel) end
---@param bOutIsVisible boolean
function UInterchangeSceneNode:GetCustomComponentVisibility(bOutIsVisible) end
---@param AttributeValue FTransform
function UInterchangeSceneNode:GetCustomBindPoseLocalTransform(AttributeValue) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param GlobalOffsetTransform FTransform
---@param AttributeValue FTransform
---@param bForceRecache boolean
function UInterchangeSceneNode:GetCustomBindPoseGlobalTransform(BaseNodeContainer, GlobalOffsetTransform, AttributeValue, bForceRecache) end
---@param AttributeValue FString
function UInterchangeSceneNode:GetCustomAssetInstanceUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeSceneNode:GetCustomAnimationAssetUidToPlay(AttributeValue) end
---@param bOutIsVisible boolean
function UInterchangeSceneNode:GetCustomActorVisibility(bOutIsVisible) end
---@param OutComponentUids TArray<FString>
function UInterchangeSceneNode:GetComponentUids(OutComponentUids) end
---@param CurveName FString
---@param OutCurveAnimationType EInterchangeAnimationPayLoadType
function UInterchangeSceneNode:GetAnimationCurveTypeForCurveName(CurveName, OutCurveAnimationType) end
---@param SpecializedType FString
function UInterchangeSceneNode:AddSpecializedType(SpecializedType) end
---@param ComponentUid FString
function UInterchangeSceneNode:AddComponentUid(ComponentUid) end


---@class UInterchangeSceneVariantSetsNode : UInterchangeBaseNode
local UInterchangeSceneVariantSetsNode = {}

---@param VariantUid FString
function UInterchangeSceneVariantSetsNode:RemoveCustomVariantSetUid(VariantUid) end
---@param OutVariantUids TArray<FString>
function UInterchangeSceneVariantSetsNode:GetCustomVariantSetUids(OutVariantUids) end
function UInterchangeSceneVariantSetsNode:GetCustomVariantSetUidCount() end
---@param Index int32
---@param OutVariantUid FString
function UInterchangeSceneVariantSetsNode:GetCustomVariantSetUid(Index, OutVariantUid) end
---@param VariantUid FString
function UInterchangeSceneVariantSetsNode:AddCustomVariantSetUid(VariantUid) end


---@class UInterchangeShaderGraphNode : UInterchangeShaderNode
local UInterchangeShaderGraphNode = {}

---@param AttributeValue boolean
function UInterchangeShaderGraphNode:SetCustomTwoSidedTransmission(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:SetCustomTwoSided(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:SetCustomScreenSpaceReflections(AttributeValue) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeShaderGraphNode:SetCustomOpacityMaskClipValue(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:SetCustomIsAShaderFunction(AttributeValue) end
---@param AttributeValue float
function UInterchangeShaderGraphNode:SetCustomDisplacementMagnitude(AttributeValue) end
---@param AttributeValue float
function UInterchangeShaderGraphNode:SetCustomDisplacementCenterMode(AttributeValue) end
---@param AttributeValue int32
function UInterchangeShaderGraphNode:SetCustomBlendMode(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:GetCustomTwoSidedTransmission(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:GetCustomTwoSided(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:GetCustomScreenSpaceReflections(AttributeValue) end
---@param AttributeValue float
function UInterchangeShaderGraphNode:GetCustomOpacityMaskClipValue(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeShaderGraphNode:GetCustomIsAShaderFunction(AttributeValue) end
---@param AttributeValue float
function UInterchangeShaderGraphNode:GetCustomDisplacementMagnitude(AttributeValue) end
---@param AttributeValue float
function UInterchangeShaderGraphNode:GetCustomDisplacementCenterMode(AttributeValue) end
---@param AttributeValue int32
function UInterchangeShaderGraphNode:GetCustomBlendMode(AttributeValue) end


---@class UInterchangeShaderNode : UInterchangeBaseNode
local UInterchangeShaderNode = {}

---@param AttributeValue FString
function UInterchangeShaderNode:SetCustomShaderType(AttributeValue) end
---@param AttributeValue FString
function UInterchangeShaderNode:GetCustomShaderType(AttributeValue) end
---@param InputName FString
---@param AttributeValue FString
---@param bIsAParameter boolean
function UInterchangeShaderNode:AddStringInput(InputName, AttributeValue, bIsAParameter) end
---@param InputName FString
---@param AttributeValue FLinearColor
---@param bIsAParameter boolean
function UInterchangeShaderNode:AddLinearColorInput(InputName, AttributeValue, bIsAParameter) end
---@param InputName FString
---@param AttributeValue float
---@param bIsAParameter boolean
function UInterchangeShaderNode:AddFloatInput(InputName, AttributeValue, bIsAParameter) end


---@class UInterchangeShaderPortsAPI : UObject
local UInterchangeShaderPortsAPI = {}

---@param InputName FString
function UInterchangeShaderPortsAPI:MakeInputValueKey(InputName) end
---@param InputName FString
function UInterchangeShaderPortsAPI:MakeInputParameterKey(InputName) end
---@param InputKey FString
function UInterchangeShaderPortsAPI:MakeInputName(InputKey) end
---@param InputName FString
function UInterchangeShaderPortsAPI:MakeInputConnectionKey(InputName) end
---@param AttributeKey FString
function UInterchangeShaderPortsAPI:IsAParameter(AttributeKey) end
---@param AttributeKey FString
function UInterchangeShaderPortsAPI:IsAnInput(AttributeKey) end
---@param InterchangeNode UInterchangeBaseNode
---@param InInputName FName
function UInterchangeShaderPortsAPI:HasParameter(InterchangeNode, InInputName) end
---@param InterchangeNode UInterchangeBaseNode
---@param InInputName FName
function UInterchangeShaderPortsAPI:HasInput(InterchangeNode, InInputName) end
---@param InterchangeNode UInterchangeBaseNode
---@param InputName FString
---@param OutExpressionUid FString
---@param OutputName FString
function UInterchangeShaderPortsAPI:GetInputConnection(InterchangeNode, InputName, OutExpressionUid, OutputName) end
---@param InterchangeNode UInterchangeBaseNode
---@param OutInputNames TArray<FString>
function UInterchangeShaderPortsAPI:GatherInputs(InterchangeNode, OutInputNames) end
---@param InterchangeNode UInterchangeBaseNode
---@param InputName FString
---@param OutExpressionUid FString
---@param OutputName FString
function UInterchangeShaderPortsAPI:DisconnectInputFromOutputNode(InterchangeNode, InputName, OutExpressionUid, OutputName) end
---@param InterchangeNode UInterchangeBaseNode
---@param InputName FString
function UInterchangeShaderPortsAPI:DisconnectInput(InterchangeNode, InputName) end
---@param InterchangeNode UInterchangeBaseNode
---@param InputName FString
---@param ExpressionUid FString
---@param OutputName FString
function UInterchangeShaderPortsAPI:ConnectOuputToInputByName(InterchangeNode, InputName, ExpressionUid, OutputName) end
---@param InterchangeNode UInterchangeBaseNode
---@param InputName FString
---@param ExpressionUid FString
---@param OutputIndex int32
function UInterchangeShaderPortsAPI:ConnectOuputToInputByIndex(InterchangeNode, InputName, ExpressionUid, OutputIndex) end
---@param InterchangeNode UInterchangeBaseNode
---@param InputName FString
---@param ExpressionUid FString
function UInterchangeShaderPortsAPI:ConnectDefaultOuputToInput(InterchangeNode, InputName, ExpressionUid) end


---@class UInterchangeSkeletalAnimationTrackNode : UInterchangeAnimationTrackBaseNode
local UInterchangeSkeletalAnimationTrackNode = {}

---@param StopTime double
function UInterchangeSkeletalAnimationTrackNode:SetCustomSourceTimelineAnimationStopTime(StopTime) end
---@param StartTime double
function UInterchangeSkeletalAnimationTrackNode:SetCustomSourceTimelineAnimationStartTime(StartTime) end
---@param AttributeValue FString
function UInterchangeSkeletalAnimationTrackNode:SetCustomSkeletonNodeUid(AttributeValue) end
---@param StopTime double
function UInterchangeSkeletalAnimationTrackNode:SetCustomAnimationStopTime(StopTime) end
---@param StartTime double
function UInterchangeSkeletalAnimationTrackNode:SetCustomAnimationStartTime(StartTime) end
---@param SampleRate double
function UInterchangeSkeletalAnimationTrackNode:SetCustomAnimationSampleRate(SampleRate) end
---@param SceneNodeUid FString
---@param InUniqueId FString
---@param InType EInterchangeAnimationPayLoadType
function UInterchangeSkeletalAnimationTrackNode:SetAnimationPayloadKeyForSceneNodeUid(SceneNodeUid, InUniqueId, InType) end
---@param MorphTargetNodeUid FString
---@param InUniqueId FString
---@param InType EInterchangeAnimationPayLoadType
function UInterchangeSkeletalAnimationTrackNode:SetAnimationPayloadKeyForMorphTargetNodeUid(MorphTargetNodeUid, InUniqueId, InType) end
---@param SceneNodeUid FString
function UInterchangeSkeletalAnimationTrackNode:IsNodeAnimatedWithBakedCurve(SceneNodeUid) end
---@param OutSceneNodeAnimationPayloadKeyUids TMap<FString, FString>
---@param OutSceneNodeAnimationPayloadKeyTypes TMap<FString, uint8>
function UInterchangeSkeletalAnimationTrackNode:GetSceneNodeAnimationPayloadKeys(OutSceneNodeAnimationPayloadKeyUids, OutSceneNodeAnimationPayloadKeyTypes) end
---@param OutMorphTargetNodeAnimationPayloadKeyUids TMap<FString, FString>
---@param OutMorphTargetNodeAnimationPayloadKeyTypes TMap<FString, uint8>
function UInterchangeSkeletalAnimationTrackNode:GetMorphTargetNodeAnimationPayloadKeys(OutMorphTargetNodeAnimationPayloadKeyUids, OutMorphTargetNodeAnimationPayloadKeyTypes) end
---@param StopTime double
function UInterchangeSkeletalAnimationTrackNode:GetCustomSourceTimelineAnimationStopTime(StopTime) end
---@param StartTime double
function UInterchangeSkeletalAnimationTrackNode:GetCustomSourceTimelineAnimationStartTime(StartTime) end
---@param AttributeValue FString
function UInterchangeSkeletalAnimationTrackNode:GetCustomSkeletonNodeUid(AttributeValue) end
---@param StopTime double
function UInterchangeSkeletalAnimationTrackNode:GetCustomAnimationStopTime(StopTime) end
---@param StartTime double
function UInterchangeSkeletalAnimationTrackNode:GetCustomAnimationStartTime(StartTime) end
---@param SampleRate double
function UInterchangeSkeletalAnimationTrackNode:GetCustomAnimationSampleRate(SampleRate) end


---@class UInterchangeSkyLightNode : UInterchangeBaseLightNode
local UInterchangeSkyLightNode = {}

---@param SourceType EInterchangeSkyLightSourceType
function UInterchangeSkyLightNode:SetCustomSourceType(SourceType) end
---@param TextureCubeNodeUid FString
function UInterchangeSkyLightNode:SetCustomCubemapDependency(TextureCubeNodeUid) end
---@param SourceType EInterchangeSkyLightSourceType
function UInterchangeSkyLightNode:GetCustomSourceType(SourceType) end
---@param TextureCubeNodeUid FString
function UInterchangeSkyLightNode:GetCustomCubemapDependency(TextureCubeNodeUid) end


---@class UInterchangeSpecularProfileNode : UInterchangeBaseNode
local UInterchangeSpecularProfileNode = {}

---@param TextureUid FString
function UInterchangeSpecularProfileNode:SetCustomTexture(TextureUid) end
---@param Format uint8
function UInterchangeSpecularProfileNode:SetCustomFormat(Format) end
---@param TextureUid FString
function UInterchangeSpecularProfileNode:GetCustomTexture(TextureUid) end
---@param Format uint8
function UInterchangeSpecularProfileNode:GetCustomFormat(Format) end


---@class UInterchangeSpotLightNode : UInterchangePointLightNode
local UInterchangeSpotLightNode = {}

---@param AttributeValue float
function UInterchangeSpotLightNode:SetCustomOuterConeAngle(AttributeValue) end
---@param AttributeValue float
function UInterchangeSpotLightNode:SetCustomInnerConeAngle(AttributeValue) end
---@param AttributeValue float
function UInterchangeSpotLightNode:GetCustomOuterConeAngle(AttributeValue) end
---@param AttributeValue float
function UInterchangeSpotLightNode:GetCustomInnerConeAngle(AttributeValue) end


---@class UInterchangeStandardCameraNode : UInterchangeBaseCameraNode
local UInterchangeStandardCameraNode = {}

---@param AttributeValue float
function UInterchangeStandardCameraNode:SetCustomWidth(AttributeValue) end
---@param AttributeValue EInterchangeCameraProjectionType
function UInterchangeStandardCameraNode:SetCustomProjectionMode(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:SetCustomFieldOfView(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:SetCustomFarClipPlane(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:SetCustomAspectRatio(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:GetCustomWidth(AttributeValue) end
---@param AttributeValue EInterchangeCameraProjectionType
function UInterchangeStandardCameraNode:GetCustomProjectionMode(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:GetCustomFieldOfView(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:GetCustomFarClipPlane(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraNode:GetCustomAspectRatio(AttributeValue) end


---@class UInterchangeTexture2DArrayNode : UInterchangeTextureNode
local UInterchangeTexture2DArrayNode = {}


---@class UInterchangeTexture2DNode : UInterchangeTextureNode
local UInterchangeTexture2DNode = {}

---@param AttributeValue boolean
function UInterchangeTexture2DNode:SetForceLongLatCubemap(AttributeValue) end
---@param AttributeValue EInterchangeTextureWrapMode
function UInterchangeTexture2DNode:SetCustomWrapV(AttributeValue) end
---@param AttributeValue EInterchangeTextureWrapMode
function UInterchangeTexture2DNode:SetCustomWrapU(AttributeValue) end
function UInterchangeTexture2DNode:GetSourceBlocks() end
---@param AttributeValue boolean
function UInterchangeTexture2DNode:GetForceLongLatCubemap(AttributeValue) end
---@param AttributeValue EInterchangeTextureWrapMode
function UInterchangeTexture2DNode:GetCustomWrapV(AttributeValue) end
---@param AttributeValue EInterchangeTextureWrapMode
function UInterchangeTexture2DNode:GetCustomWrapU(AttributeValue) end


---@class UInterchangeTextureBlurNode : UInterchangeTexture2DNode
local UInterchangeTextureBlurNode = {}


---@class UInterchangeTextureCubeArrayNode : UInterchangeTextureNode
local UInterchangeTextureCubeArrayNode = {}


---@class UInterchangeTextureCubeNode : UInterchangeTextureNode
local UInterchangeTextureCubeNode = {}


---@class UInterchangeTextureLightProfileNode : UInterchangeTextureNode
local UInterchangeTextureLightProfileNode = {}


---@class UInterchangeTextureNode : UInterchangeBaseNode
local UInterchangeTextureNode = {}

---@param PayloadKey FString
function UInterchangeTextureNode:SetPayLoadKey(PayloadKey) end
---@param AttributeValue boolean
function UInterchangeTextureNode:SetCustomSRGB(AttributeValue) end
---@param AttributeValue EInterchangeTextureFilterMode
function UInterchangeTextureNode:SetCustomFilter(AttributeValue) end
---@param AttributeValue EInterchangeTextureColorSpace
function UInterchangeTextureNode:SetCustomColorSpace(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureNode:SetCustombFlipGreenChannel(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureNode:GetCustomSRGB(AttributeValue) end
---@param AttributeValue EInterchangeTextureFilterMode
function UInterchangeTextureNode:GetCustomFilter(AttributeValue) end
---@param AttributeValue EInterchangeTextureColorSpace
function UInterchangeTextureNode:GetCustomColorSpace(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureNode:GetCustombFlipGreenChannel(AttributeValue) end


---@class UInterchangeTransformAnimationTrackNode : UInterchangeAnimationTrackNode
local UInterchangeTransformAnimationTrackNode = {}

---@param AttributeValue int32
function UInterchangeTransformAnimationTrackNode:SetCustomUsedChannels(AttributeValue) end
---@param AttributeValue int32
function UInterchangeTransformAnimationTrackNode:GetCustomUsedChannels(AttributeValue) end


---@class UInterchangeVariantSetNode : UInterchangeBaseNode
local UInterchangeVariantSetNode = {}

---@param PayloadKey FString
function UInterchangeVariantSetNode:SetCustomVariantsPayloadKey(PayloadKey) end
---@param AttributeValue FString
function UInterchangeVariantSetNode:SetCustomDisplayText(AttributeValue) end
---@param DependencyUid FString
function UInterchangeVariantSetNode:RemoveCustomDependencyUid(DependencyUid) end
---@param PayloadKey FString
function UInterchangeVariantSetNode:GetCustomVariantsPayloadKey(PayloadKey) end
---@param AttributeValue FString
function UInterchangeVariantSetNode:GetCustomDisplayText(AttributeValue) end
---@param OutDependencyUids TArray<FString>
function UInterchangeVariantSetNode:GetCustomDependencyUids(OutDependencyUids) end
function UInterchangeVariantSetNode:GetCustomDependencyUidCount() end
---@param Index int32
---@param OutDependencyUid FString
function UInterchangeVariantSetNode:GetCustomDependencyUid(Index, OutDependencyUid) end
---@param DependencyUid FString
function UInterchangeVariantSetNode:AddCustomDependencyUid(DependencyUid) end


---@class UInterchangeVolumeGridNode : UInterchangeBaseNode
local UInterchangeVolumeGridNode = {}

---@param NumComponents int32
function UInterchangeVolumeGridNode:SetCustomNumComponents(NumComponents) end
---@param AttributeValue FTransform
function UInterchangeVolumeGridNode:SetCustomGridTransform(AttributeValue) end
---@param AttributeValue FIntVector
function UInterchangeVolumeGridNode:SetCustomGridActiveDimensions(AttributeValue) end
---@param AttributeValue FIntVector
function UInterchangeVolumeGridNode:SetCustomGridActiveAABBMin(AttributeValue) end
---@param AttributeValue FIntVector
function UInterchangeVolumeGridNode:SetCustomGridActiveAABBMax(AttributeValue) end
---@param AttributeValue EVolumeGridElementType
function UInterchangeVolumeGridNode:SetCustomElementType(AttributeValue) end
---@param NumComponents int32
function UInterchangeVolumeGridNode:GetCustomNumComponents(NumComponents) end
---@param AttributeValue FTransform
function UInterchangeVolumeGridNode:GetCustomGridTransform(AttributeValue) end
---@param AttributeValue FIntVector
function UInterchangeVolumeGridNode:GetCustomGridActiveDimensions(AttributeValue) end
---@param AttributeValue FIntVector
function UInterchangeVolumeGridNode:GetCustomGridActiveAABBMin(AttributeValue) end
---@param AttributeValue FIntVector
function UInterchangeVolumeGridNode:GetCustomGridActiveAABBMax(AttributeValue) end
---@param AttributeValue EVolumeGridElementType
function UInterchangeVolumeGridNode:GetCustomElementType(AttributeValue) end


---@class UInterchangeVolumeNode : UInterchangeBaseNode
local UInterchangeVolumeNode = {}

---@param AttributeValue FString
function UInterchangeVolumeNode:SetCustomFileName(AttributeValue) end
---@param AttributeValue FString
function UInterchangeVolumeNode:SetCustomAnimationID(AttributeValue) end
---@param DependencyUid FString
function UInterchangeVolumeNode:RemoveCustomGridDependency(DependencyUid) end
---@param Index int32
function UInterchangeVolumeNode:RemoveCustomFrameIndexInAnimation(Index) end
---@param Index int32
---@param OutDependency FString
function UInterchangeVolumeNode:GetCustomGridDependency(Index, OutDependency) end
function UInterchangeVolumeNode:GetCustomGridDependeciesCount() end
---@param OutDependencies TArray<FString>
function UInterchangeVolumeNode:GetCustomGridDependecies(OutDependencies) end
---@param OutAnimationIndices TArray<int32>
function UInterchangeVolumeNode:GetCustomFrameIndicesInAnimation(OutAnimationIndices) end
---@param IndexIndex int32
---@param OutIndex int32
function UInterchangeVolumeNode:GetCustomFrameIndexInAnimation(IndexIndex, OutIndex) end
---@param AttributeValue FString
function UInterchangeVolumeNode:GetCustomFileName(AttributeValue) end
---@param AttributeValue FString
function UInterchangeVolumeNode:GetCustomAnimationID(AttributeValue) end
---@param DependencyUid FString
function UInterchangeVolumeNode:AddCustomGridDependency(DependencyUid) end
---@param Index int32
function UInterchangeVolumeNode:AddCustomFrameIndexInAnimation(Index) end


---@class UInterchangeVolumeTextureNode : UInterchangeTextureNode
local UInterchangeVolumeTextureNode = {}


