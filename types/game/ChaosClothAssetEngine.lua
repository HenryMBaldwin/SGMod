---@meta

---@class FChaosClothAssetLodTransitionDataCache
local FChaosClothAssetLodTransitionDataCache = {}


---@class FChaosClothComponentEndTickFunction : FTickFunction
local FChaosClothComponentEndTickFunction = {}


---@class FChaosClothComponentInstanceData : FSceneComponentInstanceData
---@field Asset UChaosClothAssetBase
local FChaosClothComponentInstanceData = {}



---@class FChaosClothSimulationLodModel
---@field Positions TArray<FVector3f>
---@field Normals TArray<FVector3f>
---@field Indices TArray<uint32>
---@field BoneData TArray<FClothVertBoneData>
---@field RequiredExtraBoneIndices TArray<uint16>
---@field PatternPositions TArray<FVector2f>
---@field PatternIndices TArray<uint32>
---@field PatternToWeldedIndices TArray<uint32>
---@field TetherData FClothTetherData
local FChaosClothSimulationLodModel = {}



---@class FChaosClothSimulationModel
---@field ClothSimulationLodModels TArray<FChaosClothSimulationLodModel>
---@field UsedBoneNames TArray<FName>
---@field UsedBoneIndices TArray<int32>
---@field ReferenceBoneIndex int32
local FChaosClothSimulationModel = {}



---@class FChaosClothSimulationProperties
---@field ClothOutfitInteractor UChaosClothAssetInteractor
local FChaosClothSimulationProperties = {}



---@class FClothAssetInteractorPropertyBag : FInstancedPropertyBag
local FClothAssetInteractorPropertyBag = {}


---@class UChaosClothAsset : UChaosClothAssetBase
---@field Skeleton USkeleton
---@field PhysicsAsset UPhysicsAsset
---@field bSmoothTransition boolean
---@field bUseMultipleInfluences boolean
---@field SkinningKernelRadius float
---@field AssetGuid FGuid
local UChaosClothAsset = {}



---@class UChaosClothAssetBase : USkinnedAsset
---@field DataflowInstance FDataflowInstance
---@field Materials TArray<FSkeletalMaterial>
---@field LODInfo TArray<FSkeletalMeshLODInfo>
---@field MinQualityLevelLOD FPerQualityLevelInt
---@field DisableBelowMinLodStripping FPerPlatformBool
---@field MinLOD FPerPlatformInt
---@field bSupportRayTracing boolean
---@field RayTracingMinLOD int32
---@field ShadowPhysicsAsset UPhysicsAsset
---@field OverlayMaterial UMaterialInterface
---@field OverlayMaterialMaxDrawDistance float
---@field bHasVertexColors boolean
---@field Bounds FBoxSphereBounds
local UChaosClothAssetBase = {}

---@param InMaxDrawDistance float
function UChaosClothAssetBase:SetOverlayMaterialMaxDrawDistance(InMaxDrawDistance) end
---@param NewOverlayMaterial UMaterialInterface
function UChaosClothAssetBase:SetOverlayMaterial(NewOverlayMaterial) end
function UChaosClothAssetBase:HasDataflow() end
function UChaosClothAssetBase:GetShadowPhysicsAsset() end
function UChaosClothAssetBase:GetOverlayMaterialMaxDrawDistance() end
function UChaosClothAssetBase:GetOverlayMaterial() end


---@class UChaosClothAssetInteractor : UClothingInteractor
local UChaosClothAssetInteractor = {}

---@param PropertyName FString
---@param LODIndex int32
---@param Value FVector2D
function UChaosClothAssetInteractor:SetWeightedFloatValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value FVector2D
function UChaosClothAssetInteractor:SetWeightedFloatPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertyName FString
---@param LODIndex int32
---@param Value FVector
function UChaosClothAssetInteractor:SetVectorValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value FVector
function UChaosClothAssetInteractor:SetVectorPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertyName FString
---@param LODIndex int32
---@param Value FString
function UChaosClothAssetInteractor:SetStringValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value FString
function UChaosClothAssetInteractor:SetStringPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertySet FClothAssetInteractorPropertyBag
---@param LODIndex int32
function UChaosClothAssetInteractor:SetPropertySet(PropertySet, LODIndex) end
---@param PropertyName FString
---@param LODIndex int32
---@param Value float
function UChaosClothAssetInteractor:SetLowFloatValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value float
function UChaosClothAssetInteractor:SetLowFloatPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertyName FString
---@param LODIndex int32
---@param Value int32
function UChaosClothAssetInteractor:SetIntValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value int32
function UChaosClothAssetInteractor:SetIntPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertyName FString
---@param LODIndex int32
---@param Value float
function UChaosClothAssetInteractor:SetHighFloatValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value float
function UChaosClothAssetInteractor:SetHighFloatPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertyName FString
---@param LODIndex int32
---@param Value float
function UChaosClothAssetInteractor:SetFloatValue(PropertyName, LODIndex, Value) end
---@param PropertyName FName
---@param LODIndex int32
---@param Value float
function UChaosClothAssetInteractor:SetFloatPropertyValue(PropertyName, LODIndex, Value) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue FVector2D
function UChaosClothAssetInteractor:GetWeightedFloatValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue FVector2D
function UChaosClothAssetInteractor:GetWeightedFloatPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue FVector
function UChaosClothAssetInteractor:GetVectorValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue FVector
function UChaosClothAssetInteractor:GetVectorPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue FString
function UChaosClothAssetInteractor:GetStringValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue FString
function UChaosClothAssetInteractor:GetStringPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue float
function UChaosClothAssetInteractor:GetLowFloatValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue float
function UChaosClothAssetInteractor:GetLowFloatPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue int32
function UChaosClothAssetInteractor:GetIntValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue int32
function UChaosClothAssetInteractor:GetIntPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue float
function UChaosClothAssetInteractor:GetHighFloatValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue float
function UChaosClothAssetInteractor:GetHighFloatPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FString
---@param LODIndex int32
---@param DefaultValue float
function UChaosClothAssetInteractor:GetFloatValue(PropertyName, LODIndex, DefaultValue) end
---@param PropertyName FName
---@param LODIndex int32
---@param DefaultValue float
function UChaosClothAssetInteractor:GetFloatPropertyValue(PropertyName, LODIndex, DefaultValue) end
---@param LODIndex int32
function UChaosClothAssetInteractor:GetAllPropertyNames(LODIndex) end
---@param LODIndex int32
function UChaosClothAssetInteractor:GetAllProperties(LODIndex) end


