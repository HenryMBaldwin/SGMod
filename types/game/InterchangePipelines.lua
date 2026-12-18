---@meta

---@class FInterchangeMeshGeometry
---@field BaseNode UInterchangeBaseNode
---@field UidsOfInstancingNodes TArray<FString>
---@field AttachedSocketUids TArray<FString>
---@field bIsReferencedBySkeleton boolean
---@field bHasTransformAnimationTrack boolean
local FInterchangeMeshGeometry = {}



---@class FInterchangeMeshInstance
---@field bReferenceSkinnedMesh boolean
---@field bReferenceMorphTarget boolean
---@field bHasMorphTargets boolean
---@field bIsGeometryCache boolean
---@field bHasTransformAnimationTrack boolean
---@field bIsVisible boolean
---@field InstancingNode UInterchangeBaseNode
---@field ReferencingMeshGeometryUids TArray<FString>
local FInterchangeMeshInstance = {}



---@class FInterchangePipelineMeshesUtilitiesContext
---@field ForceMeshType EInterchangeForceMeshType
---@field bConvertStaticsWithAnimatedTransformToSkeletals boolean
---@field bConvertStaticsWithMorphTargetsToSkeletals boolean
---@field bConvertStaticsInBoneHierarchyToSkeletals boolean
---@field bQueryGeometryOnlyIfNoInstance boolean
---@field bIgnoreGeometryCaches boolean
---@field bImportMeshesInBoneHierarchy boolean
---@field bConvertStaticMeshToSkeletalMesh boolean
---@field bConvertSkeletalMeshToStaticMesh boolean
---@field bIgnoreStaticMeshes boolean
local FInterchangePipelineMeshesUtilitiesContext = {}



---@class UGLTFPipelineSettings : UDeveloperSettings
---@field MaterialParents TMap<FString, FSoftObjectPath>
local UGLTFPipelineSettings = {}



---@class UInterchangeGLTFPipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
local UInterchangeGLTFPipeline = {}



---@class UInterchangeGenericAnimationPipeline : UInterchangePipelineBase
---@field CommonSkeletalMeshesAndAnimationsProperties TWeakObjectPtr<UInterchangeGenericCommonSkeletalMeshesAndAnimationsProperties>
---@field CommonMeshesProperties TWeakObjectPtr<UInterchangeGenericCommonMeshesProperties>
---@field bImportAnimations boolean
---@field bImportBoneTracks boolean
---@field AnimationRange EInterchangeAnimationRange
---@field FrameImportRange FInt32Interval
---@field bUse30HzToBakeBoneAnimation boolean
---@field CustomBoneAnimationSampleRate int32
---@field FrameAlignment EInterchangeFrameAlignment
---@field bSnapToClosestFrameBoundary boolean
---@field bImportCustomAttribute boolean
---@field bAddCurveMetadataToSkeleton boolean
---@field bSetMaterialDriveParameterOnCustomAttribute boolean
---@field MaterialCurveSuffixes TArray<FString>
---@field bRemoveCurveRedundantKeys boolean
---@field bDoNotImportCurveWithZero boolean
---@field bDeleteExistingNonCurveCustomAttributes boolean
---@field bDeleteExistingCustomAttributeCurves boolean
---@field bDeleteExistingMorphTargetCurves boolean
---@field SourceAnimationName FString
---@field bSceneImport boolean
local UInterchangeGenericAnimationPipeline = {}



---@class UInterchangeGenericAssetsPipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field ReimportStrategy EReimportStrategyFlags
---@field bUseSourceNameForAsset boolean
---@field bSceneNameSubFolder boolean
---@field bAssetTypeSubFolders boolean
---@field AssetName FString
---@field ImportOffsetTranslation FVector
---@field ImportOffsetRotation FRotator
---@field ImportOffsetUniformScale float
---@field CommonMeshesProperties UInterchangeGenericCommonMeshesProperties
---@field CommonSkeletalMeshesAndAnimationsProperties UInterchangeGenericCommonSkeletalMeshesAndAnimationsProperties
---@field MeshPipeline UInterchangeGenericMeshPipeline
---@field AnimationPipeline UInterchangeGenericAnimationPipeline
---@field MaterialPipeline UInterchangeGenericMaterialPipeline
---@field GroomPipeline UInterchangeGenericGroomPipeline
---@field SceneNameFolderPrefix FString
---@field bImportOnlyAnimationAdjusted boolean
local UInterchangeGenericAssetsPipeline = {}



---@class UInterchangeGenericAudioPipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field bImportSounds boolean
---@field BaseNodeContainer UInterchangeBaseNodeContainer
---@field SourceDatas TArray<UInterchangeSourceData>
---@field SoundWaveNodes TArray<UInterchangeAudioSoundWaveNode>
---@field SoundWaveFactoryNodes TArray<UInterchangeAudioSoundWaveFactoryNode>
local UInterchangeGenericAudioPipeline = {}

---@param SoundWaveNode UInterchangeAudioSoundWaveNode
function UInterchangeGenericAudioPipeline:CreateSoundWaveFactoryNode(SoundWaveNode) end


---@class UInterchangeGenericCommonMeshesProperties : UInterchangePipelineBase
---@field ForceAllMeshAsType EInterchangeForceMeshType
---@field bConvertStaticsWithAnimatedTransformToSkeletals boolean
---@field bConvertStaticsWithMorphTargetsToSkeletals boolean
---@field bConvertStaticsInBoneHierarchyToSkeletals boolean
---@field bSingleBoneSkeleton boolean
---@field bImportLods boolean
---@field bBakeMeshes boolean
---@field bBakePivotMeshes boolean
---@field bKeepSectionsSeparate boolean
---@field VertexColorImportOption EInterchangeVertexColorImportOption
---@field VertexOverrideColor FColor
---@field bImportSockets boolean
---@field bRecomputeNormals boolean
---@field bRecomputeTangents boolean
---@field bUseMikkTSpace boolean
---@field bComputeWeightedNormals boolean
---@field bUseHighPrecisionTangentBasis boolean
---@field bUseFullPrecisionUVs boolean
---@field bUseBackwardsCompatibleF16TruncUVs boolean
---@field bRemoveDegenerates boolean
---@field bAutoDetectMeshType boolean
local UInterchangeGenericCommonMeshesProperties = {}



---@class UInterchangeGenericCommonSkeletalMeshesAndAnimationsProperties : UInterchangePipelineBase
---@field bImportOnlyAnimations boolean
---@field bTryAutoSelectSkeleton boolean
---@field Skeleton TSoftObjectPtr<USkeleton>
---@field bUseT0AsRefPose boolean
---@field bAddCurveMetadataToSkeleton boolean
---@field bImportMeshesInBoneHierarchy boolean
---@field bConvertStaticsWithMorphTargetsToSkeletals boolean
local UInterchangeGenericCommonSkeletalMeshesAndAnimationsProperties = {}



---@class UInterchangeGenericGroomPipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field bEnableGroomTypesImport boolean
---@field bImportGrooms boolean
---@field bImportGroomBindings boolean
---@field GroupInterpolationSettings FHairGroupsInterpolation
---@field bImportGroomCaches boolean
---@field GroomAsset FSoftObjectPath
---@field ImportGroomCacheType EInterchangeGroomCacheImportType
---@field bOverrideTimeRange boolean
---@field FrameStart int32
---@field FrameEnd int32
---@field NumInterpolationPoints int32
local UInterchangeGenericGroomPipeline = {}



---@class UInterchangeGenericLevelPipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field ReimportPropertyStrategy EReimportStrategyFlags
---@field SceneHierarchyType EInterchangeSceneHierarchyType
---@field bDeleteMissingActors boolean
---@field bForceReimportDeletedActors boolean
---@field bForceReimportDeletedAssets boolean
---@field bDeleteMissingAssets boolean
---@field bUseHierarchicalISMComponents boolean
---@field bUsePhysicalInsteadOfStandardPerspectiveCamera boolean
local UInterchangeGenericLevelPipeline = {}



---@class UInterchangeGenericMaterialPipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field AssetName FString
---@field bImportMaterials boolean
---@field bReuseExistingMaterials boolean
---@field SearchLocation EInterchangeMaterialSearchLocation
---@field bCreateNewMaterials boolean
---@field MaterialImport EInterchangeMaterialImportOption
---@field bCreateMaterialInstanceForParent boolean
---@field ParentMaterial FSoftObjectPath
---@field bIdentifyDuplicateMaterials boolean
---@field TexturePipeline UInterchangeGenericTexturePipeline
---@field SparseVolumeTexturePipeline UInterchangeSparseVolumeTexturePipeline
---@field bOverrideDisplacement boolean
---@field OverrideDisplacementCenter float
---@field BaseNodeContainer UInterchangeBaseNodeContainer
local UInterchangeGenericMaterialPipeline = {}



---@class UInterchangeGenericMeshPipeline : UInterchangePipelineBase
---@field CommonMeshesProperties TWeakObjectPtr<UInterchangeGenericCommonMeshesProperties>
---@field CommonSkeletalMeshesAndAnimationsProperties TWeakObjectPtr<UInterchangeGenericCommonSkeletalMeshesAndAnimationsProperties>
---@field bImportStaticMeshes boolean
---@field bCombineStaticMeshes boolean
---@field CombineStaticMeshesBehavior EInterchangeCombineStaticMeshesBehavior
---@field LODGroup FName
---@field bAutoComputeLODScreenSizes boolean
---@field LODScreenSizes TArray<float>
---@field bImportCollision boolean
---@field bCollision boolean
---@field bImportCollisionAccordingToMeshName boolean
---@field bOneConvexHullPerUCX boolean
---@field Collision EInterchangeMeshCollision
---@field bForceCollisionPrimitiveGeneration boolean
---@field bBuildNanite boolean
---@field NaniteTriangleThreshold int64
---@field bBuildReversedIndexBuffer boolean
---@field bGenerateLightmapUVs boolean
---@field bGenerateDistanceFieldAsIfTwoSided boolean
---@field bSupportFaceRemap boolean
---@field MinLightmapResolution int32
---@field SrcLightmapIndex int32
---@field DstLightmapIndex int32
---@field BuildScale3D FVector
---@field DistanceFieldResolutionScale float
---@field DistanceFieldReplacementMesh TSoftObjectPtr<UStaticMesh>
---@field MaxLumenMeshCards int32
---@field bImportSkeletalMeshes boolean
---@field SkeletalMeshImportContentType EInterchangeSkeletalMeshContentType
---@field LastSkeletalMeshImportContentType EInterchangeSkeletalMeshContentType
---@field CombineSkeletalMeshesBehavior EInterchangeCombineSkeletalMeshesBehavior
---@field bImportMorphTargets boolean
---@field bMergeMorphTargetsWithSameName boolean
---@field bImportVertexAttributes boolean
---@field bUpdateSkeletonReferencePose boolean
---@field bCreatePhysicsAsset boolean
---@field PhysicsAsset TSoftObjectPtr<UPhysicsAsset>
---@field bUseHighPrecisionSkinWeights boolean
---@field ThresholdPosition float
---@field ThresholdTangentNormal float
---@field ThresholdUV float
---@field MorphThresholdPosition float
---@field BoneInfluenceLimit int32
---@field bImportGeometryCaches boolean
---@field bFlattenTracks boolean
---@field CompressedPositionPrecision float
---@field CompressedTextureCoordinatesNumberOfBits int32
---@field bOverrideTimeRange boolean
---@field FrameStart int32
---@field FrameEnd int32
---@field MotionVectors EInterchangeMotionVectorsHandling
---@field bApplyConstantTopologyOptimizations boolean
---@field bStoreImportedVertexNumbers boolean
---@field bOptimizeIndexBuffers boolean
local UInterchangeGenericMeshPipeline = {}



---@class UInterchangeGenericTexturePipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field bImportTextures boolean
---@field AssetName FString
---@field bAllowNonPowerOfTwo boolean
---@field BaseNodeContainer UInterchangeBaseNodeContainer
local UInterchangeGenericTexturePipeline = {}



---@class UInterchangeMaterialXPipeline : UInterchangePipelineBase
---@field bVolumetricMaterial boolean
---@field bRecomputeNormals boolean
local UInterchangeMaterialXPipeline = {}



---@class UInterchangePipelineMeshesUtilities : UObject
local UInterchangePipelineMeshesUtilities = {}

---@param Context FInterchangePipelineMeshesUtilitiesContext
function UInterchangePipelineMeshesUtilities:SetContext(Context) end
---@param MeshInstanceUid FString
function UInterchangePipelineMeshesUtilities:IsValidMeshInstanceUid(MeshInstanceUid) end
---@param MeshGeometryUid FString
function UInterchangePipelineMeshesUtilities:IsValidMeshGeometryUid(MeshGeometryUid) end
---@param MeshInstanceUid FString
function UInterchangePipelineMeshesUtilities:GetMeshInstanceSkeletonRootUid(MeshInstanceUid) end
---@param MeshInstanceUid FString
function UInterchangePipelineMeshesUtilities:GetMeshInstanceByUid(MeshInstanceUid) end
---@param MeshGeometryUid FString
function UInterchangePipelineMeshesUtilities:GetMeshGeometrySkeletonRootUid(MeshGeometryUid) end
---@param MeshGeometryUid FString
function UInterchangePipelineMeshesUtilities:GetMeshGeometryByUid(MeshGeometryUid) end
---@param MeshInstanceUids TArray<FString>
---@param bAllowNotVisibles boolean
function UInterchangePipelineMeshesUtilities:GetAllStaticMeshInstance(MeshInstanceUids, bAllowNotVisibles) end
---@param MeshGeometryUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllStaticMeshGeometry(MeshGeometryUids) end
---@param MeshInstanceUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllSkinnedMeshInstance(MeshInstanceUids) end
---@param MeshGeometryUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllSkinnedMeshGeometry(MeshGeometryUids) end
---@param MeshGeometryUid FString
---@param MeshInstanceUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllMeshInstanceUidsUsingMeshGeometryUid(MeshGeometryUid, MeshInstanceUids) end
---@param MeshInstanceUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllMeshInstanceUids(MeshInstanceUids) end
---@param MeshGeometryUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllMeshGeometryNotInstanced(MeshGeometryUids) end
---@param MeshGeometryUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllMeshGeometry(MeshGeometryUids) end
---@param MeshInstanceUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllGeometryCacheInstance(MeshInstanceUids) end
---@param MeshGeometryUids TArray<FString>
function UInterchangePipelineMeshesUtilities:GetAllGeometryCacheGeometry(MeshGeometryUids) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
function UInterchangePipelineMeshesUtilities:CreateInterchangePipelineMeshesUtilities(BaseNodeContainer) end


---@class UInterchangeSparseVolumeTexturePipeline : UInterchangePipelineBase
---@field PipelineDisplayName FString
---@field bImportSparseVolumeTextures boolean
---@field bImportAnimatedSparseVolumeTextures boolean
---@field AssetName FString
---@field BaseNodeContainer UInterchangeBaseNodeContainer
local UInterchangeSparseVolumeTexturePipeline = {}



---@class UMaterialXPipelineSettings : UDeveloperSettings
---@field PredefinedSurfaceShaders TMap<EInterchangeMaterialXShaders, FSoftObjectPath>
---@field PredefinedBSDF TMap<EInterchangeMaterialXBSDF, FSoftObjectPath>
---@field PredefinedEDF TMap<EInterchangeMaterialXEDF, FSoftObjectPath>
---@field PredefinedVDF TMap<EInterchangeMaterialXVDF, FSoftObjectPath>
local UMaterialXPipelineSettings = {}



