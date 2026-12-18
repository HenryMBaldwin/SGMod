---@meta

---@class ACustomizableSkeletalMeshActor : ASkeletalMeshActor
---@field CustomizableSkeletalComponents TArray<UCustomizableSkeletalComponent>
---@field SkeletalMeshComponents TArray<USkeletalMeshComponent>
---@field DebugMaterial UMaterialInterface
---@field Private UCustomizableSkeletalMeshActorPrivate
local ACustomizableSkeletalMeshActor = {}

---@param Instance UCustomizableObjectInstance
function ACustomizableSkeletalMeshActor:SwitchComponentsMaterials(Instance) end
---@param InDebugMaterial UMaterialInterface
function ACustomizableSkeletalMeshActor:SetDebugMaterial(InDebugMaterial) end
---@param ComponentName FName
function ACustomizableSkeletalMeshActor:GetSkeletalMeshComponent(ComponentName) end
function ACustomizableSkeletalMeshActor:GetCustomizableObjectInstance() end
---@param bEnableDebugMaterial boolean
function ACustomizableSkeletalMeshActor:EnableDebugMaterial(bEnableDebugMaterial) end


---@class FAnimBpGeneratedPhysicsAssets
---@field AnimInstancePropertyIndexAndPhysicsAssets TArray<FAnimInstanceOverridePhysicsAsset>
local FAnimBpGeneratedPhysicsAssets = {}



---@class FAnimBpOverridePhysicsAssetsInfo
---@field AnimInstanceClass TSoftClassPtr<UAnimInstance>
---@field PropertyIndex int32
local FAnimBpOverridePhysicsAssetsInfo = {}



---@class FAnimInstanceOverridePhysicsAsset
---@field PropertyIndex int32
---@field PhysicsAsset UPhysicsAsset
local FAnimInstanceOverridePhysicsAsset = {}



---@class FBakedResourceData
---@field SaveType EPackageSaveResolutionType
---@field AssetPath FString
---@field Prefix FString
---@field UserGivenName FString
---@field ComponentName FString
---@field ResourceName FString
---@field UniqueAssetNameSuffix FString
local FBakedResourceData = {}



---@class FBakingConfiguration
---@field OutputPath FString
---@field OutputFilesBaseName FString
---@field bExportAllResourcesOnBake boolean
---@field bGenerateConstantMaterialInstancesOnBake boolean
---@field bReplaceRestrictedCharacters boolean
---@field SkeletalMeshAssetPrefix FString
---@field SkeletonAssetPrefix FString
---@field PhysicsAssetPrefix FString
---@field TextureAssetPrefix FString
---@field MaterialAssetPrefix FString
---@field MaterialInstanceAssetPrefix FString
---@field MaterialDynamicInstanceAssetPrefix FString
---@field MaterialConstantInstanceAssetPrefix FString
---@field OnBakeOperationCompletedCallback FBakingConfigurationOnBakeOperationCompletedCallback
local FBakingConfiguration = {}



---@class FCompilationOptions_DEPRECATED
---@field TextureCompression ECustomizableObjectTextureCompression
---@field OptimizationLevel int32
---@field EmbeddedDataBytesLimit uint64
local FCompilationOptions_DEPRECATED = {}



---@class FCompileCallbackParams
---@field bRequestFailed boolean
---@field bWarnings boolean
---@field bErrors boolean
---@field bSkipped boolean
---@field bCompiled boolean
local FCompileCallbackParams = {}



---@class FCompileParams
---@field bSkipIfCompiled boolean
---@field bSkipIfNotOutOfDate boolean
---@field bGatherReferences boolean
---@field bAsync boolean
---@field CompileOnlySelectedInstance UCustomizableObjectInstance
---@field OptimizationLevel ECustomizableObjectOptimizationLevel
---@field TextureCompression ECustomizableObjectTextureCompression
---@field Callback FCompileParamsCallback
local FCompileParams = {}



---@class FCustomizableInstanceComponentData
---@field OverrideMaterials TArray<UMaterialInterface>
---@field OverlayMaterial UMaterialInterface
---@field OverlayMaterials TArray<UMaterialInterface>
local FCustomizableInstanceComponentData = {}



---@class FCustomizableObjectAnimationSlot
---@field Name FName
---@field AnimInstance TSoftClassPtr<UAnimInstance>
local FCustomizableObjectAnimationSlot = {}



---@class FCustomizableObjectBoolParameterValue
---@field ParameterName FString
---@field ParameterValue boolean
---@field ID FGuid
local FCustomizableObjectBoolParameterValue = {}



---@class FCustomizableObjectExternalTypeParameterValue
---@field ParameterName FString
---@field ParameterValue FInstancedStruct
---@field ID FGuid
---@field ParameterRangeValues TArray<FInstancedStruct>
local FCustomizableObjectExternalTypeParameterValue = {}



