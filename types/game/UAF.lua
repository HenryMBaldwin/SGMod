---@meta

---@class FAbstractSkeletonSet
---@field SetName FName
---@field ParentSetName FName
local FAbstractSkeletonSet = {}



---@class FAbstractSkeleton_AttributeBinding
---@field SetName FName
---@field Attribute FAnimationAttributeIdentifier
local FAbstractSkeleton_AttributeBinding = {}



---@class FAbstractSkeleton_BoneBinding
---@field SetName FName
---@field BoneName FName
local FAbstractSkeleton_BoneBinding = {}



---@class FAbstractSkeleton_LabelBinding
---@field Label FName
---@field BoneName FName
---@field SourceCollection UAbstractSkeletonLabelCollection
local FAbstractSkeleton_LabelBinding = {}



---@class FAnimNextActorComponentReferenceComponent : FUAFModuleInstanceComponent
---@field Component UActorComponent
---@field ComponentType TSubclassOf<UActorComponent>
local FAnimNextActorComponentReferenceComponent = {}



---@class FAnimNextActorLocatorFragment
local FAnimNextActorLocatorFragment = {}


---@class FAnimNextActorTransformComponent : FUAFModuleInstanceComponent
local FAnimNextActorTransformComponent = {}


---@class FAnimNextComponentLocatorFragment
---@field Path FSoftObjectPath
local FAnimNextComponentLocatorFragment = {}



---@class FAnimNextEntryPoint : FAnimNextTag
local FAnimNextEntryPoint = {}


---@class FAnimNextExecuteContext : FRigVMExecuteContext
local FAnimNextExecuteContext = {}


---@class FAnimNextFieldPath
---@field FieldPath TFieldPath<FProperty>
local FAnimNextFieldPath = {}



---@class FAnimNextFunctionReference
---@field FunctionGuid FGuid
---@field Object UObject
local FAnimNextFunctionReference = {}



---@class FAnimNextGraphLODPose
local FAnimNextGraphLODPose = {}


---@class FAnimNextGraphReferencePose
local FAnimNextGraphReferencePose = {}


---@class FAnimNextGraphState
---@field State FInstancedPropertyBag
---@field PublicParameterStartIndex int32
local FAnimNextGraphState = {}



---@class FAnimNextLODPose
local FAnimNextLODPose = {}


---@class FAnimNextModuleContextData : FUAFAssetContextData
local FAnimNextModuleContextData = {}


---@class FAnimNextModuleInstance : FUAFAssetInstance
---@field Object UObject
---@field ProxyVariables FUAFInstanceVariableDataProxy
local FAnimNextModuleInstance = {}



---@class FAnimNextNativeDataInterface
local FAnimNextNativeDataInterface = {}


---@class FAnimNextObjectCastLocatorFragment
---@field Path FSoftObjectPath
local FAnimNextObjectCastLocatorFragment = {}



---@class FAnimNextObjectFunctionLocatorFragment
---@field Path FSoftObjectPath
local FAnimNextObjectFunctionLocatorFragment = {}



---@class FAnimNextObjectPropertyLocatorFragment
---@field Path TArray<TFieldPath<FProperty>>
local FAnimNextObjectPropertyLocatorFragment = {}



---@class FAnimNextOverrideVariablesWorkData
local FAnimNextOverrideVariablesWorkData = {}


---@class FAnimNextParamType
---@field ValueTypeObject UObject
---@field ValueType EPropertyBagPropertyType
---@field ContainerType EPropertyBagContainerType
local FAnimNextParamType = {}



---@class FAnimNextReferencePose
local FAnimNextReferencePose = {}


---@class FAnimNextRigVMFunctionData
---@field FunctionGuid FGuid
---@field Name FName
---@field EventName FName
---@field ArgIndices TArray<int32>
local FAnimNextRigVMFunctionData = {}



---@class FAnimNextScope : FAnimNextTag
local FAnimNextScope = {}


---@class FAnimNextSkeletalMeshComponentReferenceComponent : FAnimNextActorComponentReferenceComponent
local FAnimNextSkeletalMeshComponentReferenceComponent = {}


---@class FAnimNextSoftFunctionPtr
---@field SoftObjectPtr TSoftObjectPtr<UFunction>
local FAnimNextSoftFunctionPtr = {}



---@class FAnimNextTag
local FAnimNextTag = {}


---@class FAnimNextTraitEvent
local FAnimNextTraitEvent = {}


