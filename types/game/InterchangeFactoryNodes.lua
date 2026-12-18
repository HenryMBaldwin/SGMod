---@meta

---@class UInterchangeActorFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeActorFactoryNode = {}

---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeActorFactoryNode:SetCustomMobility(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FTransform
---@param bAddApplyDelegate boolean
function UInterchangeActorFactoryNode:SetCustomLocalTransform(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FTransform
---@param bAddApplyDelegate boolean
function UInterchangeActorFactoryNode:SetCustomGlobalTransform(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeActorFactoryNode:SetCustomComponentVisibility(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeActorFactoryNode:SetCustomActorVisibility(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FString
function UInterchangeActorFactoryNode:SetCustomActorClassName(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeActorFactoryNode:GetCustomMobility(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeActorFactoryNode:GetCustomLocalTransform(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeActorFactoryNode:GetCustomGlobalTransform(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeActorFactoryNode:GetCustomComponentVisibility(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeActorFactoryNode:GetCustomActorVisibility(AttributeValue) end
---@param AttributeValue FString
function UInterchangeActorFactoryNode:GetCustomActorClassName(AttributeValue) end
---@param OutComponentUids TArray<FString>
function UInterchangeActorFactoryNode:GetComponentUids(OutComponentUids) end
---@param ComponentUid FString
function UInterchangeActorFactoryNode:AddComponentUid(ComponentUid) end


---@class UInterchangeAnimSequenceFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeAnimSequenceFactoryNode = {}

---@param AttributeValue FSoftObjectPath
function UInterchangeAnimSequenceFactoryNode:SetCustomSkeletonSoftObjectPath(AttributeValue) end
---@param AttributeValue FString
function UInterchangeAnimSequenceFactoryNode:SetCustomSkeletonFactoryNodeUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomRemoveCurveRedundantKeys(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomMaterialDriveParameterOnCustomAttribute(AttributeValue) end
---@param AttributeValue double
function UInterchangeAnimSequenceFactoryNode:SetCustomImportBoneTracksSampleRate(AttributeValue) end
---@param AttributeValue double
function UInterchangeAnimSequenceFactoryNode:SetCustomImportBoneTracksRangeStop(AttributeValue) end
---@param AttributeValue double
function UInterchangeAnimSequenceFactoryNode:SetCustomImportBoneTracksRangeStart(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomImportBoneTracks(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomImportAttributeCurves(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomDoNotImportCurveWithZero(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomDeleteExistingNonCurveCustomAttributes(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomDeleteExistingMorphTargetCurves(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomDeleteExistingCustomAttributeCurves(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:SetCustomAddCurveMetadataToSkeleton(AttributeValue) end
---@param SceneNodeAnimationPayloadKeyUids TMap<FString, FString>
---@param SceneNodeAnimationPayloadKeyTypes TMap<FString, uint8>
function UInterchangeAnimSequenceFactoryNode:SetAnimationPayloadKeysForSceneNodeUids(SceneNodeAnimationPayloadKeyUids, SceneNodeAnimationPayloadKeyTypes) end
---@param MorphTargetAnimationPayloadKeyUids TMap<FString, FString>
---@param MorphTargetAnimationPayloadKeyTypes TMap<FString, uint8>
function UInterchangeAnimSequenceFactoryNode:SetAnimationPayloadKeysForMorphTargetNodeUids(MorphTargetAnimationPayloadKeyUids, MorphTargetAnimationPayloadKeyTypes) end
---@param MaterialCurveSuffixe FString
function UInterchangeAnimSequenceFactoryNode:SetAnimatedMaterialCurveSuffixe(MaterialCurveSuffixe) end
---@param AttributeStepCurveName FString
function UInterchangeAnimSequenceFactoryNode:SetAnimatedAttributeStepCurveName(AttributeStepCurveName) end
---@param AttributeCurveName FString
function UInterchangeAnimSequenceFactoryNode:SetAnimatedAttributeCurveName(AttributeCurveName) end
---@param MaterialCurveSuffixe FString
function UInterchangeAnimSequenceFactoryNode:RemoveAnimatedMaterialCurveSuffixe(MaterialCurveSuffixe) end
---@param AttributeStepCurveName FString
function UInterchangeAnimSequenceFactoryNode:RemoveAnimatedAttributeStepCurveName(AttributeStepCurveName) end
---@param AttributeCurveName FString
function UInterchangeAnimSequenceFactoryNode:RemoveAnimatedAttributeCurveName(AttributeCurveName) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeAnimSequenceFactoryNode:InitializeAnimSequenceNode(UniqueID, DisplayLabel, NodeContainer) end
---@param OutSceneNodeAnimationPayloadKeys TMap<FString, FInterchangeAnimationPayLoadKey>
function UInterchangeAnimSequenceFactoryNode:GetSceneNodeAnimationPayloadKeys(OutSceneNodeAnimationPayloadKeys) end
---@param OutMorphTargetNodeAnimationPayloads TMap<FString, FInterchangeAnimationPayLoadKey>
function UInterchangeAnimSequenceFactoryNode:GetMorphTargetNodeAnimationPayloadKeys(OutMorphTargetNodeAnimationPayloads) end
---@param AttributeValue FSoftObjectPath
function UInterchangeAnimSequenceFactoryNode:GetCustomSkeletonSoftObjectPath(AttributeValue) end
---@param AttributeValue FString
function UInterchangeAnimSequenceFactoryNode:GetCustomSkeletonFactoryNodeUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomRemoveCurveRedundantKeys(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomMaterialDriveParameterOnCustomAttribute(AttributeValue) end
---@param AttributeValue double
function UInterchangeAnimSequenceFactoryNode:GetCustomImportBoneTracksSampleRate(AttributeValue) end
---@param AttributeValue double
function UInterchangeAnimSequenceFactoryNode:GetCustomImportBoneTracksRangeStop(AttributeValue) end
---@param AttributeValue double
function UInterchangeAnimSequenceFactoryNode:GetCustomImportBoneTracksRangeStart(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomImportBoneTracks(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomImportAttributeCurves(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomDoNotImportCurveWithZero(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomDeleteExistingNonCurveCustomAttributes(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomDeleteExistingMorphTargetCurves(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomDeleteExistingCustomAttributeCurves(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeAnimSequenceFactoryNode:GetCustomAddCurveMetadataToSkeleton(AttributeValue) end
function UInterchangeAnimSequenceFactoryNode:GetAnimatedMaterialCurveSuffixesCount() end
---@param OutMaterialCurveSuffixes TArray<FString>
function UInterchangeAnimSequenceFactoryNode:GetAnimatedMaterialCurveSuffixes(OutMaterialCurveSuffixes) end
---@param Index int32
---@param OutMaterialCurveSuffixe FString
function UInterchangeAnimSequenceFactoryNode:GetAnimatedMaterialCurveSuffixe(Index, OutMaterialCurveSuffixe) end
function UInterchangeAnimSequenceFactoryNode:GetAnimatedAttributeStepCurveNamesCount() end
---@param OutAttributeStepCurveNames TArray<FString>
function UInterchangeAnimSequenceFactoryNode:GetAnimatedAttributeStepCurveNames(OutAttributeStepCurveNames) end
---@param Index int32
---@param OutAttributeStepCurveName FString
function UInterchangeAnimSequenceFactoryNode:GetAnimatedAttributeStepCurveName(Index, OutAttributeStepCurveName) end
function UInterchangeAnimSequenceFactoryNode:GetAnimatedAttributeCurveNamesCount() end
---@param OutAttributeCurveNames TArray<FString>
function UInterchangeAnimSequenceFactoryNode:GetAnimatedAttributeCurveNames(OutAttributeCurveNames) end
---@param Index int32
---@param OutAttributeCurveName FString
function UInterchangeAnimSequenceFactoryNode:GetAnimatedAttributeCurveName(Index, OutAttributeCurveName) end


---@class UInterchangeAudioSoundWaveFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeAudioSoundWaveFactoryNode = {}


---@class UInterchangeBaseCameraFactoryNode : UInterchangeActorFactoryNode
local UInterchangeBaseCameraFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseCameraFactoryNode:SetCustomNearClipPlane(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseCameraFactoryNode:SetCustomExposureShutterSpeed(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseCameraFactoryNode:SetCustomExposureISO(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseCameraFactoryNode:SetCustomExposureFstop(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseCameraFactoryNode:SetCustomExposureCompensation(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue EInterchangeAutoExposureMethod
---@param bAddApplyDelegate boolean
function UInterchangeBaseCameraFactoryNode:SetCustomAutoExposureMethod(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeBaseCameraFactoryNode:GetCustomNearClipPlane(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraFactoryNode:GetCustomExposureShutterSpeed(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraFactoryNode:GetCustomExposureISO(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraFactoryNode:GetCustomExposureFstop(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseCameraFactoryNode:GetCustomExposureCompensation(AttributeValue) end
---@param AttributeValue EInterchangeAutoExposureMethod
function UInterchangeBaseCameraFactoryNode:GetCustomAutoExposureMethod(AttributeValue) end


---@class UInterchangeBaseLightFactoryNode : UInterchangeActorFactoryNode
local UInterchangeBaseLightFactoryNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeBaseLightFactoryNode:SetCustomUseTemperature(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseLightFactoryNode:SetCustomTemperature(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FColor
---@param bAddApplyDelegate boolean
function UInterchangeBaseLightFactoryNode:SetCustomLightColor(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeBaseLightFactoryNode:SetCustomIntensity(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeBaseLightFactoryNode:GetCustomUseTemperature(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseLightFactoryNode:GetCustomTemperature(AttributeValue) end
---@param AttributeValue FColor
function UInterchangeBaseLightFactoryNode:GetCustomLightColor(AttributeValue) end
---@param AttributeValue float
function UInterchangeBaseLightFactoryNode:GetCustomIntensity(AttributeValue) end


---@class UInterchangeBaseMaterialFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeBaseMaterialFactoryNode = {}

---@param AttributeValue boolean
function UInterchangeBaseMaterialFactoryNode:SetCustomIsMaterialImportEnabled(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeBaseMaterialFactoryNode:GetCustomIsMaterialImportEnabled(AttributeValue) end


---@class UInterchangeCommonPipelineDataFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeCommonPipelineDataFactoryNode = {}

---@param NodeContainer UInterchangeBaseNodeContainer
---@param AttributeValue FTransform
function UInterchangeCommonPipelineDataFactoryNode:SetCustomGlobalOffsetTransform(NodeContainer, AttributeValue) end
---@param AttributeValue boolean
function UInterchangeCommonPipelineDataFactoryNode:SetBakePivotMeshes(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeCommonPipelineDataFactoryNode:SetBakeMeshes(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeCommonPipelineDataFactoryNode:GetCustomGlobalOffsetTransform(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeCommonPipelineDataFactoryNode:GetBakePivotMeshes(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeCommonPipelineDataFactoryNode:GetBakeMeshes(AttributeValue) end


---@class UInterchangeDecalActorFactoryNode : UInterchangeActorFactoryNode
local UInterchangeDecalActorFactoryNode = {}

---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeDecalActorFactoryNode:SetCustomSortOrder(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FVector
---@param bAddApplyDelegate boolean
function UInterchangeDecalActorFactoryNode:SetCustomDecalSize(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FString
function UInterchangeDecalActorFactoryNode:SetCustomDecalMaterialPathName(AttributeValue) end
---@param AttributeValue int32
function UInterchangeDecalActorFactoryNode:GetCustomSortOrder(AttributeValue) end
---@param AttributeValue FVector
function UInterchangeDecalActorFactoryNode:GetCustomDecalSize(AttributeValue) end
---@param AttributeValue FString
function UInterchangeDecalActorFactoryNode:GetCustomDecalMaterialPathName(AttributeValue) end


---@class UInterchangeDecalMaterialFactoryNode : UInterchangeBaseMaterialFactoryNode
local UInterchangeDecalMaterialFactoryNode = {}

---@param AttributeValue FString
function UInterchangeDecalMaterialFactoryNode:SetCustomNormalTexturePath(AttributeValue) end
---@param AttributeValue FString
function UInterchangeDecalMaterialFactoryNode:SetCustomDiffuseTexturePath(AttributeValue) end
---@param AttributeValue FString
function UInterchangeDecalMaterialFactoryNode:GetCustomNormalTexturePath(AttributeValue) end
---@param AttributeValue FString
function UInterchangeDecalMaterialFactoryNode:GetCustomDiffuseTexturePath(AttributeValue) end


---@class UInterchangeDirectionalLightFactoryNode : UInterchangeBaseLightFactoryNode
local UInterchangeDirectionalLightFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeDirectionalLightFactoryNode:SetCustomLightSourceAngle(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeDirectionalLightFactoryNode:GetCustomLightSourceAngle(AttributeValue) end


---@class UInterchangeGeometryCacheFactoryNode : UInterchangeMeshFactoryNode
local UInterchangeGeometryCacheFactoryNode = {}

---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:SetCustomStoreImportedVertexNumbers(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheFactoryNode:SetCustomStartFrame(AttributeValue) end
---@param AttributeValue float
function UInterchangeGeometryCacheFactoryNode:SetCustomPositionPrecision(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:SetCustomOptimizeIndexBuffers(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheFactoryNode:SetCustomNumBitsForUVs(AttributeValue) end
---@param AttributeValue EInterchangeMotionVectorsHandling
function UInterchangeGeometryCacheFactoryNode:SetCustomMotionVectorsImport(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:SetCustomFlattenTracks(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheFactoryNode:SetCustomEndFrame(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:SetCustomApplyConstantTopologyOptimization(AttributeValue) end
---@param SceneNodeUid FString
---@param InUniqueId FString
function UInterchangeGeometryCacheFactoryNode:SetAnimationPayloadKeyForSceneNodeUid(SceneNodeUid, InUniqueId) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param InAssetClass FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeGeometryCacheFactoryNode:InitializeGeometryCacheNode(UniqueID, DisplayLabel, InAssetClass, NodeContainer) end
---@param OutSceneNodeAnimationPayloadKeyUids TMap<FString, FString>
function UInterchangeGeometryCacheFactoryNode:GetSceneNodeAnimationPayloadKeys(OutSceneNodeAnimationPayloadKeyUids) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:GetCustomStoreImportedVertexNumbers(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheFactoryNode:GetCustomStartFrame(AttributeValue) end
---@param AttributeValue float
function UInterchangeGeometryCacheFactoryNode:GetCustomPositionPrecision(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:GetCustomOptimizeIndexBuffers(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheFactoryNode:GetCustomNumBitsForUVs(AttributeValue) end
---@param AttributeValue EInterchangeMotionVectorsHandling
function UInterchangeGeometryCacheFactoryNode:GetCustomMotionVectorsImport(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:GetCustomFlattenTracks(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGeometryCacheFactoryNode:GetCustomEndFrame(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeGeometryCacheFactoryNode:GetCustomApplyConstantTopologyOptimization(AttributeValue) end


---@class UInterchangeGroomBindingFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeGroomBindingFactoryNode = {}

---@param AttributeValue int32
function UInterchangeGroomBindingFactoryNode:SetNumInterpolationPoints(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomBindingFactoryNode:GetNumInterpolationPoints(AttributeValue) end


---@class UInterchangeGroomCacheFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeGroomCacheFactoryNode = {}

---@param AttributeValue int32
function UInterchangeGroomCacheFactoryNode:SetCustomStartFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomCacheFactoryNode:SetCustomNumFrames(AttributeValue) end
---@param AttributeValue EInterchangeGroomCacheImportType
function UInterchangeGroomCacheFactoryNode:SetCustomGroomCacheImportType(AttributeValue) end
---@param AttributeValue EInterchangeGroomCacheAttributes
function UInterchangeGroomCacheFactoryNode:SetCustomGroomCacheAttributes(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeGroomCacheFactoryNode:SetCustomGroomAssetPath(AttributeValue) end
---@param AttributeValue double
function UInterchangeGroomCacheFactoryNode:SetCustomFrameRate(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomCacheFactoryNode:SetCustomEndFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomCacheFactoryNode:GetCustomStartFrame(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomCacheFactoryNode:GetCustomNumFrames(AttributeValue) end
---@param AttributeValue EInterchangeGroomCacheImportType
function UInterchangeGroomCacheFactoryNode:GetCustomGroomCacheImportType(AttributeValue) end
---@param AttributeValue EInterchangeGroomCacheAttributes
function UInterchangeGroomCacheFactoryNode:GetCustomGroomCacheAttributes(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeGroomCacheFactoryNode:GetCustomGroomAssetPath(AttributeValue) end
---@param AttributeValue double
function UInterchangeGroomCacheFactoryNode:GetCustomFrameRate(AttributeValue) end
---@param AttributeValue int32
function UInterchangeGroomCacheFactoryNode:GetCustomEndFrame(AttributeValue) end


---@class UInterchangeGroomComponentFactoryNode : UInterchangeSceneComponentFactoryNode
local UInterchangeGroomComponentFactoryNode = {}

---@param AttributeValue FString
function UInterchangeGroomComponentFactoryNode:SetGroomDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomComponentFactoryNode:SetGroomBindingDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomComponentFactoryNode:GetGroomDependencyUid(AttributeValue) end
---@param AttributeValue FString
function UInterchangeGroomComponentFactoryNode:GetGroomBindingDependencyUid(AttributeValue) end


---@class UInterchangeGroomFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeGroomFactoryNode = {}

---@param AttributeValue FHairGroupsInterpolation
function UInterchangeGroomFactoryNode:SetCustomGroupInterpolationSettings(AttributeValue) end
---@param AttributeValue FHairGroupsInterpolation
function UInterchangeGroomFactoryNode:GetCustomGroupInterpolationSettings(AttributeValue) end


---@class UInterchangeHeterogeneousVolumeActorFactoryNode : UInterchangeActorFactoryNode
local UInterchangeHeterogeneousVolumeActorFactoryNode = {}

---@param MaterialFactoryNodeUid FString
function UInterchangeHeterogeneousVolumeActorFactoryNode:SetCustomVolumetricMaterialUid(MaterialFactoryNodeUid) end
---@param MaterialFactoryNodeUid FString
function UInterchangeHeterogeneousVolumeActorFactoryNode:GetCustomVolumetricMaterialUid(MaterialFactoryNodeUid) end


---@class UInterchangeInstancedStaticMeshComponentFactoryNode : UInterchangeSceneComponentFactoryNode
local UInterchangeInstancedStaticMeshComponentFactoryNode = {}

---@param AttributeValue FString
function UInterchangeInstancedStaticMeshComponentFactoryNode:SetCustomInstancedAssetUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeInstancedStaticMeshComponentFactoryNode:SetCustomHierarchicalISM(AttributeValue) end
---@param OutInstanceTransforms TArray<FTransform>
function UInterchangeInstancedStaticMeshComponentFactoryNode:GetInstanceTransforms(OutInstanceTransforms) end
---@param AttributeValue FString
function UInterchangeInstancedStaticMeshComponentFactoryNode:GetCustomInstancedAssetUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeInstancedStaticMeshComponentFactoryNode:GetCustomHierarchicalISM(AttributeValue) end
---@param InInstanceTransforms TArray<FTransform>
function UInterchangeInstancedStaticMeshComponentFactoryNode:AddInstanceTransforms(InInstanceTransforms) end
---@param InstanceTransform FTransform
function UInterchangeInstancedStaticMeshComponentFactoryNode:AddInstanceTransform(InstanceTransform) end


---@class UInterchangeLevelFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeLevelFactoryNode = {}

---@param AttributeValue boolean
function UInterchangeLevelFactoryNode:SetCustomShouldCreateLevel(AttributeValue) end
---@param AttributeValue FString
function UInterchangeLevelFactoryNode:SetCustomSceneImportAssetFactoryNodeUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeLevelFactoryNode:SetCustomCreateWorldPartitionLevel(AttributeValue) end
---@param ActorFactoryNodeUid FString
function UInterchangeLevelFactoryNode:RemoveCustomActorFactoryNodeUid(ActorFactoryNodeUid) end
---@param AttributeValue boolean
function UInterchangeLevelFactoryNode:GetCustomShouldCreateLevel(AttributeValue) end
---@param AttributeValue FString
function UInterchangeLevelFactoryNode:GetCustomSceneImportAssetFactoryNodeUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeLevelFactoryNode:GetCustomCreateWorldPartitionLevel(AttributeValue) end
---@param OutActorFactoryNodeUids TArray<FString>
function UInterchangeLevelFactoryNode:GetCustomActorFactoryNodeUids(OutActorFactoryNodeUids) end
function UInterchangeLevelFactoryNode:GetCustomActorFactoryNodeUidCount() end
---@param Index int32
---@param OutActorFactoryNodeUid FString
function UInterchangeLevelFactoryNode:GetCustomActorFactoryNodeUid(Index, OutActorFactoryNodeUid) end
---@param ActorFactoryNodeUid FString
function UInterchangeLevelFactoryNode:AddCustomActorFactoryNodeUid(ActorFactoryNodeUid) end


---@class UInterchangeLevelInstanceActorFactoryNode : UInterchangeActorFactoryNode
local UInterchangeLevelInstanceActorFactoryNode = {}

---@param AttributeValue FString
function UInterchangeLevelInstanceActorFactoryNode:SetCustomLevelReference(AttributeValue) end
---@param AttributeValue FString
function UInterchangeLevelInstanceActorFactoryNode:GetCustomLevelReference(AttributeValue) end


---@class UInterchangeLevelSequenceFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeLevelSequenceFactoryNode = {}

---@param AttributeValue float
function UInterchangeLevelSequenceFactoryNode:SetCustomFrameRate(AttributeValue) end
---@param AnimationTrackUid FString
function UInterchangeLevelSequenceFactoryNode:RemoveCustomAnimationTrackUid(AnimationTrackUid) end
---@param AttributeValue float
function UInterchangeLevelSequenceFactoryNode:GetCustomFrameRate(AttributeValue) end
---@param OutAnimationTrackUids TArray<FString>
function UInterchangeLevelSequenceFactoryNode:GetCustomAnimationTrackUids(OutAnimationTrackUids) end
function UInterchangeLevelSequenceFactoryNode:GetCustomAnimationTrackUidCount() end
---@param Index int32
---@param OutAnimationTrackUid FString
function UInterchangeLevelSequenceFactoryNode:GetCustomAnimationTrackUid(Index, OutAnimationTrackUid) end
---@param AnimationTrackUid FString
function UInterchangeLevelSequenceFactoryNode:AddCustomAnimationTrackUid(AnimationTrackUid) end


---@class UInterchangeLightFactoryNode : UInterchangeBaseLightFactoryNode
local UInterchangeLightFactoryNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeLightFactoryNode:SetCustomUseIESBrightness(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FRotator
---@param bAddApplyDelegate boolean
function UInterchangeLightFactoryNode:SetCustomRotation(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue ELightUnits
---@param bAddApplyDelegate boolean
function UInterchangeLightFactoryNode:SetCustomIntensityUnits(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FString
function UInterchangeLightFactoryNode:SetCustomIESTexture(AttributeValue) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeLightFactoryNode:SetCustomIESBrightnessScale(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeLightFactoryNode:SetCustomAttenuationRadius(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeLightFactoryNode:GetCustomUseIESBrightness(AttributeValue) end
---@param AttributeValue FRotator
function UInterchangeLightFactoryNode:GetCustomRotation(AttributeValue) end
---@param AttributeValue ELightUnits
function UInterchangeLightFactoryNode:GetCustomIntensityUnits(AttributeValue) end
---@param AttributeValue FString
function UInterchangeLightFactoryNode:GetCustomIESTexture(AttributeValue) end
---@param AttributeValue float
function UInterchangeLightFactoryNode:GetCustomIESBrightnessScale(AttributeValue) end
---@param AttributeValue float
function UInterchangeLightFactoryNode:GetCustomAttenuationRadius(AttributeValue) end


---@class UInterchangeMaterialExpressionFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeMaterialExpressionFactoryNode = {}

---@param AttributeValue FString
function UInterchangeMaterialExpressionFactoryNode:SetCustomExpressionClassName(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialExpressionFactoryNode:GetCustomExpressionClassName(AttributeValue) end


---@class UInterchangeMaterialFactoryNode : UInterchangeBaseMaterialFactoryNode
local UInterchangeMaterialFactoryNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMaterialFactoryNode:SetCustomTwoSided(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue ETranslucencyLightingMode
---@param bAddApplyDelegate boolean
function UInterchangeMaterialFactoryNode:SetCustomTranslucencyLightingMode(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue EMaterialShadingModel
---@param bAddApplyDelegate boolean
function UInterchangeMaterialFactoryNode:SetCustomShadingModel(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeMaterialFactoryNode:SetCustomScreenSpaceReflections(AttributeValue) end
---@param AttributeValue ERefractionMode
---@param bAddApplyDelegate boolean
function UInterchangeMaterialFactoryNode:SetCustomRefractionMethod(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeMaterialFactoryNode:SetCustomOpacityMaskClipValue(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeMaterialFactoryNode:SetCustomDisplacementMagnitude(AttributeValue) end
---@param AttributeValue float
function UInterchangeMaterialFactoryNode:SetCustomDisplacementCenter(AttributeValue) end
---@param AttributeValue EBlendMode
---@param bAddApplyDelegate boolean
function UInterchangeMaterialFactoryNode:SetCustomBlendMode(AttributeValue, bAddApplyDelegate) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetTransmissionColorConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetTangentConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetSurfaceCoverageConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetSubsurfaceConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetSpecularConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetRoughnessConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetRefractionConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetOpacityConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetOcclusionConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetNormalConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetMetallicConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetFuzzColorConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetEmissiveColorConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetDisplacementConnection(ExpressionNodeUid, OutputName) end
---@param AttributeValue boolean
function UInterchangeMaterialFactoryNode:GetCustomTwoSided(AttributeValue) end
---@param AttributeValue ETranslucencyLightingMode
function UInterchangeMaterialFactoryNode:GetCustomTranslucencyLightingMode(AttributeValue) end
---@param AttributeValue EMaterialShadingModel
function UInterchangeMaterialFactoryNode:GetCustomShadingModel(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMaterialFactoryNode:GetCustomScreenSpaceReflections(AttributeValue) end
---@param AttributeValue ERefractionMode
function UInterchangeMaterialFactoryNode:GetCustomRefractionMethod(AttributeValue) end
---@param AttributeValue float
function UInterchangeMaterialFactoryNode:GetCustomOpacityMaskClipValue(AttributeValue) end
---@param AttributeValue float
function UInterchangeMaterialFactoryNode:GetCustomDisplacementMagnitude(AttributeValue) end
---@param AttributeValue float
function UInterchangeMaterialFactoryNode:GetCustomDisplacementCenter(AttributeValue) end
---@param AttributeValue EBlendMode
function UInterchangeMaterialFactoryNode:GetCustomBlendMode(AttributeValue) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetClothConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetClearCoatRoughnessConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetClearCoatNormalConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetClearCoatConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetBaseColorConnection(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:GetAnisotropyConnection(ExpressionNodeUid, OutputName) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToTransmissionColor(AttributeValue) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToTangent(ExpressionNodeUid) end
---@param ExpressionUid FString
function UInterchangeMaterialFactoryNode:ConnectToSurfaceCoverage(ExpressionUid) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToSubsurface(ExpressionNodeUid) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToSpecular(ExpressionNodeUid) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToRoughness(ExpressionNodeUid) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToRefraction(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToOpacity(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToOcclusion(AttributeValue) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToNormal(ExpressionNodeUid) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToMetallic(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToFuzzColor(AttributeValue) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToEmissiveColor(ExpressionNodeUid) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToDisplacement(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToCloth(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToClearCoatRoughness(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToClearCoatNormal(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToClearCoat(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFactoryNode:ConnectToBaseColor(AttributeValue) end
---@param ExpressionNodeUid FString
function UInterchangeMaterialFactoryNode:ConnectToAnisotropy(ExpressionNodeUid) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToTransmissionColor(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToTangent(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToSurfaceCoverage(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToSubsurface(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToSpecular(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToRoughness(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToRefraction(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToOpacity(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToOcclusion(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToNormal(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToMetallic(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToFuzzColor(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToEmissiveColor(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToDisplacement(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToCloth(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToClearCoatRoughness(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToClearCoatNormal(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToClearCoat(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToBaseColor(ExpressionNodeUid, OutputName) end
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFactoryNode:ConnectOutputToAnisotropy(ExpressionNodeUid, OutputName) end


---@class UInterchangeMaterialFunctionCallExpressionFactoryNode : UInterchangeMaterialExpressionFactoryNode
local UInterchangeMaterialFunctionCallExpressionFactoryNode = {}

---@param AttributeValue FString
function UInterchangeMaterialFunctionCallExpressionFactoryNode:SetCustomMaterialFunctionDependency(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialFunctionCallExpressionFactoryNode:GetCustomMaterialFunctionDependency(AttributeValue) end


---@class UInterchangeMaterialFunctionFactoryNode : UInterchangeBaseMaterialFactoryNode
local UInterchangeMaterialFunctionFactoryNode = {}

---@param InputName FString
---@param ExpressionNodeUid FString
---@param OutputName FString
function UInterchangeMaterialFunctionFactoryNode:GetInputConnection(InputName, ExpressionNodeUid, OutputName) end


---@class UInterchangeMaterialInstanceFactoryNode : UInterchangeBaseMaterialFactoryNode
local UInterchangeMaterialInstanceFactoryNode = {}

---@param AttributeValue boolean
function UInterchangeMaterialInstanceFactoryNode:SetCustomTwoSided(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialInstanceFactoryNode:SetCustomParent(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialInstanceFactoryNode:SetCustomInstanceClassName(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMaterialInstanceFactoryNode:SetCustomEnableTessellation(AttributeValue) end
---@param AttributeValue EBlendMode
---@param bAddApplyDelegate boolean
function UInterchangeMaterialInstanceFactoryNode:SetCustomBlendMode(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeMaterialInstanceFactoryNode:GetCustomTwoSided(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialInstanceFactoryNode:GetCustomParent(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMaterialInstanceFactoryNode:GetCustomInstanceClassName(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMaterialInstanceFactoryNode:GetCustomEnableTessellation(AttributeValue) end
---@param AttributeValue EBlendMode
function UInterchangeMaterialInstanceFactoryNode:GetCustomBlendMode(AttributeValue) end


---@class UInterchangeMaterialReferenceFactoryNode : UInterchangeBaseMaterialFactoryNode
local UInterchangeMaterialReferenceFactoryNode = {}


---@class UInterchangeMeshActorFactoryNode : UInterchangeActorFactoryNode
local UInterchangeMeshActorFactoryNode = {}

---@param SlotName FString
---@param MaterialDependencyUid FString
function UInterchangeMeshActorFactoryNode:SetSlotMaterialDependencyUid(SlotName, MaterialDependencyUid) end
---@param AttributeValue FString
function UInterchangeMeshActorFactoryNode:SetCustomInstancedAssetFactoryNodeUid(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeMeshActorFactoryNode:SetCustomGeometricTransform(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMeshActorFactoryNode:SetCustomAnimationAssetUidToPlay(AttributeValue) end
---@param SlotName FString
function UInterchangeMeshActorFactoryNode:RemoveSlotMaterialDependencyUid(SlotName) end
---@param SlotName FString
---@param OutMaterialDependency FString
function UInterchangeMeshActorFactoryNode:GetSlotMaterialDependencyUid(SlotName, OutMaterialDependency) end
---@param OutMaterialDependencies TMap<FString, FString>
function UInterchangeMeshActorFactoryNode:GetSlotMaterialDependencies(OutMaterialDependencies) end
---@param AttributeValue FString
function UInterchangeMeshActorFactoryNode:GetCustomInstancedAssetFactoryNodeUid(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeMeshActorFactoryNode:GetCustomGeometricTransform(AttributeValue) end
---@param AttributeValue FString
function UInterchangeMeshActorFactoryNode:GetCustomAnimationAssetUidToPlay(AttributeValue) end


---@class UInterchangeMeshFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeMeshFactoryNode = {}

---@param SlotName FString
---@param MaterialDependencyUid FString
function UInterchangeMeshFactoryNode:SetSlotMaterialDependencyUid(SlotName, MaterialDependencyUid) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:SetCustomVertexColorReplace(AttributeValue) end
---@param AttributeValue FColor
function UInterchangeMeshFactoryNode:SetCustomVertexColorOverride(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:SetCustomVertexColorIgnore(AttributeValue) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomUseMikkTSpace(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomUseHighPrecisionTangentBasis(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomUseFullPrecisionUVs(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomUseBackwardsCompatibleF16TruncUVs(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomRemoveDegenerates(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomRecomputeTangents(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomRecomputeNormals(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FName
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomLODGroup(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:SetCustomKeepSectionsSeparate(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:SetCustomImportSockets(AttributeValue) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeMeshFactoryNode:SetCustomComputeWeightedNormals(AttributeValue, bAddApplyDelegate) end
---@param MeshUid FString
---@param AssemblyPartDependencyUid FString
function UInterchangeMeshFactoryNode:SetAssemblyPartDependencyUid(MeshUid, AssemblyPartDependencyUid) end
function UInterchangeMeshFactoryNode:ResetSlotMaterialDependencies() end
function UInterchangeMeshFactoryNode:ResetAssemblyDependencies() end
---@param SlotName FString
function UInterchangeMeshFactoryNode:RemoveSlotMaterialDependencyUid(SlotName) end
---@param LodDataUniqueId FString
function UInterchangeMeshFactoryNode:RemoveLodDataUniqueId(LodDataUniqueId) end
---@param MeshUid FString
function UInterchangeMeshFactoryNode:RemoveAssemblyPartDependencyUid(MeshUid) end
---@param SlotName FString
---@param OutMaterialDependency FString
function UInterchangeMeshFactoryNode:GetSlotMaterialDependencyUid(SlotName, OutMaterialDependency) end
---@param OutMaterialDependencies TMap<FString, FString>
function UInterchangeMeshFactoryNode:GetSlotMaterialDependencies(OutMaterialDependencies) end
---@param PayloadAttributeKey FString
---@param Value FString
function UInterchangeMeshFactoryNode:GetPayloadKeyStringAttribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value int32
function UInterchangeMeshFactoryNode:GetPayloadKeyInt32Attribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value float
function UInterchangeMeshFactoryNode:GetPayloadKeyFloatAttribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value double
function UInterchangeMeshFactoryNode:GetPayloadKeyDoubleAttribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value boolean
function UInterchangeMeshFactoryNode:GetPayloadKeyBooleanAttribute(PayloadAttributeKey, Value) end
---@param OutLodDataUniqueIds TArray<FString>
function UInterchangeMeshFactoryNode:GetLodDataUniqueIds(OutLodDataUniqueIds) end
function UInterchangeMeshFactoryNode:GetLodDataCount() end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomVertexColorReplace(AttributeValue) end
---@param AttributeValue FColor
function UInterchangeMeshFactoryNode:GetCustomVertexColorOverride(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomVertexColorIgnore(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomUseMikkTSpace(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomUseHighPrecisionTangentBasis(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomUseFullPrecisionUVs(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomUseBackwardsCompatibleF16TruncUVs(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomRemoveDegenerates(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomRecomputeTangents(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomRecomputeNormals(AttributeValue) end
---@param AttributeValue FName
function UInterchangeMeshFactoryNode:GetCustomLODGroup(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomKeepSectionsSeparate(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomImportSockets(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeMeshFactoryNode:GetCustomComputeWeightedNormals(AttributeValue) end
function UInterchangeMeshFactoryNode:GetAssemblyPartDependenciesCount() end
---@param OutAssemblyPartDependencies TMap<FString, FString>
function UInterchangeMeshFactoryNode:GetAssemblyPartDependencies(OutAssemblyPartDependencies) end
---@param PayloadAttributeKey FString
---@param Value FString
function UInterchangeMeshFactoryNode:AddPayloadKeyStringAttribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value int32
function UInterchangeMeshFactoryNode:AddPayloadKeyInt32Attribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value float
function UInterchangeMeshFactoryNode:AddPayloadKeyFloatAttribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value double
function UInterchangeMeshFactoryNode:AddPayloadKeyDoubleAttribute(PayloadAttributeKey, Value) end
---@param PayloadAttributeKey FString
---@param Value boolean
function UInterchangeMeshFactoryNode:AddPayloadKeyBooleanAttribute(PayloadAttributeKey, Value) end
---@param LodDataUniqueId FString
function UInterchangeMeshFactoryNode:AddLodDataUniqueId(LodDataUniqueId) end


---@class UInterchangePhysicalCameraFactoryNode : UInterchangeBaseCameraFactoryNode
local UInterchangePhysicalCameraFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomSensorWidth(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomSensorVerticalOffset(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomSensorHorizontalOffset(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomSensorHeight(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue ECameraFocusMethod
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomFocusMethod(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomFocusDistance(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomFocalLength(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePhysicalCameraFactoryNode:SetCustomDepthOfFieldFstop(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomSensorWidth(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomSensorVerticalOffset(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomSensorHorizontalOffset(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomSensorHeight(AttributeValue) end
---@param AttributeValue ECameraFocusMethod
function UInterchangePhysicalCameraFactoryNode:GetCustomFocusMethod(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomFocusDistance(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomFocalLength(AttributeValue) end
---@param AttributeValue float
function UInterchangePhysicalCameraFactoryNode:GetCustomDepthOfFieldFstop(AttributeValue) end


---@class UInterchangePhysicsAssetFactoryNode : UInterchangeFactoryBaseNode
local UInterchangePhysicsAssetFactoryNode = {}

---@param AttributeValue FString
function UInterchangePhysicsAssetFactoryNode:SetCustomSkeletalMeshUid(AttributeValue) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param InAssetClass FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangePhysicsAssetFactoryNode:InitializePhysicsAssetNode(UniqueID, DisplayLabel, InAssetClass, NodeContainer) end
---@param AttributeValue FString
function UInterchangePhysicsAssetFactoryNode:GetCustomSkeletalMeshUid(AttributeValue) end


---@class UInterchangePointLightFactoryNode : UInterchangeLightFactoryNode
local UInterchangePointLightFactoryNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangePointLightFactoryNode:SetCustomUseInverseSquaredFalloff(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePointLightFactoryNode:SetCustomSourceRadius(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangePointLightFactoryNode:SetCustomLightFalloffExponent(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangePointLightFactoryNode:GetCustomUseInverseSquaredFalloff(AttributeValue) end
---@param AttributeValue float
function UInterchangePointLightFactoryNode:GetCustomSourceRadius(AttributeValue) end
---@param AttributeValue float
function UInterchangePointLightFactoryNode:GetCustomLightFalloffExponent(AttributeValue) end


---@class UInterchangeRectLightFactoryNode : UInterchangeLightFactoryNode
local UInterchangeRectLightFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeRectLightFactoryNode:SetCustomSourceWidth(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeRectLightFactoryNode:SetCustomSourceHeight(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeRectLightFactoryNode:GetCustomSourceWidth(AttributeValue) end
---@param AttributeValue float
function UInterchangeRectLightFactoryNode:GetCustomSourceHeight(AttributeValue) end


---@class UInterchangeSceneComponentFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeSceneComponentFactoryNode = {}

---@param AttributeValue FTransform
function UInterchangeSceneComponentFactoryNode:SetCustomLocalTransform(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSceneComponentFactoryNode:SetCustomComponentVisibility(AttributeValue) end
---@param AttributeValue FTransform
function UInterchangeSceneComponentFactoryNode:GetCustomLocalTransform(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSceneComponentFactoryNode:GetCustomComponentVisibility(AttributeValue) end
---@param OutComponentUids TArray<FString>
function UInterchangeSceneComponentFactoryNode:GetComponentUids(OutComponentUids) end
---@param ComponentUid FString
function UInterchangeSceneComponentFactoryNode:AddComponentUid(ComponentUid) end


---@class UInterchangeSceneImportAssetFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeSceneImportAssetFactoryNode = {}


---@class UInterchangeSceneVariantSetsFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeSceneVariantSetsFactoryNode = {}

---@param VariantUid FString
function UInterchangeSceneVariantSetsFactoryNode:RemoveCustomVariantSetUid(VariantUid) end
---@param OutVariantUids TArray<FString>
function UInterchangeSceneVariantSetsFactoryNode:GetCustomVariantSetUids(OutVariantUids) end
function UInterchangeSceneVariantSetsFactoryNode:GetCustomVariantSetUidCount() end
---@param Index int32
---@param OutVariantUid FString
function UInterchangeSceneVariantSetsFactoryNode:GetCustomVariantSetUid(Index, OutVariantUid) end
---@param VariantUid FString
function UInterchangeSceneVariantSetsFactoryNode:AddCustomVariantSetUid(VariantUid) end


---@class UInterchangeSkeletalMeshFactoryNode : UInterchangeMeshFactoryNode
local UInterchangeSkeletalMeshFactoryNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomUseHighPrecisionSkinWeights(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomThresholdUV(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomThresholdTangentNormal(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomThresholdPosition(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FSoftObjectPath
function UInterchangeSkeletalMeshFactoryNode:SetCustomSkeletonSoftObjectPath(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeSkeletalMeshFactoryNode:SetCustomPhysicAssetSoftObjectPath(AttributeValue) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomMorphThresholdPosition(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomMergeMorphTargetShapeWithSameName(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomImportVertexAttributes(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomImportMorphTarget(AttributeValue) end
---@param AttributeValue EInterchangeSkeletalMeshContentType
function UInterchangeSkeletalMeshFactoryNode:SetCustomImportContentType(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomCreatePhysicsAsset(AttributeValue) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomBoneInfluenceLimit(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:SetCustomAddCurveMetadataToSkeleton(AttributeValue) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param InAssetClass FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeSkeletalMeshFactoryNode:InitializeSkeletalMeshNode(UniqueID, DisplayLabel, InAssetClass, NodeContainer) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:GetCustomUseHighPrecisionSkinWeights(AttributeValue) end
---@param AttributeValue float
function UInterchangeSkeletalMeshFactoryNode:GetCustomThresholdUV(AttributeValue) end
---@param AttributeValue float
function UInterchangeSkeletalMeshFactoryNode:GetCustomThresholdTangentNormal(AttributeValue) end
---@param AttributeValue float
function UInterchangeSkeletalMeshFactoryNode:GetCustomThresholdPosition(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeSkeletalMeshFactoryNode:GetCustomSkeletonSoftObjectPath(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeSkeletalMeshFactoryNode:GetCustomPhysicAssetSoftObjectPath(AttributeValue) end
---@param AttributeValue float
function UInterchangeSkeletalMeshFactoryNode:GetCustomMorphThresholdPosition(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:GetCustomMergeMorphTargetShapeWithSameName(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:GetCustomImportVertexAttributes(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:GetCustomImportMorphTarget(AttributeValue) end
---@param AttributeValue EInterchangeSkeletalMeshContentType
function UInterchangeSkeletalMeshFactoryNode:GetCustomImportContentType(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:GetCustomCreatePhysicsAsset(AttributeValue) end
---@param AttributeValue int32
function UInterchangeSkeletalMeshFactoryNode:GetCustomBoneInfluenceLimit(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeSkeletalMeshFactoryNode:GetCustomAddCurveMetadataToSkeleton(AttributeValue) end


---@class UInterchangeSkeletalMeshLodDataNode : UInterchangeFactoryBaseNode
local UInterchangeSkeletalMeshLodDataNode = {}

---@param AttributeValue FString
function UInterchangeSkeletalMeshLodDataNode:SetCustomSkeletonUid(AttributeValue) end
---@param MeshUid FString
function UInterchangeSkeletalMeshLodDataNode:RemoveMeshUid(MeshUid) end
function UInterchangeSkeletalMeshLodDataNode:RemoveAllMeshes() end
function UInterchangeSkeletalMeshLodDataNode:GetMeshUidsCount() end
---@param OutMeshUids TArray<FString>
function UInterchangeSkeletalMeshLodDataNode:GetMeshUids(OutMeshUids) end
---@param OutLODMeshDataArray TArray<FInterchangeLODMeshData>
function UInterchangeSkeletalMeshLodDataNode:GetLODMeshDataArray(OutLODMeshDataArray) end
---@param AttributeValue FString
function UInterchangeSkeletalMeshLodDataNode:GetCustomSkeletonUid(AttributeValue) end
---@param MeshUid FString
function UInterchangeSkeletalMeshLodDataNode:AddMeshUid(MeshUid) end
---@param LODMeshData FInterchangeLODMeshData
function UInterchangeSkeletalMeshLodDataNode:AddLODMeshData(LODMeshData) end


---@class UInterchangeSkeletonFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeSkeletonFactoryNode = {}

---@param AttributeValue boolean
function UInterchangeSkeletonFactoryNode:SetCustomUseTimeZeroForBindPose(AttributeValue) end
---@param AttributeValue FString
function UInterchangeSkeletonFactoryNode:SetCustomRootJointUid(AttributeValue) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param InAssetClass FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeSkeletonFactoryNode:InitializeSkeletonNode(UniqueID, DisplayLabel, InAssetClass, NodeContainer) end
---@param AttributeValue boolean
function UInterchangeSkeletonFactoryNode:GetCustomUseTimeZeroForBindPose(AttributeValue) end
---@param OutDependencies TArray<FString>
function UInterchangeSkeletonFactoryNode:GetCustomSkeletalMeshFactoryNodeUids(OutDependencies) end
---@param Index int32
---@param OutDependency FString
function UInterchangeSkeletonFactoryNode:GetCustomSkeletalMeshFactoryNodeUidAtIndex(Index, OutDependency) end
---@param AttributeValue FString
function UInterchangeSkeletonFactoryNode:GetCustomSkeletalMeshFactoryNodeUid(AttributeValue) end
function UInterchangeSkeletonFactoryNode:GetCustomSkeletalMeshFactoryNodeCount() end
---@param AttributeValue FString
function UInterchangeSkeletonFactoryNode:GetCustomRootJointUid(AttributeValue) end
---@param InDependency FString
function UInterchangeSkeletonFactoryNode:AddCustomSkeletalMeshFactoryNodeUid(InDependency) end


---@class UInterchangeSkyLightFactoryNode : UInterchangeBaseLightFactoryNode
local UInterchangeSkyLightFactoryNode = {}

---@param SourceType EInterchangeSkyLightSourceType
function UInterchangeSkyLightFactoryNode:SetCustomSourceType(SourceType) end
---@param TextureCubeFactoryNodeUid FString
function UInterchangeSkyLightFactoryNode:SetCustomCubemapDependency(TextureCubeFactoryNodeUid) end
---@param SourceType EInterchangeSkyLightSourceType
function UInterchangeSkyLightFactoryNode:GetCustomSourceType(SourceType) end
---@param TextureCubeFactoryNodeUid FString
function UInterchangeSkyLightFactoryNode:GetCustomCubemapDependency(TextureCubeFactoryNodeUid) end


---@class UInterchangeSparseVolumeTextureFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeSparseVolumeTextureFactoryNode = {}

---@param Format EInterchangeSparseVolumeTextureFormat
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesBFormat(Format) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesBChannelZ(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesBChannelY(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesBChannelX(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesBChannelW(GridNameAndComponentIndex) end
---@param Format EInterchangeSparseVolumeTextureFormat
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesAFormat(Format) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesAChannelZ(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesAChannelY(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesAChannelX(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAttributesAChannelW(GridNameAndComponentIndex) end
---@param InAnimationID FString
function UInterchangeSparseVolumeTextureFactoryNode:SetCustomAnimationID(InAnimationID) end
---@param Format EInterchangeSparseVolumeTextureFormat
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesBFormat(Format) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesBChannelZ(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesBChannelY(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesBChannelX(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesBChannelW(GridNameAndComponentIndex) end
---@param Format EInterchangeSparseVolumeTextureFormat
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesAFormat(Format) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesAChannelZ(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesAChannelY(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesAChannelX(GridNameAndComponentIndex) end
---@param GridNameAndComponentIndex FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAttributesAChannelW(GridNameAndComponentIndex) end
---@param OutAnimationID FString
function UInterchangeSparseVolumeTextureFactoryNode:GetCustomAnimationID(OutAnimationID) end


---@class UInterchangeSpecularProfileFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeSpecularProfileFactoryNode = {}

---@param TextureUid FString
function UInterchangeSpecularProfileFactoryNode:SetCustomTexture(TextureUid) end
---@param Format ESpecularProfileFormat
function UInterchangeSpecularProfileFactoryNode:SetCustomFormat(Format) end
---@param TextureUid FString
function UInterchangeSpecularProfileFactoryNode:GetCustomTexture(TextureUid) end
---@param Format ESpecularProfileFormat
function UInterchangeSpecularProfileFactoryNode:GetCustomFormat(Format) end


---@class UInterchangeSpotLightFactoryNode : UInterchangePointLightFactoryNode
local UInterchangeSpotLightFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeSpotLightFactoryNode:SetCustomOuterConeAngle(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeSpotLightFactoryNode:SetCustomInnerConeAngle(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeSpotLightFactoryNode:GetCustomOuterConeAngle(AttributeValue) end
---@param AttributeValue float
function UInterchangeSpotLightFactoryNode:GetCustomInnerConeAngle(AttributeValue) end


---@class UInterchangeStandardCameraFactoryNode : UInterchangeBaseCameraFactoryNode
local UInterchangeStandardCameraFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStandardCameraFactoryNode:SetCustomWidth(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue ECameraProjectionMode::Type
---@param bAddApplyDelegate boolean
function UInterchangeStandardCameraFactoryNode:SetCustomProjectionMode(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStandardCameraFactoryNode:SetCustomFieldOfView(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStandardCameraFactoryNode:SetCustomFarClipPlane(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStandardCameraFactoryNode:SetCustomAspectRatio(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeStandardCameraFactoryNode:GetCustomWidth(AttributeValue) end
---@param AttributeValue ECameraProjectionMode::Type
function UInterchangeStandardCameraFactoryNode:GetCustomProjectionMode(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraFactoryNode:GetCustomFieldOfView(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraFactoryNode:GetCustomFarClipPlane(AttributeValue) end
---@param AttributeValue float
function UInterchangeStandardCameraFactoryNode:GetCustomAspectRatio(AttributeValue) end


---@class UInterchangeStaticMeshFactoryNode : UInterchangeMeshFactoryNode
local UInterchangeStaticMeshFactoryNode = {}

---@param InLODScreenSizes TArray<float>
function UInterchangeStaticMeshFactoryNode:SetLODScreenSizes(InLODScreenSizes) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomSupportFaceRemap(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FString
function UInterchangeStaticMeshFactoryNode:SetCustomSubstituteUID(AttributeValue) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomSrcLightmapIndex(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteVoxelOpacity(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteVoxelNDF(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteVoxelLevel(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteTrimRelativeError(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteTargetMinimumResidencyInKB(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteTangentPrecision(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteShapePreservation(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteSeparable(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteRayBackUp(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNanitePositionPrecision(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteNumRays(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteNormalPrecision(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteMaxEdgeLengthFactor(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteLerpUVs(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteKeepPercentTriangles(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteGenerateFallback(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteFallbackTarget(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteFallbackRelativeError(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteFallbackPercentTriangles(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteExplicitTangents(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteDisplacementUVChannel(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomNaniteBoneWeightPrecision(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomMinLightmapResolution(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomMaxLumenMeshCards(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomGenerateLightmapUVs(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomGenerateDistanceFieldAsIfTwoSided(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomDstLightmapIndex(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomDistanceFieldResolutionScale(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FSoftObjectPath
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomDistanceFieldReplacementMesh(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FVector
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomBuildScale3D(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomBuildReversedIndexBuffer(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeStaticMeshFactoryNode:SetCustomBuildNanite(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:SetCustomAutoComputeLODScreenSizes(AttributeValue) end
---@param SocketUid FString
function UInterchangeStaticMeshFactoryNode:RemoveSocketUd(SocketUid) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param InAssetClass FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeStaticMeshFactoryNode:InitializeStaticMeshNode(UniqueID, DisplayLabel, InAssetClass, NodeContainer) end
---@param OutSocketUids TArray<FString>
function UInterchangeStaticMeshFactoryNode:GetSocketUids(OutSocketUids) end
function UInterchangeStaticMeshFactoryNode:GetSocketUidCount() end
---@param OutLODScreenSizes TArray<float>
function UInterchangeStaticMeshFactoryNode:GetLODScreenSizes(OutLODScreenSizes) end
function UInterchangeStaticMeshFactoryNode:GetLODScreenSizeCount() end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomSupportFaceRemap(AttributeValue) end
---@param AttributeValue FString
function UInterchangeStaticMeshFactoryNode:GetCustomSubstituteUID(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomSrcLightmapIndex(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteVoxelOpacity(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteVoxelNDF(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteVoxelLevel(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteTrimRelativeError(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteTargetMinimumResidencyInKB(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteTangentPrecision(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteShapePreservation(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteSeparable(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteRayBackUp(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNanitePositionPrecision(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteNumRays(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteNormalPrecision(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteMaxEdgeLengthFactor(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteLerpUVs(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteKeepPercentTriangles(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteGenerateFallback(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteFallbackTarget(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteFallbackRelativeError(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteFallbackPercentTriangles(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteExplicitTangents(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteDisplacementUVChannel(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomNaniteBoneWeightPrecision(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomMinLightmapResolution(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomMaxLumenMeshCards(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomGenerateLightmapUVs(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomGenerateDistanceFieldAsIfTwoSided(AttributeValue) end
---@param AttributeValue int32
function UInterchangeStaticMeshFactoryNode:GetCustomDstLightmapIndex(AttributeValue) end
---@param AttributeValue float
function UInterchangeStaticMeshFactoryNode:GetCustomDistanceFieldResolutionScale(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeStaticMeshFactoryNode:GetCustomDistanceFieldReplacementMesh(AttributeValue) end
---@param AttributeValue FVector
function UInterchangeStaticMeshFactoryNode:GetCustomBuildScale3D(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomBuildReversedIndexBuffer(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomBuildNanite(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshFactoryNode:GetCustomAutoComputeLODScreenSizes(AttributeValue) end
---@param InSocketUids TArray<FString>
function UInterchangeStaticMeshFactoryNode:AddSocketUids(InSocketUids) end
---@param SocketUid FString
function UInterchangeStaticMeshFactoryNode:AddSocketUid(SocketUid) end


---@class UInterchangeStaticMeshLodDataNode : UInterchangeFactoryBaseNode
local UInterchangeStaticMeshLodDataNode = {}

---@param AttributeValue boolean
function UInterchangeStaticMeshLodDataNode:SetOneConvexHullPerUCX(AttributeValue) end
---@param AttributeValue EInterchangeMeshCollision
function UInterchangeStaticMeshLodDataNode:SetImportCollisionType(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshLodDataNode:SetImportCollision(AttributeValue) end
---@param bGenerate boolean
function UInterchangeStaticMeshLodDataNode:SetForceCollisionPrimitiveGeneration(bGenerate) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveSphereCollisionMeshUid(ColliderMeshUid) end
---@param MeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveSphereCollisionMeshData(MeshUid) end
---@param MeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveMeshUid(MeshUid) end
---@param MeshName FString
function UInterchangeStaticMeshLodDataNode:RemoveConvexCollisionMeshUid(MeshName) end
---@param MeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveConvexCollisionMeshData(MeshUid) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveCapsuleCollisionMeshUid(ColliderMeshUid) end
---@param MeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveCapsuleCollisionMeshData(MeshUid) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveBoxCollisionMeshUid(ColliderMeshUid) end
---@param MeshUid FString
function UInterchangeStaticMeshLodDataNode:RemoveBoxCollisionMeshData(MeshUid) end
function UInterchangeStaticMeshLodDataNode:RemoveAllSphereCollisionMeshes() end
function UInterchangeStaticMeshLodDataNode:RemoveAllSphereCollisionMeshData() end
function UInterchangeStaticMeshLodDataNode:RemoveAllMeshes() end
function UInterchangeStaticMeshLodDataNode:RemoveAllLODMeshData() end
function UInterchangeStaticMeshLodDataNode:RemoveAllConvexCollisionMeshes() end
function UInterchangeStaticMeshLodDataNode:RemoveAllConvexCollisionMeshData() end
function UInterchangeStaticMeshLodDataNode:RemoveAllCapsuleCollisionMeshes() end
function UInterchangeStaticMeshLodDataNode:RemoveAllCapsuleCollisionMeshData() end
function UInterchangeStaticMeshLodDataNode:RemoveAllBoxCollisionMeshes() end
function UInterchangeStaticMeshLodDataNode:RemoveAllBoxCollisionMeshData() end
---@param OutMeshDataArray TArray<FInterchangeLODMeshData>
function UInterchangeStaticMeshLodDataNode:GetSphereCollisionsMeshDataArray(OutMeshDataArray) end
function UInterchangeStaticMeshLodDataNode:GetSphereCollisionMeshUidsCount() end
---@param OutMeshNames TArray<FString>
function UInterchangeStaticMeshLodDataNode:GetSphereCollisionMeshUids(OutMeshNames) end
function UInterchangeStaticMeshLodDataNode:GetSphereCollisionMeshMap() end
---@param InColliderMeshUid FString
---@param OutRenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:GetSphereColliderRenderMeshUid(InColliderMeshUid, OutRenderMeshUid) end
---@param AttributeValue boolean
function UInterchangeStaticMeshLodDataNode:GetOneConvexHullPerUCX(AttributeValue) end
function UInterchangeStaticMeshLodDataNode:GetMeshUidsCount() end
---@param OutMeshNames TArray<FString>
function UInterchangeStaticMeshLodDataNode:GetMeshUids(OutMeshNames) end
function UInterchangeStaticMeshLodDataNode:GetLODMeshDataArrayCount() end
---@param OutLODMeshDataArray TArray<FInterchangeLODMeshData>
function UInterchangeStaticMeshLodDataNode:GetLODMeshDataArray(OutLODMeshDataArray) end
---@param AttributeValue EInterchangeMeshCollision
function UInterchangeStaticMeshLodDataNode:GetImportCollisionType(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeStaticMeshLodDataNode:GetImportCollision(AttributeValue) end
---@param bGenerate boolean
function UInterchangeStaticMeshLodDataNode:GetForceCollisionPrimitiveGeneration(bGenerate) end
---@param OutMeshDataArray TArray<FInterchangeLODMeshData>
function UInterchangeStaticMeshLodDataNode:GetConvexCollisionsMeshDataArray(OutMeshDataArray) end
function UInterchangeStaticMeshLodDataNode:GetConvexCollisionMeshUidsCount() end
---@param OutMeshNames TArray<FString>
function UInterchangeStaticMeshLodDataNode:GetConvexCollisionMeshUids(OutMeshNames) end
function UInterchangeStaticMeshLodDataNode:GetConvexCollisionMeshMap() end
---@param InColliderMeshUid FString
---@param OutRenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:GetConvexColliderRenderMeshUid(InColliderMeshUid, OutRenderMeshUid) end
---@param OutMeshDataArray TArray<FInterchangeLODMeshData>
function UInterchangeStaticMeshLodDataNode:GetCapsuleCollisionsMeshDataArray(OutMeshDataArray) end
function UInterchangeStaticMeshLodDataNode:GetCapsuleCollisionMeshUidsCount() end
---@param OutMeshNames TArray<FString>
function UInterchangeStaticMeshLodDataNode:GetCapsuleCollisionMeshUids(OutMeshNames) end
function UInterchangeStaticMeshLodDataNode:GetCapsuleCollisionMeshMap() end
---@param InColliderMeshUid FString
---@param OutRenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:GetCapsuleColliderRenderMeshUid(InColliderMeshUid, OutRenderMeshUid) end
---@param OutMeshDataArray TArray<FInterchangeLODMeshData>
function UInterchangeStaticMeshLodDataNode:GetBoxCollisionsMeshDataArray(OutMeshDataArray) end
function UInterchangeStaticMeshLodDataNode:GetBoxCollisionMeshUidsCount() end
---@param OutMeshNames TArray<FString>
function UInterchangeStaticMeshLodDataNode:GetBoxCollisionMeshUids(OutMeshNames) end
function UInterchangeStaticMeshLodDataNode:GetBoxCollisionMeshMap() end
---@param InColliderMeshUid FString
---@param OutRenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:GetBoxColliderRenderMeshUid(InColliderMeshUid, OutRenderMeshUid) end
---@param ColliderMeshUid FString
---@param RenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddSphereCollisionMeshUids(ColliderMeshUid, RenderMeshUid) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddSphereCollisionMeshUid(ColliderMeshUid) end
---@param MeshData FInterchangeLODMeshData
function UInterchangeStaticMeshLodDataNode:AddSphereCollisionMeshData(MeshData) end
---@param MeshName FString
function UInterchangeStaticMeshLodDataNode:AddMeshUid(MeshName) end
---@param LODMeshData FInterchangeLODMeshData
function UInterchangeStaticMeshLodDataNode:AddLODMeshData(LODMeshData) end
---@param ColliderMeshUid FString
---@param RenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddConvexCollisionMeshUids(ColliderMeshUid, RenderMeshUid) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddConvexCollisionMeshUid(ColliderMeshUid) end
---@param MeshData FInterchangeLODMeshData
function UInterchangeStaticMeshLodDataNode:AddConvexCollisionMeshData(MeshData) end
---@param ColliderMeshUid FString
---@param RenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddCapsuleCollisionMeshUids(ColliderMeshUid, RenderMeshUid) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddCapsuleCollisionMeshUid(ColliderMeshUid) end
---@param MeshData FInterchangeLODMeshData
function UInterchangeStaticMeshLodDataNode:AddCapsuleCollisionMeshData(MeshData) end
---@param ColliderMeshUid FString
---@param RenderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddBoxCollisionMeshUids(ColliderMeshUid, RenderMeshUid) end
---@param ColliderMeshUid FString
function UInterchangeStaticMeshLodDataNode:AddBoxCollisionMeshUid(ColliderMeshUid) end
---@param MeshData FInterchangeLODMeshData
function UInterchangeStaticMeshLodDataNode:AddBoxCollisionMeshData(MeshData) end


---@class UInterchangeTexture2DArrayFactoryNode : UInterchangeTextureFactoryNode
local UInterchangeTexture2DArrayFactoryNode = {}

---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTexture2DArrayFactoryNode:SetCustomAddressZ(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
function UInterchangeTexture2DArrayFactoryNode:GetCustomAddressZ(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTexture2DArrayFactoryNode:GetCustomAddressY(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTexture2DArrayFactoryNode:GetCustomAddressX(AttributeValue) end


---@class UInterchangeTexture2DFactoryNode : UInterchangeTextureFactoryNode
local UInterchangeTexture2DFactoryNode = {}

---@param InSourceBlocks TMap<int32, FString>
function UInterchangeTexture2DFactoryNode:SetSourceBlocks(InSourceBlocks) end
---@param X int32
---@param Y int32
---@param InSourceFile FString
function UInterchangeTexture2DFactoryNode:SetSourceBlockByCoordinates(X, Y, InSourceFile) end
---@param BlockIndex int32
---@param InSourceFile FString
function UInterchangeTexture2DFactoryNode:SetSourceBlock(BlockIndex, InSourceFile) end
---@param AttributeValue TextureAddress
---@param bAddApplyDelegate boolean
function UInterchangeTexture2DFactoryNode:SetCustomAddressY(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue TextureAddress
---@param bAddApplyDelegate boolean
function UInterchangeTexture2DFactoryNode:SetCustomAddressX(AttributeValue, bAddApplyDelegate) end
function UInterchangeTexture2DFactoryNode:GetSourceBlocks() end
---@param X int32
---@param Y int32
---@param OutSourceFile FString
function UInterchangeTexture2DFactoryNode:GetSourceBlockByCoordinates(X, Y, OutSourceFile) end
---@param BlockIndex int32
---@param OutSourceFile FString
function UInterchangeTexture2DFactoryNode:GetSourceBlock(BlockIndex, OutSourceFile) end
---@param AttributeValue TextureAddress
function UInterchangeTexture2DFactoryNode:GetCustomAddressY(AttributeValue) end
---@param AttributeValue TextureAddress
function UInterchangeTexture2DFactoryNode:GetCustomAddressX(AttributeValue) end


---@class UInterchangeTextureCubeArrayFactoryNode : UInterchangeTextureFactoryNode
local UInterchangeTextureCubeArrayFactoryNode = {}


---@class UInterchangeTextureCubeFactoryNode : UInterchangeTextureFactoryNode
local UInterchangeTextureCubeFactoryNode = {}


---@class UInterchangeTextureFactoryNode : UInterchangeFactoryBaseNode
local UInterchangeTextureFactoryNode = {}

---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomVirtualTextureStreaming(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FString
function UInterchangeTextureFactoryNode:SetCustomTranslatedTextureNodeUid(AttributeValue) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomSRGB(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:SetCustomPreferCompressedSourceData(AttributeValue) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomPowerOfTwoMode(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FColor
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomPaddingColor(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomMipLoadOptions(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomMipGenSettings(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomMaxTextureSize(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomLossyCompressionAmount(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomLODGroup(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue int32
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomLODBias(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomFilter(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomDownscaleOptions(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomDownscale(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomDeferCompression(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomCompressionSettings(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomCompressionQuality(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomCompressionNoAlpha(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue uint8
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomCompositeTextureMode(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomCompositePower(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue ETextureColorSpace
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomColorSpace(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomChromaKeyThreshold(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FColor
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomChromaKeyColor(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustombUseLegacyGamma(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustombPreserveBorder(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustombFlipGreenChannel(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustombDoScaleMipsForAlphaCoverage(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustombChromaKeyTexture(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue FVector4
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAlphaCoverageThresholds(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:SetCustomAllowNonPowerOfTwo(AttributeValue) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustVibrance(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustSaturation(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustRGBCurve(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustMinAlpha(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustMaxAlpha(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustHue(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustBrightnessCurve(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureFactoryNode:SetCustomAdjustBrightness(AttributeValue, bAddApplyDelegate) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param InAssetName FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeTextureFactoryNode:InitializeTextureNode(UniqueID, DisplayLabel, InAssetName, NodeContainer) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustomVirtualTextureStreaming(AttributeValue) end
---@param AttributeValue FString
function UInterchangeTextureFactoryNode:GetCustomTranslatedTextureNodeUid(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustomSRGB(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustomPreferCompressedSourceData(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomPowerOfTwoMode(AttributeValue) end
---@param AttributeValue FColor
function UInterchangeTextureFactoryNode:GetCustomPaddingColor(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomMipLoadOptions(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomMipGenSettings(AttributeValue) end
---@param AttributeValue int32
function UInterchangeTextureFactoryNode:GetCustomMaxTextureSize(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomLossyCompressionAmount(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomLODGroup(AttributeValue) end
---@param AttributeValue int32
function UInterchangeTextureFactoryNode:GetCustomLODBias(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomFilter(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomDownscaleOptions(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomDownscale(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustomDeferCompression(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomCompressionSettings(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomCompressionQuality(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustomCompressionNoAlpha(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeTextureFactoryNode:GetCustomCompositeTextureMode(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomCompositePower(AttributeValue) end
---@param AttributeValue ETextureColorSpace
function UInterchangeTextureFactoryNode:GetCustomColorSpace(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomChromaKeyThreshold(AttributeValue) end
---@param AttributeValue FColor
function UInterchangeTextureFactoryNode:GetCustomChromaKeyColor(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustombUseLegacyGamma(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustombPreserveBorder(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustombFlipGreenChannel(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustombDoScaleMipsForAlphaCoverage(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustombChromaKeyTexture(AttributeValue) end
---@param AttributeValue FVector4
function UInterchangeTextureFactoryNode:GetCustomAlphaCoverageThresholds(AttributeValue) end
---@param AttributeValue boolean
function UInterchangeTextureFactoryNode:GetCustomAllowNonPowerOfTwo(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustVibrance(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustSaturation(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustRGBCurve(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustMinAlpha(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustMaxAlpha(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustHue(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustBrightnessCurve(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureFactoryNode:GetCustomAdjustBrightness(AttributeValue) end


---@class UInterchangeTextureLightProfileFactoryNode : UInterchangeTexture2DFactoryNode
local UInterchangeTextureLightProfileFactoryNode = {}

---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureLightProfileFactoryNode:SetCustomTextureMultiplier(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
---@param bAddApplyDelegate boolean
function UInterchangeTextureLightProfileFactoryNode:SetCustomBrightness(AttributeValue, bAddApplyDelegate) end
---@param AttributeValue float
function UInterchangeTextureLightProfileFactoryNode:GetCustomTextureMultiplier(AttributeValue) end
---@param AttributeValue float
function UInterchangeTextureLightProfileFactoryNode:GetCustomBrightness(AttributeValue) end


---@class UInterchangeVolumeTextureFactoryNode : UInterchangeTextureFactoryNode
local UInterchangeVolumeTextureFactoryNode = {}