---@class FCustomizableObjectFloatParameterValue
---@field ParameterName FString
---@field ParameterValue float
---@field ID FGuid
---@field ParameterRangeValues TArray<float>
local FCustomizableObjectFloatParameterValue = {}



---@class FCustomizableObjectIdPair
---@field CustomizableObjectGroupName FString
---@field CustomizableObjectName FString
local FCustomizableObjectIdPair = {}



---@class FCustomizableObjectInstanceBakeOutput
---@field bWasBakeSuccessful boolean
---@field SavedPackages TArray<FBakedResourceData>
local FCustomizableObjectInstanceBakeOutput = {}



---@class FCustomizableObjectInstanceDescriptor
---@field CustomizableObject UCustomizableObject
---@field BoolParameters TArray<FCustomizableObjectBoolParameterValue>
---@field IntParameters TArray<FCustomizableObjectIntParameterValue>
---@field FloatParameters TArray<FCustomizableObjectFloatParameterValue>
---@field TextureParameters TArray<FCustomizableObjectTextureParameterValue>
---@field SkeletalMeshParameters TArray<FCustomizableObjectSkeletalMeshParameterValue>
---@field MaterialParameters TArray<FCustomizableObjectMaterialParameterValue>
---@field VectorParameters TArray<FCustomizableObjectVectorParameterValue>
---@field ProjectorParameters TArray<FCustomizableObjectProjectorParameterValue>
---@field TransformParameters TArray<FCustomizableObjectTransformParameterValue>
---@field ExternalTypeParameters TArray<FCustomizableObjectExternalTypeParameterValue>
---@field State int32
local FCustomizableObjectInstanceDescriptor = {}



---@class FCustomizableObjectIntParameterValue
---@field ParameterName FString
---@field ParameterValueName FString
---@field ID FGuid
---@field ParameterRangeValueNames TArray<FString>
local FCustomizableObjectIntParameterValue = {}



---@class FCustomizableObjectMaterialParameterValue
---@field ParameterName FString
---@field ParameterValue UMaterialInterface
---@field ID FGuid
---@field ParameterRangeValues TArray<UMaterialInterface>
local FCustomizableObjectMaterialParameterValue = {}



---@class FCustomizableObjectProjector
---@field position FVector3f
---@field Direction FVector3f
---@field Up FVector3f
---@field Scale FVector3f
---@field ProjectionType ECustomizableObjectProjectorType
---@field Angle float
local FCustomizableObjectProjector = {}



---@class FCustomizableObjectProjectorParameterValue
---@field ParameterName FString
---@field Value FCustomizableObjectProjector
---@field ID FGuid
---@field RangeValues TArray<FCustomizableObjectProjector>
local FCustomizableObjectProjectorParameterValue = {}



---@class FCustomizableObjectSkeletalMeshParameterValue
---@field ParameterName FString
---@field ParameterValue USkeletalMesh
---@field ID FGuid
---@field ParameterRangeValues TArray<USkeletalMesh>
local FCustomizableObjectSkeletalMeshParameterValue = {}



---@class FCustomizableObjectTextureParameterValue
---@field ParameterName FString
---@field ParameterValue UTexture
---@field ID FGuid
---@field ParameterRangeValues TArray<UTexture>
local FCustomizableObjectTextureParameterValue = {}



---@class FCustomizableObjectTransformParameterValue
---@field ParameterName FString
---@field ParameterValue FTransform
---@field ID FGuid
local FCustomizableObjectTransformParameterValue = {}



---@class FCustomizableObjectVectorParameterValue
---@field ParameterName FString
---@field ParameterValue FLinearColor
---@field ID FGuid
local FCustomizableObjectVectorParameterValue = {}



---@class FFParameterOptionsTags
---@field Tags TArray<FString>
local FFParameterOptionsTags = {}



---@class FIntegerParameterOptionDataTable
---@field DataTables TSet<TSoftObjectPtr<UDataTable>>
local FIntegerParameterOptionDataTable = {}



---@class FIntegerParameterOptionKey
---@field ParameterName FString
---@field ParameterOption FString
local FIntegerParameterOptionKey = {}



---@class FIntegerParameterUIData
---@field ParamUIMetadata FMutableParamUIMetadata
local FIntegerParameterUIData = {}



---@class FMultilayerProjectorLayer
local FMultilayerProjectorLayer = {}


---@class FMutableLODSettings
---@field MinLOD FPerPlatformInt
---@field MinQualityLevelLOD FPerQualityLevelInt
local FMutableLODSettings = {}



---@class FMutableMeshComponentData
---@field Name FName
---@field ReferenceSkeletalMesh USkeletalMesh
local FMutableMeshComponentData = {}