---@class UChaosClothAssetSKMClothingAsset : UClothingAssetBase
---@field Asset UChaosClothAssetBase
---@field ClothSimulationModelIndex int32
local UChaosClothAssetSKMClothingAsset = {}

function UChaosClothAssetSKMClothingAsset:GetClothSimulationModelIds() end


---@class UChaosClothAssetSKMClothingInteractor : UClothingInteractor
---@field ClothingAsset UChaosClothAssetSKMClothingAsset
local UChaosClothAssetSKMClothingInteractor = {}



---@class UChaosClothAssetSKMClothingSimulationFactory : UClothingSimulationFactory
local UChaosClothAssetSKMClothingSimulationFactory = {}


---@class UChaosClothAssetSKMClothingSimulationInteractor : UClothingSimulationInteractor
local UChaosClothAssetSKMClothingSimulationInteractor = {}


---@class UChaosClothComponent : USkinnedMeshComponent
---@field SimulationAsset FDataflowSimulationAsset
---@field BlendWeight float
---@field ClothGeometryScale float
---@field bUseAttachedParentAsPoseComponent boolean
---@field bWaitForParallelTask boolean
---@field bEnableSimulation boolean
---@field bSuspendSimulation boolean
---@field bBindToLeaderComponent boolean
---@field bTeleport boolean
---@field bReset boolean
---@field bCollideWithEnvironment boolean
---@field LeaderClothComponent TWeakObjectPtr<UChaosClothComponent>
---@field TeleportDistanceThreshold float
---@field TeleportRotationThreshold float
---@field ClothSimulationProperties TArray<FChaosClothSimulationProperties>
local UChaosClothComponent = {}

function UChaosClothComponent:SuspendSimulation() end
---@param Threshold float
function UChaosClothComponent:SetTeleportRotationThreshold(Threshold) end
---@param Threshold float
function UChaosClothComponent:SetTeleportDistanceThreshold(Threshold) end
---@param bInSimulateInEditor boolean
function UChaosClothComponent:SetSimulateInEditor(bInSimulateInEditor) end
---@param bEnable boolean
function UChaosClothComponent:SetEnableSimulation(bEnable) end
---@param bCollide boolean
function UChaosClothComponent:SetCollideWithEnvironment(bCollide) end
---@param InClothAsset UChaosClothAsset
function UChaosClothComponent:SetClothAsset(InClothAsset) end
---@param InAsset UChaosClothAssetBase
function UChaosClothComponent:SetAsset(InAsset) end
function UChaosClothComponent:ResumeSimulation() end
function UChaosClothComponent:ResetTeleportMode() end
---@param MorphTargetName FString
function UChaosClothComponent:ResetRestLengthsWithMorphTarget(MorphTargetName) end
function UChaosClothComponent:ResetConfigProperties() end
function UChaosClothComponent:ResetCollisionSources() end
---@param SourceComponent USkinnedMeshComponent
function UChaosClothComponent:RemoveCollisionSources(SourceComponent) end
---@param SourceComponent USkinnedMeshComponent
---@param SourcePhysicsAsset UPhysicsAsset
function UChaosClothComponent:RemoveCollisionSource(SourceComponent, SourcePhysicsAsset) end
function UChaosClothComponent:RecreateClothSimulationProxy() end
function UChaosClothComponent:IsSimulationSuspended() end
function UChaosClothComponent:IsSimulationEnabled() end
function UChaosClothComponent:GetTeleportRotationThreshold() end
function UChaosClothComponent:GetTeleportDistanceThreshold() end
function UChaosClothComponent:GetCollideWithEnvironment() end
---@param ModelIndex int32
---@param ClothSimulationModelName FName
function UChaosClothComponent:GetClothOutfitInteractor(ModelIndex, ClothSimulationModelName) end
function UChaosClothComponent:GetClothAsset() end
function UChaosClothComponent:GetAsset() end
function UChaosClothComponent:ForceNextUpdateTeleportAndReset() end
function UChaosClothComponent:ForceNextUpdateTeleport() end
---@param SourceComponent USkinnedMeshComponent
---@param SourcePhysicsAsset UPhysicsAsset
---@param bUseSphylsOnly boolean
function UChaosClothComponent:AddCollisionSource(SourceComponent, SourcePhysicsAsset, bUseSphylsOnly) end


---@class UClothAssetInteractorDataAsset : UDataAsset
---@field DefaultProperties FClothAssetInteractorPropertyBag
---@field PropertySets TMap<FName, FClothAssetInteractorPropertyBag>
local UClothAssetInteractorDataAsset = {}

function UClothAssetInteractorDataAsset:SynchronizePropertySets() end
---@param SetName FName
function UClothAssetInteractorDataAsset:GetPropertySet(SetName) end


---@class UClothAssetSkeletalMeshConverter : UObject
local UClothAssetSkeletalMeshConverter = {}