---@class FAnimNextVariableOverrideInfo
---@field Name FName
---@field Type FAnimNextParamType
---@field DefaultValue FString
local FAnimNextVariableOverrideInfo = {}



---@class FAnimNextVariableOverridesCollection
local FAnimNextVariableOverridesCollection = {}


---@class FAnimNextVariableReference
---@field Name FName
---@field Object UObject
local FAnimNextVariableReference = {}



---@class FBindableBool : FBindableValueBase
---@field ConstantValue boolean
local FBindableBool = {}



---@class FBindableByte : FBindableValueBase
---@field ConstantValue uint8
local FBindableByte = {}



---@class FBindableDouble : FBindableValueBase
---@field ConstantValue double
local FBindableDouble = {}



---@class FBindableEnum : FBindableValueBase
---@field EnumClass UEnum
---@field ConstantValue int32
local FBindableEnum = {}



---@class FBindableFloat : FBindableValueBase
---@field ConstantValue float
local FBindableFloat = {}



---@class FBindableInt32 : FBindableValueBase
---@field ConstantValue int32
local FBindableInt32 = {}



---@class FBindableInt64 : FBindableValueBase
---@field ConstantValue int64
local FBindableInt64 = {}



---@class FBindableName : FBindableValueBase
---@field ConstantValue FName
local FBindableName = {}



---@class FBindableObject : FBindableValueBase
---@field ObjectClass UClass
---@field ConstantValue UObject
local FBindableObject = {}



---@class FBindableQuat : FBindableValueBase
---@field ConstantValue FQuat
local FBindableQuat = {}



---@class FBindableStruct : FBindableValueBase
---@field StructClass UScriptStruct
---@field ConstantValue FInstancedStruct
local FBindableStruct = {}



---@class FBindableTransform : FBindableValueBase
---@field ConstantValue FTransform
local FBindableTransform = {}



---@class FBindableValueBase
local FBindableValueBase = {}


---@class FBindableVector : FBindableValueBase
---@field ConstantValue FVector
local FBindableVector = {}



---@class FBoneRemapping
local FBoneRemapping = {}


---@class FBoneTransformAnimationAttribute : FTransformAnimationAttribute
local FBoneTransformAnimationAttribute = {}


---@class FRemapPoseData
local FRemapPoseData = {}


---@class FRemappedBone
local FRemappedBone = {}


---@class FRetargetPoseData
local FRetargetPoseData = {}


---@class FRigUnit_AnimNextBase : FRigVMStruct
local FRigUnit_AnimNextBase = {}


---@class FRigUnit_AnimNextBeginExecution : FRigUnit_AnimNextBase
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextBeginExecution = {}



---@class FRigUnit_AnimNextExecuteBindings_GT : FRigUnit_AnimNextModuleEventBase
local FRigUnit_AnimNextExecuteBindings_GT = {}


---@class FRigUnit_AnimNextExecuteBindings_WT : FRigUnit_AnimNextModuleEventBase
local FRigUnit_AnimNextExecuteBindings_WT = {}


---@class FRigUnit_AnimNextInitializeEvent : FRigUnit_AnimNextModuleEventBase
local FRigUnit_AnimNextInitializeEvent = {}


---@class FRigUnit_AnimNextModuleAddDependencies : FRigUnit_AnimNextModuleDependenciesBase
local FRigUnit_AnimNextModuleAddDependencies = {}


---@class FRigUnit_AnimNextModuleDependenciesBase : FRigUnit_AnimNextBase
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextModuleDependenciesBase = {}



---@class FRigUnit_AnimNextModuleEventBase : FRigUnit_AnimNextBase
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextModuleEventBase = {}



---@class FRigUnit_AnimNextModuleRemoveDependencies : FRigUnit_AnimNextModuleDependenciesBase
local FRigUnit_AnimNextModuleRemoveDependencies = {}


---@class FRigUnit_AnimNextParameterBase : FRigVMStruct
local FRigUnit_AnimNextParameterBase = {}


---@class FRigUnit_AnimNextParameterBeginExecution : FRigUnit_AnimNextParameterBase
---@field ExecuteContext FAnimNextExecuteContext
---@field EntryPoint FName
local FRigUnit_AnimNextParameterBeginExecution = {}



---@class FRigUnit_AnimNextPostPhysicsEvent : FRigUnit_AnimNextUserEvent
local FRigUnit_AnimNextPostPhysicsEvent = {}


---@class FRigUnit_AnimNextPrePhysicsEvent : FRigUnit_AnimNextUserEvent
local FRigUnit_AnimNextPrePhysicsEvent = {}