---@class FMutableModelImageProperties
---@field TextureParameterName FString
---@field Filter TextureFilter
---@field SRGB boolean
---@field FlipGreenChannel boolean
---@field IsPassThrough boolean
---@field LODBias int32
---@field MipGenSettings TextureMipGenSettings
---@field LODGroup TextureGroup
---@field AddressX TextureAddress
---@field AddressY TextureAddress
local FMutableModelImageProperties = {}



---@class FMutableModelParameterProperties
---@field Type EMutableParameterType
---@field PossibleValues TArray<FMutableModelParameterValue>
local FMutableModelParameterProperties = {}



---@class FMutableModelParameterValue
---@field Name FString
---@field Value int32
local FMutableModelParameterValue = {}



---@class FMutableParamNameSet
local FMutableParamNameSet = {}


---@class FMutableParamUIMetadata : FMutableUIMetadata
---@field MinimumValue float
---@field MaximumValue float
---@field GameplayTags FGameplayTagContainer
local FMutableParamUIMetadata = {}



---@class FMutableParameterData
---@field ParamUIMetadata FMutableParamUIMetadata
---@field Type EMutableParameterType
---@field ArrayIntegerParameterOption TMap<FString, FIntegerParameterUIData>
---@field IntegerParameterGroupType ECustomizableObjectGroupType
local FMutableParameterData = {}



---@class FMutableRefSkeletalMeshData
---@field SkeletalMesh USkeletalMesh
---@field SoftSkeletalMesh TSoftObjectPtr<USkeletalMesh>
---@field SkeletalMeshLODSettings USkeletalMeshLODSettings
---@field Sockets TArray<FMutableRefSocket>
---@field Bounds FBoxSphereBounds
---@field Settings FMutableRefSkeletalMeshSettings
---@field Skeleton USkeleton
---@field PhysicsAsset UPhysicsAsset
---@field PostProcessAnimInst TSoftClassPtr<UAnimInstance>
---@field ShadowPhysicsAsset UPhysicsAsset
local FMutableRefSkeletalMeshData = {}



---@class FMutableRefSkeletalMeshSettings
---@field bEnablePerPolyCollision boolean
---@field DefaultUVChannelDensity float
local FMutableRefSkeletalMeshSettings = {}



---@class FMutableRefSocket
---@field SocketName FName
---@field BoneName FName
---@field RelativeLocation FVector
---@field RelativeRotation FRotator
---@field RelativeScale FVector
---@field bForceAlwaysAnimated boolean
local FMutableRefSocket = {}



---@class FMutableRemappedBone
---@field Name FName
---@field Hash uint32
local FMutableRemappedBone = {}



---@class FMutableStateData
---@field StateUIMetadata FMutableStateUIMetadata
---@field bLiveUpdateMode boolean
---@field bDisableMeshStreaming boolean
---@field bDisableTextureStreaming boolean
---@field ForcedParameterValues TMap<FString, FString>
local FMutableStateData = {}



---@class FMutableStateUIMetadata : FMutableUIMetadata
local FMutableStateUIMetadata = {}


---@class FMutableStreamableBlock
---@field FileId uint32
---@field Flags uint16
---@field Offset uint64
local FMutableStreamableBlock = {}



---@class FMutableUIMetadata
---@field ObjectFriendlyName FString
---@field UISectionName FString
---@field UIOrder int32
---@field UIThumbnail TSoftObjectPtr<UTexture2D>
---@field ExtraInformation TMap<FString, FString>
---@field ExtraAssets TMap<FString, TSoftObjectPtr<UObject>>
local FMutableUIMetadata = {}



---@class FParameterTags
---@field Tags TArray<FString>
---@field ParameterOptions TMap<FString, FFParameterOptionsTags>
local FParameterTags = {}



---@class FPendingReleaseMaterialsInfo
---@field Materials TArray<UMaterialInterface>
---@field TicksUntilRelease int32
local FPendingReleaseMaterialsInfo = {}



---@class FPreSetSkeletalMeshParams
---@field Instance UCustomizableObjectInstance
---@field SkeletalMesh USkeletalMesh
local FPreSetSkeletalMeshParams = {}



---@class FUpdateContext
---@field UpdateResult EUpdateResult
---@field Instance UCustomizableObjectInstance
local FUpdateContext = {}



---@class UCustomizableInstancePrivate : UObject
---@field SkeletalMeshes TMap<FName, USkeletalMesh>
---@field Materials TArray<UMaterialInterface>
---@field Textures TArray<UTexture>
---@field ExtensionData TArray<UObject>
---@field bKeepOwnershipOfGeneratedResources boolean
---@field ComponentsData TArray<FCustomizableInstanceComponentData>
---@field AnimBpPhysicsAssets TMap<TSubclassOf<UAnimInstance>, FAnimBpGeneratedPhysicsAssets>
---@field CommittedDescriptor FCustomizableObjectInstanceDescriptor
local UCustomizableInstancePrivate = {}