---@class FRigUnit_AnimNextRemapPose : FRigUnit_AnimNextBase
---@field Pose FAnimNextGraphLODPose
---@field Result FAnimNextGraphLODPose
---@field TargetAnimGraphRefPose FAnimNextGraphReferencePose
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextRemapPose = {}



---@class FRigUnit_AnimNextRetargetPose : FRigUnit_AnimNextBase
---@field Pose FAnimNextGraphLODPose
---@field Result FAnimNextGraphLODPose
---@field TargetAnimGraphRefPose FAnimNextGraphReferencePose
---@field ExecuteContext FAnimNextExecuteContext
---@field RetargetPoseData FRetargetPoseData
local FRigUnit_AnimNextRetargetPose = {}



---@class FRigUnit_AnimNextUserEvent : FRigUnit_AnimNextModuleEventBase
---@field Name FName
---@field SortOrder int32
---@field TickGroup ETickingGroup
---@field EndTickGroup ETickingGroup
local FRigUnit_AnimNextUserEvent = {}



---@class FRigUnit_AnimNextWriteSkeletalMeshComponentPose : FRigUnit_AnimNextBase
---@field Pose FAnimNextGraphLODPose
---@field SkeletalMeshComponent USkeletalMeshComponent
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextWriteSkeletalMeshComponentPose = {}



---@class FRigUnit_CopyModuleProxyVariables : FRigUnit_AnimNextBase
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_CopyModuleProxyVariables = {}



---@class FRigUnit_GetActorTransform : FRigUnit_AnimNextBase
---@field Transform FTransform
local FRigUnit_GetActorTransform = {}



---@class FRigUnit_GetSocketTransform : FRigUnit_AnimNextBase
---@field SceneComponent USceneComponent
---@field SocketName FName
---@field TransformSpace ERelativeTransformSpace
---@field Result FTransform
local FRigUnit_GetSocketTransform = {}



---@class FRigUnit_IsAnimBPDriven : FRigUnit_AnimNextBase
---@field MeshComponent USkeletalMeshComponent
---@field Result boolean
local FRigUnit_IsAnimBPDriven = {}



---@class FRigUnit_IsRecentlyRendered : FRigUnit_AnimNextBase
---@field MeshComponent USkinnedMeshComponent
---@field Result boolean
local FRigUnit_IsRecentlyRendered = {}



---@class FRigUnit_MakeReferencePoseFromSkeletalMeshComponent : FRigUnit_AnimNextBase
---@field ReferencePose FAnimNextGraphReferencePose
---@field SkeletalMeshComponent USkeletalMeshComponent
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_MakeReferencePoseFromSkeletalMeshComponent = {}



---@class FRigUnit_OverrideVariables : FRigUnit_AnimNextBase
---@field Overrides FAnimNextVariableOverridesCollection
---@field WorkData FAnimNextOverrideVariablesWorkData
local FRigUnit_OverrideVariables = {}



---@class FRigUnit_ResolveUniversalObjectLocator : FRigUnit_AnimNextBase
---@field Locator FUniversalObjectLocator
---@field Object UObject
local FRigUnit_ResolveUniversalObjectLocator = {}



---@class FRigUnit_UAFWriteInstancedSkinnedMeshPose : FRigUnit_AnimNextBase
---@field Pose FAnimNextGraphLODPose
---@field SkinnedMeshComponent UInstancedSkinnedMeshComponent
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_UAFWriteInstancedSkinnedMeshPose = {}



---@class FRigUnit_UAFWriteSystemOutput : FRigUnit_AnimNextBase
---@field Value FUAFValueBundle
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_UAFWriteSystemOutput = {}



---@class FRigVMDispatch_CallHoistedAccessorFunctionBase : FRigVMDispatchFactory
local FRigVMDispatch_CallHoistedAccessorFunctionBase = {}


---@class FRigVMDispatch_CallHoistedAccessorFunctionNative : FRigVMDispatch_CallHoistedAccessorFunctionBase
local FRigVMDispatch_CallHoistedAccessorFunctionNative = {}


---@class FRigVMDispatch_CallHoistedAccessorFunctionScript : FRigVMDispatch_CallHoistedAccessorFunctionBase
local FRigVMDispatch_CallHoistedAccessorFunctionScript = {}


---@class FRigVMDispatch_CallObjectAccessorFunctionBase : FRigVMDispatchFactory
local FRigVMDispatch_CallObjectAccessorFunctionBase = {}


---@class FRigVMDispatch_CallObjectAccessorFunctionNative : FRigVMDispatch_CallObjectAccessorFunctionBase
local FRigVMDispatch_CallObjectAccessorFunctionNative = {}


---@class FRigVMDispatch_CallObjectAccessorFunctionScript : FRigVMDispatch_CallObjectAccessorFunctionBase
local FRigVMDispatch_CallObjectAccessorFunctionScript = {}


---@class FRigVMDispatch_GetLayerParameter : FRigVMDispatchFactory
local FRigVMDispatch_GetLayerParameter = {}


---@class FRigVMDispatch_GetObjectProperty : FRigVMDispatchFactory
local FRigVMDispatch_GetObjectProperty = {}


---@class FRigVMDispatch_GetParameter : FRigVMDispatchFactory
local FRigVMDispatch_GetParameter = {}


---@class FRigVMDispatch_GetScopedParameter : FRigVMDispatchFactory
local FRigVMDispatch_GetScopedParameter = {}


---@class FRigVMDispatch_SetLayerParameter : FRigVMDispatchFactory
local FRigVMDispatch_SetLayerParameter = {}


---@class FRigVMTrait_AnimNextPublicVariables : FRigVMTrait
---@field InternalAsset UUAFSharedVariables
---@field InternalVariableNames TArray<FName>
local FRigVMTrait_AnimNextPublicVariables = {}



---@class FRigVMTrait_ModuleEventDependency : FRigVMTrait
---@field Ordering EAnimNextModuleEventDependencyOrdering
---@field EventName FName
local FRigVMTrait_ModuleEventDependency = {}



---@class FRigVMTrait_ModuleEventDependency_ActorComponentClassPrimaryTickFunction : FRigVMTrait_ModuleEventDependency
---@field ComponentClass TSubclassOf<UActorComponent>
local FRigVMTrait_ModuleEventDependency_ActorComponentClassPrimaryTickFunction = {}



---@class FRigVMTrait_ModuleEventDependency_ActorComponentPrimaryTickFunction : FRigVMTrait_ModuleEventDependency
---@field Component UActorComponent
local FRigVMTrait_ModuleEventDependency_ActorComponentPrimaryTickFunction = {}



---@class FRigVMTrait_ModuleEventDependency_ActorPrimaryTickFunction : FRigVMTrait_ModuleEventDependency
local FRigVMTrait_ModuleEventDependency_ActorPrimaryTickFunction = {}


---@class FRigVMTrait_OverrideVariables : FRigVMTrait
---@field Overrides TArray<FAnimNextVariableOverrideInfo>
local FRigVMTrait_OverrideVariables = {}



---@class FRigVMTrait_OverrideVariablesForAsset : FRigVMTrait_OverrideVariables
---@field Asset UUAFRigVMAsset
local FRigVMTrait_OverrideVariablesForAsset = {}



---@class FRigVMTrait_OverrideVariablesForStruct : FRigVMTrait_OverrideVariables
---@field Struct UScriptStruct
local FRigVMTrait_OverrideVariablesForStruct = {}



---@class FUAFAssetContextData : FUAFScriptContextData
local FUAFAssetContextData = {}


---@class FUAFAssetData
local FUAFAssetData = {}


---@class FUAFAssetInstance
---@field Components TArray<FInstancedStruct>
---@field Variables FUAFInstanceVariableData
---@field Asset UObject
---@field ScriptStruct UScriptStruct
local FUAFAssetInstance = {}



---@class FUAFAssetInstanceComponent
local FUAFAssetInstanceComponent = {}


---@class FUAFComponentInputDesc
---@field Component FComponentReference
---@field Input FAnimNextVariableReference
local FUAFComponentInputDesc = {}



---@class FUAFGraphFactoryAsset : FUAFSystemFactoryAsset
local FUAFGraphFactoryAsset = {}


---@class FUAFInstanceVariableContainer
local FUAFInstanceVariableContainer = {}


---@class FUAFInstanceVariableContainerProxy : FUAFInstanceVariableContainer
local FUAFInstanceVariableContainerProxy = {}


---@class FUAFInstanceVariableData
---@field AllSharedVariableContainersMap TMap<UObject, int32>
local FUAFInstanceVariableData = {}



---@class FUAFInstanceVariableDataProxy
---@field ProxyVariableSets TArray<FUAFInstanceVariableContainerProxy>
local FUAFInstanceVariableDataProxy = {}



---@class FUAFModuleInstanceComponent : FUAFAssetInstanceComponent
local FUAFModuleInstanceComponent = {}