---@class UCustomizableObject : UObject
---@field LODSettings FMutableLODSettings
---@field bEnableUseRefSkeletalMeshAsPlaceholder boolean
---@field bEnableMeshCache boolean
---@field CustomizableObjectClassTags TArray<FString>
---@field PopulationClassTags TArray<FString>
---@field CustomizableObjectParametersTags TMap<FString, FParameterTags>
---@field Private UCustomizableObjectPrivate
local UCustomizableObject = {}

---@param InParameterName FString
function UCustomizableObject:IsParameterMultidimensional(InParameterName) end
function UCustomizableObject:IsLoading() end
function UCustomizableObject:IsCompiled() end
---@param ParameterName FString
function UCustomizableObject:GetVectorParameterDefaultValue(ParameterName) end
---@param ParameterName FString
function UCustomizableObject:GetTransformParameterDefaultValue(ParameterName) end
---@param InParameterName FString
function UCustomizableObject:GetTextureParameterDefaultValue(InParameterName) end
---@param StateName FString
function UCustomizableObject:GetStateUIMetadata(StateName) end
---@param StateName FString
---@param ParameterIndex int32
function UCustomizableObject:GetStateParameterName(StateName, ParameterIndex) end
---@param StateName FString
function UCustomizableObject:GetStateParameterCount(StateName) end
---@param StateIndex int32
function UCustomizableObject:GetStateName(StateIndex) end
function UCustomizableObject:GetStateCount() end
---@param ParameterName FString
function UCustomizableObject:GetSkeletalMeshParameterDefaultValue(ParameterName) end
---@param ComponentName FName
function UCustomizableObject:GetSkeletalMeshComponentReferenceSkeletalMesh(ComponentName) end
---@param ParameterName FString
function UCustomizableObject:GetProjectorParameterDefaultValue(ParameterName) end
---@param ParamName FString
function UCustomizableObject:GetParameterUIMetadata(ParamName) end
---@param Name FString
function UCustomizableObject:GetParameterTypeByName(Name) end
---@param ParamIndex int32
function UCustomizableObject:GetParameterName(ParamIndex) end
function UCustomizableObject:GetParameterCount() end
---@param ParameterName FString
function UCustomizableObject:GetMaterialParameterDefaultValue(ParameterName) end
---@param ParameterName FString
function UCustomizableObject:GetFloatParameterDefaultValue(ParameterName) end
---@param ParamName FString
---@param OptionName FString
function UCustomizableObject:GetEnumParameterValueUIMetadata(ParamName, OptionName) end
---@param ParameterName FString
---@param ValueIndex int32
function UCustomizableObject:GetEnumParameterValue(ParameterName, ValueIndex) end
---@param ParameterName FString
function UCustomizableObject:GetEnumParameterNumValues(ParameterName) end
---@param ParamName FString
function UCustomizableObject:GetEnumParameterGroupType(ParamName) end
---@param ParameterName FString
function UCustomizableObject:GetEnumParameterDefaultValue(ParameterName) end
---@param ComponentIndex int32
function UCustomizableObject:GetComponentName(ComponentIndex) end
---@param Name FName
function UCustomizableObject:GetComponentMeshReferenceSkeletalMesh(Name) end
function UCustomizableObject:GetComponentCount() end
---@param ParameterName FString
function UCustomizableObject:GetColorParameterDefaultValue(ParameterName) end
---@param ParameterName FString
function UCustomizableObject:GetBoolParameterDefaultValue(ParameterName) end
function UCustomizableObject:CreateInstance() end
---@param ParameterName FString
function UCustomizableObject:ContainsParameter(ParameterName) end
---@param ParameterName FString
---@param Value FString
function UCustomizableObject:ContainsEnumParameterValue(ParameterName, Value) end
---@param Params FCompileParams
function UCustomizableObject:Compile(Params) end


---@class UCustomizableObjectExtension : UObject
local UCustomizableObjectExtension = {}


---@class UCustomizableObjectInstance : UObject
---@field UpdatedDelegate FCustomizableObjectInstanceUpdatedDelegate
---@field Descriptor FCustomizableObjectInstanceDescriptor
---@field PrivateData UCustomizableInstancePrivate
---@field CustomizableObject UCustomizableObject
---@field BoolParameters TArray<FCustomizableObjectBoolParameterValue>
---@field IntParameters TArray<FCustomizableObjectIntParameterValue>
---@field FloatParameters TArray<FCustomizableObjectFloatParameterValue>
---@field TextureParameters TArray<FCustomizableObjectTextureParameterValue>
---@field VectorParameters TArray<FCustomizableObjectVectorParameterValue>
---@field ProjectorParameters TArray<FCustomizableObjectProjectorParameterValue>
local UCustomizableObjectInstance = {}