---@class FUAFNotifyDispatcherComponent : FUAFModuleInstanceComponent
---@field NotifyQueue FAnimNotifyQueue
---@field ActiveAnimNotifyEventReference TArray<FAnimNotifyEventReference>
---@field SkeletalMeshComponent USkeletalMeshComponent
local FUAFNotifyDispatcherComponent = {}



---@class FUAFPropertyBinding
---@field SourceVariable FAnimNextVariableReference
---@field SubPropertyPath FPropertyBindingPath
---@field SourceFunction FAnimNextFunctionReference
---@field SourceType EUAFBindingSourceType
local FUAFPropertyBinding = {}



---@class FUAFRigVMComponent : FUAFScriptComponent
---@field ExtendedExecuteContext FRigVMExtendedExecuteContext
---@field VM URigVM
local FUAFRigVMComponent = {}



---@class FUAFScriptComponent : FUAFAssetInstanceComponent
local FUAFScriptComponent = {}


---@class FUAFScriptContextData
local FUAFScriptContextData = {}


---@class FUAFSimpleSystemBuilder : FUAFSystemBuilder
---@field ComponentStructs TArray<FInstancedStruct>
---@field VariablesStructs TArray<FInstancedStruct>
---@field ReferencedVariableRigVMAssets TArray<TScriptInterface<IRigVMRuntimeAssetInterface>>
---@field ReferencedVariableAssets TArray<UUAFRigVMAsset>
local FUAFSimpleSystemBuilder = {}



---@class FUAFSystemBuilder
local FUAFSystemBuilder = {}


---@class FUAFSystemFactoryAsset : FUAFAssetData
local FUAFSystemFactoryAsset = {}


---@class FUAFSystemFactoryAsset_System : FUAFSystemFactoryAsset
---@field System UUAFSystem
local FUAFSystemFactoryAsset_System = {}



---@class FUAFSystemFactoryParams
---@field Builder FUAFSimpleSystemBuilder
local FUAFSystemFactoryParams = {}



---@class FUAFSystemOutputComponent : FUAFModuleInstanceComponent
---@field Mesh USkeletalMesh
---@field MeshComponent USkeletalMeshComponent
---@field RefPose FAnimNextGraphReferencePose
local FUAFSystemOutputComponent = {}



---@class FUAFValueBundle
local FUAFValueBundle = {}


---@class FUAFWeakSystemReference
local FUAFWeakSystemReference = {}


---@class UAbstractSkeletonLabelBinding : UObject
---@field LabelCollections TArray<UAbstractSkeletonLabelCollection>
---@field Skeleton USkeleton
---@field LabelBindings TArray<FAbstractSkeleton_LabelBinding>
local UAbstractSkeletonLabelBinding = {}



---@class UAbstractSkeletonLabelCollection : UObject
---@field Labels TArray<FName>
local UAbstractSkeletonLabelCollection = {}



---@class UAbstractSkeletonSetBinding : UObject
---@field SetCollection UAbstractSkeletonSetCollection
---@field Skeleton USkeleton
---@field BoneBindings TArray<FAbstractSkeleton_BoneBinding>
---@field AttributeBindings TArray<FAbstractSkeleton_AttributeBinding>
local UAbstractSkeletonSetBinding = {}



---@class UAbstractSkeletonSetCollection : UObject
---@field SetHierarchy TArray<FAbstractSkeletonSet>
local UAbstractSkeletonSetCollection = {}



---@class UAnimNextAddDependencyMenuContext : UObject
local UAnimNextAddDependencyMenuContext = {}


---@class UAnimNextConfig : UObject
local UAnimNextConfig = {}

function UAnimNextConfig:GetAllowedAssetClasses() end


---@class UAnimNextOverrideVariablesMenuContext : UObject
local UAnimNextOverrideVariablesMenuContext = {}


---@class UAnimNextWorldLibrary : UBlueprintFunctionLibrary
local UAnimNextWorldLibrary = {}

---@param InWorld UWorld
function UAnimNextWorldLibrary:GetUnpausedTimeSeconds(InWorld) end
---@param InWorld UWorld
function UAnimNextWorldLibrary:GetTimeSeconds(InWorld) end
---@param InWorld UWorld
function UAnimNextWorldLibrary:GetRealTimeSeconds(InWorld) end
---@param InWorld UWorld
function UAnimNextWorldLibrary:GetDeltaSeconds(InWorld) end


---@class UUAFBlendMask : UObject
---@field CachedBlendProfileData FBlendProfileStandaloneCachedData
---@field Skeleton USkeleton
local UUAFBlendMask = {}



---@class UUAFBlendProfile : UObject
---@field Type EUAFBlendProfileType
---@field CachedBlendProfileData FBlendProfileStandaloneCachedData
---@field Skeleton USkeleton
local UUAFBlendProfile = {}



---@class UUAFComponent : UActorComponent
---@field AssetData FInstancedStruct
---@field Inputs TArray<FUAFComponentInputDesc>
---@field OutputComponent FComponentReference
---@field SkeletalMeshComponentOutputMode EUAFSkeletalMeshComponentOutputMode
---@field CachedSkeletalMeshComponent USkeletalMeshComponent
---@field InputToComponentMappings TMap<FAnimNextVariableReference, TWeakObjectPtr<UActorComponent>>
---@field InitMethod EAnimNextModuleInitMethod
---@field bShowDebugDrawing boolean
---@field bSetupCharacterMovementDependency boolean
local UUAFComponent = {}

---@param bShowDebugDrawing boolean
function UUAFComponent:ShowDebugDrawing(bShowDebugDrawing) end
---@param InEventName FName
---@param OtherAnimNextComponent UUAFComponent
---@param OtherEventName FName
function UUAFComponent:RemoveModuleEventSubsequent(InEventName, OtherAnimNextComponent, OtherEventName) end
---@param InEventName FName
---@param OtherAnimNextComponent UUAFComponent
---@param OtherEventName FName
function UUAFComponent:RemoveModuleEventPrerequisite(InEventName, OtherAnimNextComponent, OtherEventName) end
---@param Component UActorComponent
---@param EventName FName
function UUAFComponent:RemoveComponentSubsequent(Component, EventName) end
---@param Component UActorComponent
---@param EventName FName
function UUAFComponent:RemoveComponentPrerequisite(Component, EventName) end
function UUAFComponent:GetSystemReference() end
---@param Variable FAnimNextVariableReference
---@param Value int32
function UUAFComponent:BlueprintSetVariableReference(Variable, Value) end
---@param Name FName
---@param Value int32
function UUAFComponent:BlueprintSetVariable(Name, Value) end
---@param Variable FAnimNextVariableReference
---@param Component UActorComponent
function UUAFComponent:BlueprintSetInputBinding(Variable, Component) end
---@param Variable FAnimNextVariableReference
---@param Value int32
function UUAFComponent:BlueprintGetVariableReference(Variable, Value) end
---@param InEventName FName
---@param OtherAnimNextComponent UUAFComponent
---@param OtherEventName FName
function UUAFComponent:AddModuleEventSubsequent(InEventName, OtherAnimNextComponent, OtherEventName) end
---@param InEventName FName
---@param OtherAnimNextComponent UUAFComponent
---@param OtherEventName FName
function UUAFComponent:AddModuleEventPrerequisite(InEventName, OtherAnimNextComponent, OtherEventName) end
---@param Component UActorComponent
---@param EventName FName
function UUAFComponent:AddComponentSubsequent(Component, EventName) end
---@param Component UActorComponent
---@param EventName FName
function UUAFComponent:AddComponentPrerequisite(Component, EventName) end


---@class UUAFEngineSubsystem : UEngineSubsystem
local UUAFEngineSubsystem = {}


---@class UUAFRigVMAsset : URigVMHost
---@field ExtendedExecuteContext FRigVMExtendedExecuteContext
---@field RigVM URigVM
---@field VariableDefaults FInstancedPropertyBag
---@field CombinedPropertyBag FInstancedPropertyBag
---@field ReferencedVariableAssets TArray<UUAFRigVMAsset>
---@field ReferencedVariableStructs TArray<UScriptStruct>
---@field ReferencedVariableRigVMAssets TArray<TScriptInterface<IRigVMRuntimeAssetInterface>>
---@field FunctionData TArray<FAnimNextRigVMFunctionData>
---@field DefaultInjectionSite FAnimNextVariableReference
---@field Components TArray<FInstancedStruct>
local UUAFRigVMAsset = {}



---@class UUAFSharedVariables : UUAFRigVMAsset
local UUAFSharedVariables = {}


---@class UUAFSkeletonUserData : UAssetUserData
---@field LabelBinding UAbstractSkeletonLabelBinding
---@field SetBinding UAbstractSkeletonSetBinding
local UUAFSkeletonUserData = {}



---@class UUAFSystem : UUAFSharedVariables
---@field Dependencies TArray<FInstancedStruct>
local UUAFSystem = {}