---@param Callback FUpdateSkeletalMeshAsyncResultCallback
---@param bIgnoreCloseDist boolean
---@param bForceHighPriority boolean
function UCustomizableObjectInstance:UpdateSkeletalMeshAsyncResult(Callback, bIgnoreCloseDist, bForceHighPriority) end
---@param bIgnoreCloseDist boolean
---@param bForceHighPriority boolean
function UCustomizableObjectInstance:UpdateSkeletalMeshAsync(bIgnoreCloseDist, bForceHighPriority) end
---@param VectorParamName FString
---@param VectorValue FVector4f
function UCustomizableObjectInstance:SetVectorParameterSelectedOption(VectorParamName, VectorValue) end
---@param TransformParamName FString
---@param TransformValue FTransform
function UCustomizableObjectInstance:SetTransformParameterSelectedOption(TransformParamName, TransformValue) end
---@param TextureParamName FString
---@param TextureValue UTexture
---@param RangeIndex int32
function UCustomizableObjectInstance:SetTextureParameterSelectedOption(TextureParamName, TextureValue, RangeIndex) end
---@param SkeletalMeshParamName FString
---@param SkeletalMeshValue USkeletalMesh
---@param RangeIndex int32
function UCustomizableObjectInstance:SetSkeletalMeshParameterSelectedOption(SkeletalMeshParamName, SkeletalMeshValue, RangeIndex) end
---@param bReplaceEnabled boolean
function UCustomizableObjectInstance:SetReplacePhysicsAssets(bReplaceEnabled) end
---@param InStream FRandomStream
function UCustomizableObjectInstance:SetRandomValuesFromStream(InStream) end
function UCustomizableObjectInstance:SetRandomValues() end
---@param ProjectorParamName FString
---@param OutPos FVector
---@param OutDirection FVector
---@param OutUp FVector
---@param OutScale FVector
---@param OutAngle float
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorValue(ProjectorParamName, OutPos, OutDirection, OutUp, OutScale, OutAngle, RangeIndex) end
---@param ProjectorParamName FString
---@param Up FVector
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorUp(ProjectorParamName, Up, RangeIndex) end
---@param ProjectorParamName FString
---@param Scale FVector
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorScale(ProjectorParamName, Scale, RangeIndex) end
---@param ProjectorParamName FString
---@param Pos FVector
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorPosition(ProjectorParamName, Pos, RangeIndex) end
---@param ProjectorParamName FString
---@param ProjectorValue FCustomizableObjectProjector
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorParameterSelectedOption(ProjectorParamName, ProjectorValue, RangeIndex) end
---@param ProjectorParamName FString
---@param Direction FVector
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorDirection(ProjectorParamName, Direction, RangeIndex) end
---@param ProjectorParamName FString
---@param Angle float
---@param RangeIndex int32
function UCustomizableObjectInstance:SetProjectorAngle(ProjectorParamName, Angle, RangeIndex) end
---@param InObject UCustomizableObject
function UCustomizableObjectInstance:SetObject(InObject) end
---@param MaterialParamName FString
---@param MaterialValue UMaterialInterface
---@param RangeIndex int32
function UCustomizableObjectInstance:SetMaterialParameterSelectedOption(MaterialParamName, MaterialValue, RangeIndex) end
---@param bEnabled boolean
function UCustomizableObjectInstance:SetKeepOwnershipOfGeneratedResources(bEnabled) end
---@param ParamName FString
---@param SelectedOptionName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:SetIntParameterSelectedOption(ParamName, SelectedOptionName, RangeIndex) end
---@param FloatParamName FString
---@param FloatValue float
---@param RangeIndex int32
function UCustomizableObjectInstance:SetFloatParameterSelectedOption(FloatParamName, FloatValue, RangeIndex) end
---@param ExternalTypeParamName FString
---@param ExternalTypeValue FInstancedStruct
---@param RangeIndex int32
function UCustomizableObjectInstance:SetExternalTypeParameterSelectedOption(ExternalTypeParamName, ExternalTypeValue, RangeIndex) end
---@param ParamName FString
---@param SelectedOptionName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:SetEnumParameterSelectedOption(ParamName, SelectedOptionName, RangeIndex) end
function UCustomizableObjectInstance:SetDefaultValues() end
---@param ParamName FString
function UCustomizableObjectInstance:SetDefaultValue(ParamName) end
---@param StateName FString
function UCustomizableObjectInstance:SetCurrentState(StateName) end
---@param ColorParamName FString
---@param ColorValue FLinearColor
function UCustomizableObjectInstance:SetColorParameterSelectedOption(ColorParamName, ColorValue) end
---@param Value boolean
function UCustomizableObjectInstance:SetBuildParameterRelevancy(Value) end
---@param BoolParamName FString
---@param BoolValue boolean
function UCustomizableObjectInstance:SetBoolParameterSelectedOption(BoolParamName, BoolValue) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:RemoveValueFromProjectorRange(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:RemoveValueFromIntRange(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:RemoveValueFromFloatRange(ParamName, RangeIndex) end
---@param ProjectorParamName FName
---@param Index int32
---@param Layer FMultilayerProjectorLayer
function UCustomizableObjectInstance:MultilayerProjectorUpdateLayer(ProjectorParamName, Index, Layer) end
---@param ProjectorParamName FName
---@param Index int32
function UCustomizableObjectInstance:MultilayerProjectorRemoveLayerAt(ProjectorParamName, Index) end
---@param ProjectorParamName FName
function UCustomizableObjectInstance:MultilayerProjectorNumLayers(ProjectorParamName) end
---@param ProjectorParamName FName
---@param Index int32
function UCustomizableObjectInstance:MultilayerProjectorGetLayer(ProjectorParamName, Index) end
---@param ProjectorParamName FName
---@param Index int32
function UCustomizableObjectInstance:MultilayerProjectorCreateLayer(ProjectorParamName, Index) end
---@param ParamName FString
function UCustomizableObjectInstance:IsParameterRelevant(ParamName) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:IsParameterDirty(ParamName, RangeIndex) end
function UCustomizableObjectInstance:HasAnySkeletalMesh() end
function UCustomizableObjectInstance:HasAnyParameters() end
---@param VectorParamName FString
function UCustomizableObjectInstance:GetVectorParameterSelectedOption(VectorParamName) end
---@param TransformParamName FString
function UCustomizableObjectInstance:GetTransformParameterSelectedOption(TransformParamName) end
---@param ParamName FString
function UCustomizableObjectInstance:GetTextureValueRange(ParamName) end
---@param TextureParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetTextureParameterSelectedOption(TextureParamName, RangeIndex) end
---@param SkeletalMeshParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetSkeletalMeshParameterSelectedOption(SkeletalMeshParamName, RangeIndex) end
---@param ComponentName FName
function UCustomizableObjectInstance:GetSkeletalMeshComponentSkeletalMesh(ComponentName) end
---@param ComponentName FName
function UCustomizableObjectInstance:GetSkeletalMeshComponentOverrideMaterials(ComponentName) end
---@param ParamName FString
function UCustomizableObjectInstance:GetProjectorValueRange(ParamName) end
---@param ProjectorParamName FString
---@param OutPos FVector
---@param OutDirection FVector
---@param OutUp FVector
---@param OutScale FVector
---@param OutAngle float
---@param OutType ECustomizableObjectProjectorType
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorValue(ProjectorParamName, OutPos, OutDirection, OutUp, OutScale, OutAngle, OutType, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorUp(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorScale(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorPosition(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorParameterType(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorParameterSelectedOption(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorDirection(ParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetProjectorAngle(ParamName, RangeIndex) end
---@param ComponentName FName
function UCustomizableObjectInstance:GetMergedAssetUserData(ComponentName) end
---@param MaterialParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetMaterialParameterSelectedOption(MaterialParamName, RangeIndex) end
---@param ParamName FString
function UCustomizableObjectInstance:GetIntValueRange(ParamName) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetIntParameterSelectedOption(ParamName, RangeIndex) end
---@param ParamName FString
function UCustomizableObjectInstance:GetFloatValueRange(ParamName) end
---@param FloatParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetFloatParameterSelectedOption(FloatParamName, RangeIndex) end
---@param ExternalTypeParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetExternalTypeParameterSelectedOption(ExternalTypeParamName, RangeIndex) end
---@param ParamName FString
---@param RangeIndex int32
function UCustomizableObjectInstance:GetEnumParameterSelectedOption(ParamName, RangeIndex) end
function UCustomizableObjectInstance:GetCustomizableObject() end
function UCustomizableObjectInstance:GetCurrentState() end
function UCustomizableObjectInstance:GetComponentNames() end
---@param ComponentName FName
function UCustomizableObjectInstance:GetComponentMeshSkeletalMesh(ComponentName) end
---@param ColorParamName FString
function UCustomizableObjectInstance:GetColorParameterSelectedOption(ColorParamName) end
function UCustomizableObjectInstance:GetBuildParameterRelevancy() end
---@param BoolParamName FString
function UCustomizableObjectInstance:GetBoolParameterSelectedOption(BoolParamName) end
---@param ComponentName FName
---@param Slot FName
function UCustomizableObjectInstance:GetAnimBP(ComponentName, Slot) end
function UCustomizableObjectInstance:GetAnimationGameplayTags() end
---@param ComponentName FName
---@param Delegate FForEachComponentAnimInstanceDelegate
function UCustomizableObjectInstance:ForEachComponentAnimInstance(ComponentName, Delegate) end
---@param Instance UCustomizableObjectInstance
function UCustomizableObjectInstance:CopyParametersFromInstance(Instance) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsVectorParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsTransformParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsTextureParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsSkeletalMeshParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsProjectorParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsMaterialParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsIntParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsFloatParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsExternalTypeParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsEnumParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsColorParameter(ParameterName) end
---@param ParameterName FString
function UCustomizableObjectInstance:ContainsBoolParameter(ParameterName) end
---@param Outer UObject
function UCustomizableObjectInstance:CloneStatic(Outer) end
function UCustomizableObjectInstance:Clone() end
---@param ParamName FString
function UCustomizableObjectInstance:AddValueToProjectorRange(ParamName) end
---@param ParamName FString
function UCustomizableObjectInstance:AddValueToIntRange(ParamName) end
---@param ParamName FString
function UCustomizableObjectInstance:AddValueToFloatRange(ParamName) end


---@class UCustomizableObjectInstanceUsage : UObject
---@field UsedSkeletalMeshComponent TWeakObjectPtr<USkeletalMeshComponent>
---@field UsedCustomizableObjectInstance UCustomizableObjectInstance
---@field UsedComponentName FName
---@field bUsedSkipSetReferenceSkeletalMesh boolean
---@field bUsedSkipSetSkeletalMeshOnAttach boolean
---@field Private UCustomizableObjectInstanceUsagePrivate
local UCustomizableObjectInstanceUsage = {}

---@param Callback FUpdateSkeletalMeshAsyncResultCallback
---@param bIgnoreCloseDist boolean
---@param bForceHighPriority boolean
function UCustomizableObjectInstanceUsage:UpdateSkeletalMeshAsyncResult(Callback, bIgnoreCloseDist, bForceHighPriority) end
---@param bNeverSkipUpdate boolean
---@param bIgnoreCloseDist boolean
---@param bForceHighPriority boolean
function UCustomizableObjectInstanceUsage:UpdateSkeletalMeshAsync(bNeverSkipUpdate, bIgnoreCloseDist, bForceHighPriority) end
---@param bSkip boolean
function UCustomizableObjectInstanceUsage:SetSkipSetSkeletalMeshOnAttach(bSkip) end
---@param bSkip boolean
function UCustomizableObjectInstanceUsage:SetSkipSetReferenceSkeletalMesh(bSkip) end
---@param CustomizableObjectInstance UCustomizableObjectInstance
function UCustomizableObjectInstanceUsage:SetCustomizableObjectInstance(CustomizableObjectInstance) end
---@param Name FName
function UCustomizableObjectInstanceUsage:SetComponentName(Name) end
function UCustomizableObjectInstanceUsage:GetSkipSetReferenceSkeletalMesh() end
function UCustomizableObjectInstanceUsage:GetCustomizableObjectInstance() end
function UCustomizableObjectInstanceUsage:GetComponentName() end
function UCustomizableObjectInstanceUsage:GetAttachParent() end
---@param SkeletalMeshComponent USkeletalMeshComponent
function UCustomizableObjectInstanceUsage:AttachTo(SkeletalMeshComponent) end


---@class UCustomizableObjectInstanceUsagePrivate : UObject
local UCustomizableObjectInstanceUsagePrivate = {}


---@class UCustomizableObjectInstanceUserData : UAssetUserData
---@field AnimationGameplayTag FGameplayTagContainer
---@field AnimationSlots TArray<FCustomizableObjectAnimationSlot>
local UCustomizableObjectInstanceUserData = {}

---@param InstanceTags FGameplayTagContainer
function UCustomizableObjectInstanceUserData:SetAnimationGameplayTags(InstanceTags) end
function UCustomizableObjectInstanceUserData:GetAnimationGameplayTags() end


---@class UCustomizableObjectPrivate : UObject
---@field ModelStreamableData UModelStreamableData
---@field ModelResources UModelResources
---@field ParameterProperties TArray<FMutableModelParameterProperties>
---@field ReferencedObjects UModelResources
local UCustomizableObjectPrivate = {}



---@class UCustomizableObjectSkeletalMesh : USkeletalMesh
local UCustomizableObjectSkeletalMesh = {}


---@class UCustomizableObjectSystem : UObject
---@field Private UCustomizableObjectSystemPrivate
local UCustomizableObjectSystem = {}

---@param KiloBytes int32
function UCustomizableObjectSystem:SetWorkingMemory(KiloBytes) end
---@param Distance float
function UCustomizableObjectSystem:SetInstanceGenerationRange(Distance) end
---@param bActive boolean
function UCustomizableObjectSystem:SetGenerateInstancesWithinRange(bActive) end
---@param InCentralActor AActor
function UCustomizableObjectSystem:RemoveViewCenter(InCentralActor) end
---@param Instance UCustomizableObjectInstance
function UCustomizableObjectSystem:IsUpdating(Instance) end
---@param UpdateResult EUpdateResult
function UCustomizableObjectSystem:IsUpdateResultValid(UpdateResult) end
function UCustomizableObjectSystem:GetWorkingMemory() end
function UCustomizableObjectSystem:GetTotalInstances() end
function UCustomizableObjectSystem:GetTextureMemoryUsed() end
function UCustomizableObjectSystem:GetPluginVersion() end
function UCustomizableObjectSystem:GetNumPendingInstances() end
function UCustomizableObjectSystem:GetNumInstances() end
function UCustomizableObjectSystem:GetInstanceChecked() end
function UCustomizableObjectSystem:GetInstance() end
function UCustomizableObjectSystem:GetAverageBuildTime() end
function UCustomizableObjectSystem:ClearViewCenters() end
---@param InCentralActor AActor
function UCustomizableObjectSystem:AddViewCenter(InCentralActor) end


---@class UCustomizableObjectSystemPrivate : UObject
local UCustomizableObjectSystemPrivate = {}


---@class UCustomizableSkeletalComponent : USceneComponent
---@field ComponentIndex int32
---@field CustomizableObjectInstance UCustomizableObjectInstance
---@field ComponentName FName
---@field bSkipSetReferenceSkeletalMesh boolean
---@field bSkipSetSkeletalMeshOnAttach boolean
---@field Private UCustomizableSkeletalComponentPrivate
local UCustomizableSkeletalComponent = {}

---@param Callback FUpdateSkeletalMeshAsyncResultCallback
---@param bIgnoreCloseDist boolean
---@param bForceHighPriority boolean
function UCustomizableSkeletalComponent:UpdateSkeletalMeshAsyncResult(Callback, bIgnoreCloseDist, bForceHighPriority) end
---@param bForceUpdate boolean
function UCustomizableSkeletalComponent:UpdateSkeletalMeshAsync(bForceUpdate) end
---@param bSkip boolean
function UCustomizableSkeletalComponent:SetSkipSetSkeletalMeshOnAttach(bSkip) end
---@param bSkip boolean
function UCustomizableSkeletalComponent:SetSkipSetReferenceSkeletalMesh(bSkip) end
---@param Instance UCustomizableObjectInstance
function UCustomizableSkeletalComponent:SetCustomizableObjectInstance(Instance) end
---@param Name FName
function UCustomizableSkeletalComponent:SetComponentName(Name) end
function UCustomizableSkeletalComponent:GetInstanceUsage() end
function UCustomizableSkeletalComponent:GetCustomizableObjectInstance() end
function UCustomizableSkeletalComponent:GetComponentName() end


---@class UCustomizableSkeletalComponentPrivate : UObject
---@field InstanceUsage UCustomizableObjectInstanceUsage
local UCustomizableSkeletalComponentPrivate = {}



---@class UCustomizableSkeletalMeshActorPrivate : UObject
local UCustomizableSkeletalMeshActorPrivate = {}


---@class UDGGUI : UUserWidget
local UDGGUI = {}

---@param CustomizableObjectInstanceUsage UCustomizableObjectInstanceUsage
function UDGGUI:SetCustomizableObjectInstanceUsage(CustomizableObjectInstanceUsage) end
function UDGGUI:GetCustomizableObjectInstanceUsage() end


---@class UModelResources : UObject
---@field ReferenceSkeletalMeshesData TArray<FMutableRefSkeletalMeshData>
---@field PassthroughObjects TMap<uint32, TSoftObjectPtr<UObject>>
---@field AnimBPs TArray<TSoftClassPtr<UAnimInstance>>
---@field AnimBpOverridePhysiscAssetsInfo TArray<FAnimBpOverridePhysicsAssetsInfo>
---@field ImageProperties TArray<FMutableModelImageProperties>
---@field ParameterUIDataMap TMap<FString, FMutableParameterData>
---@field StateUIDataMap TMap<FString, FMutableStateData>
---@field bAllowClothingPhysicsEditsPropagation boolean
---@field ExternalOperations TMap<uint32, FInstancedStruct>
---@field ExternalOperationVersions TMap<UScriptStruct, uint32>
---@field ComponentNamesPerObjectComponent TArray<FName>
---@field TextureParameterDefaultValues TMap<FString, UTexture>
---@field SkeletalMeshParameterDefaultValues TMap<FString, USkeletalMesh>
---@field MaterialParameterDefaultValues TMap<FString, UMaterialInterface>
---@field ExternalTypeParameterDefaultValues TMap<FString, FInstancedStruct>
---@field ExternalTypeParameterTypes TMap<FString, UScriptStruct>
---@field ReleaseVersion FString
---@field CodeVersion int32
local UModelResources = {}



---@class UModelStreamableData : UObject
local UModelStreamableData = {}


---@class UMutableTextureMipDataProviderFactory : UTextureMipDataProviderFactory
---@field CustomizableObjectInstance UCustomizableObjectInstance
local UMutableTextureMipDataProviderFactory = {}



