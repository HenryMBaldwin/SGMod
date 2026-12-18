---@meta

---@class FAlphaInputTraitArgs : FAnimNextTraitSharedData
---@field Alpha float
---@field AlphaScaleBias FInputScaleBias
---@field AlphaScaleBiasClamp FInputScaleBiasClamp
---@field bAlphaBoolEnabled boolean
---@field AlphaBoolBlend FInputAlphaBoolBlend
---@field AlphaCurveName FName
---@field AlphaInputType EAnimAlphaInputType
local FAlphaInputTraitArgs = {}



---@class FAnimNextAnimGraph
---@field Asset UObject
---@field InjectionData FAnimNextGraphInjectionData
---@field HostGraph UUAFAnimGraph
local FAnimNextAnimGraph = {}



---@class FAnimNextAnimGraphBuilder
local FAnimNextAnimGraphBuilder = {}


---@class FAnimNextAnimSequenceKeyframeTask : FAnimNextEvaluationTask
---@field AnimSequence TWeakObjectPtr<UAnimSequence>
---@field SampleTime double
---@field KeyframeIndex uint32
---@field bInterpolate boolean
---@field bExtractTrajectory boolean
---@field bLooping boolean
local FAnimNextAnimSequenceKeyframeTask = {}



---@class FAnimNextApplyAdditiveKeyframeTask : FAnimNextEvaluationTask
---@field BlendWeight float
local FAnimNextApplyAdditiveKeyframeTask = {}



---@class FAnimNextApplyAdditiveTraitSharedData : FAnimNextTraitSharedData
---@field base FAnimNextTraitHandle
---@field Additive FAnimNextTraitHandle
---@field Alpha float
local FAnimNextApplyAdditiveTraitSharedData = {}



---@class FAnimNextBlendAddKeyframePerBoneWithScaleTask : FAnimNextBlendAddKeyframeWithScaleTask
local FAnimNextBlendAddKeyframePerBoneWithScaleTask = {}


---@class FAnimNextBlendAddKeyframeWithScaleTask : FAnimNextEvaluationTask
---@field ScaleFactor float
local FAnimNextBlendAddKeyframeWithScaleTask = {}



---@class FAnimNextBlendByBoolTraitSharedData : FAnimNextTraitSharedData
---@field TrueChild FAnimNextTraitHandle
---@field FalseChild FAnimNextTraitHandle
---@field bCondition boolean
---@field bAlwaysUpdateTrueChild boolean
local FAnimNextBlendByBoolTraitSharedData = {}



---@class FAnimNextBlendInertializerCoreTraitSharedData : FAnimNextTraitSharedData
local FAnimNextBlendInertializerCoreTraitSharedData = {}


---@class FAnimNextBlendInertializerTraitSharedData : FAnimNextBlendInertializerCoreTraitSharedData
---@field BlendTime float
local FAnimNextBlendInertializerTraitSharedData = {}



---@class FAnimNextBlendKeyframePerBoneWithScaleTask : FAnimNextBlendAddKeyframeWithScaleTask
local FAnimNextBlendKeyframePerBoneWithScaleTask = {}


---@class FAnimNextBlendOverwriteKeyframePerBoneWithScaleTask : FAnimNextBlendOverwriteKeyframeWithScaleTask
local FAnimNextBlendOverwriteKeyframePerBoneWithScaleTask = {}


---@class FAnimNextBlendOverwriteKeyframeWithScaleTask : FAnimNextEvaluationTask
---@field ScaleFactor float
local FAnimNextBlendOverwriteKeyframeWithScaleTask = {}



---@class FAnimNextBlendSmootherCoreTraitSharedData : FAnimNextTraitSharedData
local FAnimNextBlendSmootherCoreTraitSharedData = {}


---@class FAnimNextBlendSmootherPerBoneCoreTraitSharedData : FAnimNextTraitSharedData
local FAnimNextBlendSmootherPerBoneCoreTraitSharedData = {}


---@class FAnimNextBlendSmootherTraitSharedData : FAnimNextBlendSmootherCoreTraitSharedData
---@field BlendTimes TArray<float>
---@field BlendType EAlphaBlendOption
---@field CustomBlendCurve UCurveFloat
local FAnimNextBlendSmootherTraitSharedData = {}



---@class FAnimNextBlendSpacePlayerTraitSharedData : FAnimNextTraitSharedData
---@field BlendSpace UBlendSpace
---@field XAxisSamplePoint float
---@field YAxisSamplePoint float
---@field PlayRate float
---@field StartPosition float
---@field LoopMode EAnimAssetLoopMode
local FAnimNextBlendSpacePlayerTraitSharedData = {}



---@class FAnimNextBlendStackCoreTraitSharedData : FAnimNextTraitSharedData
local FAnimNextBlendStackCoreTraitSharedData = {}


---@class FAnimNextBlendStackRequesterTraitSharedData : FAnimNextTraitSharedData
---@field Object UObject
---@field BlendTime float
---@field bForceBlend boolean
local FAnimNextBlendStackRequesterTraitSharedData = {}



---@class FAnimNextBlendStackTraitSharedData : FAnimNextBlendStackCoreTraitSharedData
---@field Object UObject
---@field BlendTime float
---@field bForceBlend boolean
local FAnimNextBlendStackTraitSharedData = {}



---@class FAnimNextBlendTwoKeyframesTask : FAnimNextEvaluationTask
---@field InterpolationAlpha float
local FAnimNextBlendTwoKeyframesTask = {}



---@class FAnimNextBlendTwoWayTraitSharedData : FAnimNextTraitSharedData
---@field ChildA FAnimNextTraitHandle
---@field ChildB FAnimNextTraitHandle
---@field BlendWeight float
---@field bResetChildOnActivation boolean
---@field bAlwaysUpdateChildren boolean
local FAnimNextBlendTwoWayTraitSharedData = {}



---@class FAnimNextBoneMapping
---@field SourceBone FName
---@field TargetBone FName
local FAnimNextBoneMapping = {}



---@class FAnimNextCallFunctionSharedData : FAnimNextTraitSharedData
---@field Function FName
---@field FunctionEvent FName
---@field CallSite EAnimNextCallFunctionCallSite
local FAnimNextCallFunctionSharedData = {}



---@class FAnimNextConvertRotationsToLocalSpaceTask : FAnimNextEvaluationTask
---@field NumPoses int32
local FAnimNextConvertRotationsToLocalSpaceTask = {}



---@class FAnimNextConvertRotationsToMeshSpaceTask : FAnimNextEvaluationTask
---@field NumPoses int32
local FAnimNextConvertRotationsToMeshSpaceTask = {}



---@class FAnimNextCopyBonesComponentSpaceTask : FAnimNextEvaluationTask
local FAnimNextCopyBonesComponentSpaceTask = {}


---@class FAnimNextCopyBonesComponentSpaceTraitSharedData : FAnimNextTraitSharedData
---@field BoneMapping TArray<FAnimNextBoneMapping>
local FAnimNextCopyBonesComponentSpaceTraitSharedData = {}



---@class FAnimNextDeadBlendingApplyTask : FAnimNextEvaluationTask
---@field CustomBlendCurve TWeakObjectPtr<UCurveFloat>
local FAnimNextDeadBlendingApplyTask = {}



---@class FAnimNextDeadBlendingTransitionTask : FAnimNextEvaluationTask
local FAnimNextDeadBlendingTransitionTask = {}


---@class FAnimNextDuplicateTopKeyframeTask : FAnimNextEvaluationTask
local FAnimNextDuplicateTopKeyframeTask = {}


---@class FAnimNextEntryPointHandle
---@field PackedTraitIndexAndNodeHandle uint32
local FAnimNextEntryPointHandle = {}



---@class FAnimNextEvaluationTask
local FAnimNextEvaluationTask = {}


---@class FAnimNextExecuteProgramTask : FAnimNextEvaluationTask
local FAnimNextExecuteProgramTask = {}


---@class FAnimNextFactoryParams
---@field Builder FAnimNextSimpleAnimGraphBuilder
local FAnimNextFactoryParams = {}



---@class FAnimNextGraphContextData : FUAFAssetContextData
local FAnimNextGraphContextData = {}


---@class FAnimNextGraphEntryPoint
---@field EntryPointName FName
---@field RootTraitHandle FAnimNextEntryPointHandle
local FAnimNextGraphEntryPoint = {}



---@class FAnimNextGraphEvaluatorExecuteArgument
---@field Name FString
---@field CPPType FString
local FAnimNextGraphEvaluatorExecuteArgument = {}



---@class FAnimNextGraphEvaluatorExecuteDefinition
---@field Hash uint32
---@field MethodName FString
---@field Arguments TArray<FAnimNextGraphEvaluatorExecuteArgument>
local FAnimNextGraphEvaluatorExecuteDefinition = {}



---@class FAnimNextGraphInjectionData
local FAnimNextGraphInjectionData = {}


---@class FAnimNextGraphInstance : FUAFAssetInstance
local FAnimNextGraphInstance = {}


---@class FAnimNextGraphLatentPropertiesContextData : FAnimNextGraphContextData
local FAnimNextGraphLatentPropertiesContextData = {}


---@class FAnimNextInertializationDeadBlendTraitSharedData : FAnimNextTraitSharedData
---@field DefaultBlendDuration float
---@field DefaultBlendMode EAlphaBlendOption
---@field DefaultCustomBlendCurve UCurveFloat
---@field ExtrapolationHalfLife float
---@field ExtrapolationHalfLifeMin float
---@field ExtrapolationHalfLifeMax float
---@field MaximumTranslationVelocity float
---@field MaximumRotationVelocity float
---@field MaximumScaleVelocity float
---@field MaximumCurveVelocity float
local FAnimNextInertializationDeadBlendTraitSharedData = {}



---@class FAnimNextInertializationRequestEvent : FAnimNextTraitEvent
local FAnimNextInertializationRequestEvent = {}


---@class FAnimNextInjectionBlendSettings
---@field Blend FAlphaBlendArgs
---@field BlendMode EAnimNextInjectionBlendMode
local FAnimNextInjectionBlendSettings = {}



---@class FAnimNextInjectionRequestArgs
---@field Site FAnimNextInjectionSite
---@field BlendInSettings FAnimNextInjectionBlendSettings
---@field BlendOutSettings FAnimNextInjectionBlendSettings
---@field Object UObject
---@field Type EAnimNextInjectionType
---@field LifetimeType EAnimNextInjectionLifetimeType
---@field bTrackTimelineProgress boolean
---@field FactoryParams FAnimNextFactoryParams
local FAnimNextInjectionRequestArgs = {}



---@class FAnimNextInjectionSite
---@field DesiredSite FAnimNextVariableReference
---@field bUseModuleFallback boolean
local FAnimNextInjectionSite = {}



---@class FAnimNextInjectionSiteTraitSharedData : FAnimNextTraitSharedData
---@field Source FAnimNextTraitHandle
---@field Graph FAnimNextAnimGraph
---@field DefaultBlendInSettings FAnimNextInjectionBlendSettings
---@field DefaultBlendOutSettings FAnimNextInjectionBlendSettings
local FAnimNextInjectionSiteTraitSharedData = {}



---@class FAnimNextInputPoseTraitSharedData : FAnimNextTraitSharedData
---@field Input FAnimNextGraphLODPose
local FAnimNextInputPoseTraitSharedData = {}



---@class FAnimNextModifyCurveTraitSharedData : FAnimNextTraitSharedData
---@field ApplyMode EAnimNext_ModifyCurveApplyMode
---@field ModifyCurveParameters TArray<FModifyCurveParameters>
---@field Alpha float
local FAnimNextModifyCurveTraitSharedData = {}



---@class FAnimNextModuleAnimGraphComponent : FUAFModuleInstanceComponent
local FAnimNextModuleAnimGraphComponent = {}


---@class FAnimNextModuleInjectionComponent : FUAFModuleInstanceComponent
local FAnimNextModuleInjectionComponent = {}


---@class FAnimNextNativeDataInterface_AnimSequencePlayer : FAnimNextNativeDataInterface
---@field AnimSequence UAnimSequence
---@field PlayRate double
---@field StartPosition double
---@field Loop boolean
local FAnimNextNativeDataInterface_AnimSequencePlayer = {}



---@class FAnimNextNativeDataInterface_BlendSpacePlayer : FAnimNextNativeDataInterface
---@field BlendSpace UBlendSpace
---@field XAxisSamplePoint double
---@field YAxisSamplePoint double
---@field PlayRate double
---@field StartPosition double
---@field Loop boolean
local FAnimNextNativeDataInterface_BlendSpacePlayer = {}



---@class FAnimNextNativeDataInterface_SynchronizeUsingGroups : FAnimNextNativeDataInterface
---@field GroupName FName
---@field GroupRole EAnimGroupSynchronizationRole
---@field SyncMode EAnimGroupSynchronizationMode
---@field MatchSyncPoint boolean
local FAnimNextNativeDataInterface_SynchronizeUsingGroups = {}



---@class FAnimNextNormalizeKeyframeRotationsTask : FAnimNextEvaluationTask
local FAnimNextNormalizeKeyframeRotationsTask = {}


---@class FAnimNextNotifyDispatcherTraitSharedData : FAnimNextTraitSharedData
local FAnimNextNotifyDispatcherTraitSharedData = {}


---@class FAnimNextNotifyFilterTraitSharedData : FAnimNextTraitSharedData
---@field bShouldDisableNotifies boolean
local FAnimNextNotifyFilterTraitSharedData = {}



---@class FAnimNextPassthroughSharedData : FAnimNextTraitSharedData
---@field Input FAnimNextTraitHandle
local FAnimNextPassthroughSharedData = {}



---@class FAnimNextPlayAnimSlotTraitSharedData : FAnimNextTraitSharedData
---@field Source FAnimNextTraitHandle
---@field SlotName FName
local FAnimNextPlayAnimSlotTraitSharedData = {}



---@class FAnimNextPushPoseTask : FAnimNextEvaluationTask
local FAnimNextPushPoseTask = {}


---@class FAnimNextPushReferenceKeyframeTask : FAnimNextEvaluationTask
---@field bIsAdditive boolean
local FAnimNextPushReferenceKeyframeTask = {}



---@class FAnimNextReferencePoseTraitSharedData : FAnimNextTraitSharedData
---@field ReferencePoseType EAnimNextReferencePoseType
local FAnimNextReferencePoseTraitSharedData = {}



---@class FAnimNextRunGraphWorkData_v1
local FAnimNextRunGraphWorkData_v1 = {}


---@class FAnimNextRunGraphWorkData_v2
---@field InjectedGraphReference FAnimNextVariableReference
local FAnimNextRunGraphWorkData_v2 = {}



---@class FAnimNextSequencePlayerTraitSharedData : FAnimNextTraitSharedData
---@field AnimSequence UAnimSequence
---@field PlayRate float
---@field StartPosition float
---@field LoopMode EAnimAssetLoopMode
local FAnimNextSequencePlayerTraitSharedData = {}



---@class FAnimNextSimpleAnimGraphBuilder : FAnimNextAnimGraphBuilder
---@field Stacks TArray<FAnimNextSimpleAnimGraphBuilderTraitStackDesc>
---@field VariableStructs TArray<UScriptStruct>
---@field ComponentStructs TArray<UScriptStruct>
---@field ReferencedVariableRigVMAssets TArray<TScriptInterface<IRigVMRuntimeAssetInterface>>
---@field ReferencedVariableAssets TArray<UUAFRigVMAsset>
local FAnimNextSimpleAnimGraphBuilder = {}



---@class FAnimNextSimpleAnimGraphBuilderLinkDesc
---@field StackIndex int32
---@field TraitIndex int32
---@field ChildName FName
local FAnimNextSimpleAnimGraphBuilderLinkDesc = {}



---@class FAnimNextSimpleAnimGraphBuilderTraitDesc
---@field TraitData FInstancedStruct
---@field VariableMappings TArray<FAnimNextSimpleAnimGraphBuilderVariableMapping>
local FAnimNextSimpleAnimGraphBuilderTraitDesc = {}



---@class FAnimNextSimpleAnimGraphBuilderTraitStackDesc
---@field TraitDescs TArray<FAnimNextSimpleAnimGraphBuilderTraitDesc>
---@field Link FAnimNextSimpleAnimGraphBuilderLinkDesc
local FAnimNextSimpleAnimGraphBuilderTraitStackDesc = {}



---@class FAnimNextSimpleAnimGraphBuilderVariableMapping
---@field VariableReference FAnimNextVariableReference
---@field PropertyName FName
local FAnimNextSimpleAnimGraphBuilderVariableMapping = {}



---@class FAnimNextStoreKeyframeTransformsTask : FAnimNextEvaluationTask
local FAnimNextStoreKeyframeTransformsTask = {}


---@class FAnimNextSubGraphHostTraitSharedData : FAnimNextTraitSharedData
---@field AnimationGraph UUAFAnimGraph
---@field ReferencePoseChild FAnimNextTraitHandle
---@field EntryPoint FName
local FAnimNextSubGraphHostTraitSharedData = {}



---@class FAnimNextSwapTransformsTask : FAnimNextEvaluationTask
local FAnimNextSwapTransformsTask = {}


---@class FAnimNextSynchronizeUsingGroupsTraitSharedData : FAnimNextTraitSharedData
---@field GroupName FName
---@field GroupRole EAnimGroupSynchronizationRole
---@field SyncMode EAnimGroupSynchronizationMode
---@field bMatchSyncPoint boolean
local FAnimNextSynchronizeUsingGroupsTraitSharedData = {}



---@class FAnimNextTraitHandle
---@field PackedTraitIndexAndNodeHandle uint32
local FAnimNextTraitHandle = {}



---@class FAnimNextTraitSharedData
local FAnimNextTraitSharedData = {}


---@class FAnimNode_AnimNextGraph : FAnimNode_CustomProperty
---@field SourceLink FPoseLink
---@field AnimationGraph UUAFAnimGraph
---@field LODThreshold int32
local FAnimNode_AnimNextGraph = {}



---@class FApplyAdditivePerBoneTraitSharedData : FAnimNextTraitSharedData
---@field base FAnimNextTraitHandle
---@field Additive FAnimNextTraitHandle
---@field BlendMask UUAFBlendMask
---@field Alpha float
---@field bMeshSpaceBlend boolean
local FApplyAdditivePerBoneTraitSharedData = {}



---@class FApplyNamedSetSharedData : FAnimNextTraitSharedData
---@field Input FAnimNextTraitHandle
---@field SetName FName
local FApplyNamedSetSharedData = {}



---@class FBoolAlphaInputTraitArgs : FAnimNextTraitSharedData
---@field bAlphaBoolEnabled boolean
---@field AlphaBoolBlend FInputAlphaBoolBlend
local FBoolAlphaInputTraitArgs = {}



---@class FCurveAlphaInputTraitArgs : FAnimNextTraitSharedData
---@field AlphaScaleBiasClamp FInputScaleBiasClamp
---@field AlphaCurveName FName
local FCurveAlphaInputTraitArgs = {}



---@class FFloatAlphaInputTraitArgs : FAnimNextTraitSharedData
---@field Alpha float
---@field AlphaScaleBias FInputScaleBias
---@field AlphaScaleBiasClamp FInputScaleBiasClamp
local FFloatAlphaInputTraitArgs = {}



---@class FGraphInstanceInjectionComponent : FUAFGraphInstanceComponent
local FGraphInstanceInjectionComponent = {}


---@class FMakeDynamicAdditiveTraitSharedData : FAnimNextTraitSharedData
---@field base FAnimNextTraitHandle
---@field Additive FAnimNextTraitHandle
---@field bMeshSpaceAdditive boolean
local FMakeDynamicAdditiveTraitSharedData = {}



---@class FModifyCurveParameters
---@field CurveName FName
---@field CurveValue float
local FModifyCurveParameters = {}



---@class FModifyCurveTask : FAnimNextEvaluationTask
local FModifyCurveTask = {}


---@class FPassthroughBlendTraitSharedData : FAnimNextTraitSharedData
---@field Alpha float
---@field AlphaScaleBias FInputScaleBias
---@field AlphaScaleBiasClamp FInputScaleBiasClamp
---@field bAlphaBoolEnabled boolean
---@field AlphaBoolBlend FInputAlphaBoolBlend
---@field AlphaCurveName FName
---@field AlphaInputType EAnimAlphaInputType
local FPassthroughBlendTraitSharedData = {}



---@class FPopNamedSetTask : FAnimNextEvaluationTask
local FPopNamedSetTask = {}


---@class FPushNamedSetTask : FAnimNextEvaluationTask
local FPushNamedSetTask = {}


---@class FRigDecorator_AnimNextCppDecorator : FRigVMTrait
---@field DecoratorSharedDataStruct UScriptStruct
local FRigDecorator_AnimNextCppDecorator = {}



---@class FRigUnit_AnimNextGraphEvaluator : FRigUnit_AnimNextBase
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextGraphEvaluator = {}



---@class FRigUnit_AnimNextGraphRoot : FRigUnit_AnimNextBase
---@field Result FAnimNextTraitHandle
---@field ExecuteContext FAnimNextExecuteContext
---@field EntryPoint FName
local FRigUnit_AnimNextGraphRoot = {}



---@class FRigUnit_AnimNextRunAnimationGraph_v1 : FRigUnit_AnimNextBase
---@field Graph UUAFAnimGraph
---@field Instance FAnimNextAnimGraph
---@field LOD int32
---@field ReferencePose FAnimNextGraphReferencePose
---@field Overrides FAnimNextVariableOverridesCollection
---@field Result FAnimNextGraphLODPose
---@field WorkData FAnimNextRunGraphWorkData_v1
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextRunAnimationGraph_v1 = {}



---@class FRigUnit_AnimNextRunAnimationGraph_v2 : FRigUnit_AnimNextBase
---@field Graph FAnimNextAnimGraph
---@field LOD int32
---@field ReferencePose FAnimNextGraphReferencePose
---@field Overrides FAnimNextVariableOverridesCollection
---@field AttributeSet FName
---@field Result FAnimNextGraphLODPose
---@field WorkData FAnimNextRunGraphWorkData_v2
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextRunAnimationGraph_v2 = {}



---@class FRigUnit_AnimNextSetNotifyContext : FRigUnit_AnimNextBase
---@field SkeletalMeshComponent USkeletalMeshComponent
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextSetNotifyContext = {}



---@class FRigUnit_AnimNextShimRoot : FRigUnit_AnimNextBase
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_AnimNextShimRoot = {}



---@class FRigUnit_AnimNextTraitStack : FRigUnit_AnimNextBase
---@field Result FAnimNextTraitHandle
local FRigUnit_AnimNextTraitStack = {}



---@class FRigUnit_GetPostProcessAnimation : FRigUnit_AnimNextBase
---@field SkeletalMeshComponent USkeletalMeshComponent
---@field LODLevel int32
---@field Graph FAnimNextAnimGraph
---@field bShouldEvaluate boolean
---@field LODThreshold int32
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_GetPostProcessAnimation = {}



---@class FRigUnit_GetSlotLocalWeight : FRigUnit_AnimNextBase
---@field SlotNodeName FName
---@field LocalWeight float
local FRigUnit_GetSlotLocalWeight = {}



---@class FRigUnit_HasValidEvaluationModifier : FRigUnit_AnimNextBase
---@field InjectionData FAnimNextGraphInjectionData
---@field bValue boolean
local FRigUnit_HasValidEvaluationModifier = {}



---@class FRigUnit_IsSlotActive : FRigUnit_AnimNextBase
---@field SlotNodeName FName
---@field Result boolean
local FRigUnit_IsSlotActive = {}



---@class FRigUnit_UAFRunAsset : FRigUnit_AnimNextBase
---@field Graph FAnimNextAnimGraph
---@field Overrides FAnimNextVariableOverridesCollection
---@field AttributeSet FName
---@field Result FUAFValueBundle
---@field WorkData FUAFRunAssetWorkData
---@field ExecuteContext FAnimNextExecuteContext
local FRigUnit_UAFRunAsset = {}



---@class FSerializableEvaluationProgram
---@field Tasks TArray<FInstancedStruct>
local FSerializableEvaluationProgram = {}



---@class FSimpleFloatAlphaInputTraitArgs : FAnimNextTraitSharedData
---@field Alpha float
local FSimpleFloatAlphaInputTraitArgs = {}



---@class FSyncGroupGraphInstanceComponent : FUAFGraphInstanceComponent
local FSyncGroupGraphInstanceComponent = {}


---@class FUAFAnimGraphInitializerComponent : FUAFGraphInstanceComponent
local FUAFAnimGraphInitializerComponent = {}


---@class FUAFApplyAdditiveKeyframePerBoneTask : FAnimNextApplyAdditiveKeyframeTask
local FUAFApplyAdditiveKeyframePerBoneTask = {}


---@class FUAFApplyAdditiveKeyframeWithBlendMaskTask : FAnimNextApplyAdditiveKeyframeTask
---@field BlendMask UUAFBlendMask
local FUAFApplyAdditiveKeyframeWithBlendMaskTask = {}



---@class FUAFBlendLayerTraitSharedData : FAnimNextTraitSharedData
---@field ChildBase FAnimNextTraitHandle
---@field ChildBlend FAnimNextTraitHandle
---@field BlendWeight float
---@field BlendMask UUAFBlendMask
---@field bBlendInMeshSpace boolean
---@field bAlwaysUpdateChildBlend boolean
local FUAFBlendLayerTraitSharedData = {}



---@class FUAFBlendSmootherPerBoneTraitSharedData : FAnimNextBlendSmootherPerBoneCoreTraitSharedData
---@field BlendProfiles TArray<UUAFBlendProfile>
local FUAFBlendSmootherPerBoneTraitSharedData = {}



---@class FUAFCallFunctionInfo
---@field Function FName
---@field FunctionEvent FName
local FUAFCallFunctionInfo = {}



---@class FUAFGraphFactoryAsset_Animation : FUAFGraphFactoryAsset
---@field AnimationSequence UAnimSequence
---@field PlayRate float
---@field LoopMode EAnimAssetLoopMode
---@field StartTimeType EAnimationStartTimeType
---@field StartTimeSeconds float
---@field StartTimePercent float
local FUAFGraphFactoryAsset_Animation = {}



---@class FUAFGraphFactoryAsset_BlendSpace : FUAFGraphFactoryAsset
---@field BlendSpace UBlendSpace
---@field XAxisSamplePoint float
---@field YAxisSamplePoint float
---@field PlayRate float
local FUAFGraphFactoryAsset_BlendSpace = {}



---@class FUAFGraphFactoryAsset_Graph : FUAFGraphFactoryAsset
---@field AnimationGraph UUAFAnimGraph
local FUAFGraphFactoryAsset_Graph = {}



---@class FUAFGraphInstanceComponent : FUAFAssetInstanceComponent
local FUAFGraphInstanceComponent = {}


---@class FUAFInlineSubGraphInputBinding
---@field Input FAnimNextTraitHandle
---@field Variable FAnimNextVariableReference
local FUAFInlineSubGraphInputBinding = {}



---@class FUAFInlineSubGraphTraitSharedData : FAnimNextTraitSharedData
---@field Graph UUAFAnimGraph
---@field ReferencePoseChild FAnimNextTraitHandle
---@field Inputs TArray<FUAFInlineSubGraphInputBinding>
local FUAFInlineSubGraphTraitSharedData = {}



---@class FUAFInputValueTraitSharedData : FAnimNextTraitSharedData
---@field Input FAnimNextVariableReference
local FUAFInputValueTraitSharedData = {}



---@class FUAFMakeDynamicAdditiveTask : FAnimNextEvaluationTask
local FUAFMakeDynamicAdditiveTask = {}


---@class FUAFMontageComponent : FUAFModuleInstanceComponent
---@field MontageEvalData TArray<FUAFMontageEvalData>
---@field ActiveSlotNotifies TMap<FName, FAnimNotifyArray>
---@field ActiveInertializationRequests TMap<FName, FInertializationRequest>
---@field TickMontagesBeforeEventName FName
---@field LegacyMontageAnimInstanceClass TSubclassOf<UAnimInstance>
---@field TickDependencyEventName FName
local FUAFMontageComponent = {}



---@class FUAFMontageEvalData
---@field Montage UAnimMontage
---@field BlendInfo FAlphaBlend
---@field ActiveBlendProfile UBlendProfile
local FUAFMontageEvalData = {}



---@class FUAFMontageTraitSharedData : FAnimNextTraitSharedData
---@field Source FAnimNextTraitHandle
---@field SlotName FName
---@field bAlwaysUpdateSource boolean
---@field bDisableSynchronization boolean
local FUAFMontageTraitSharedData = {}



---@class FUAFRunAssetWorkData
---@field InjectedGraphReference FAnimNextVariableReference
local FUAFRunAssetWorkData = {}



---@class FUAFSimplePrePhysicsGraphComponent : FUAFScriptComponent
---@field Output FUAFValueBundle
---@field WorkData FUAFRunAssetWorkData
local FUAFSimplePrePhysicsGraphComponent = {}



---@class UAnimNextAnimGraphSettings : UObject
local UAnimNextAnimGraphSettings = {}

function UAnimNextAnimGraphSettings:GetAllowedAssetClasses() end


---@class UAnimNextSkeletalMeshComponentLibrary : UBlueprintFunctionLibrary
local UAnimNextSkeletalMeshComponentLibrary = {}

---@param InComponent USkeletalMeshComponent
function UAnimNextSkeletalMeshComponentLibrary:GetReferencePose(InComponent) end


---@class UInjectionCallbackProxy : UCancellableAsyncAction
---@field OnCompleted FInjectionCallbackProxyOnCompleted
---@field OnBlendOut FInjectionCallbackProxyOnBlendOut
---@field OnInterrupted FInjectionCallbackProxyOnInterrupted
local UInjectionCallbackProxy = {}

function UInjectionCallbackProxy:Uninject() end
---@param Variable FAnimNextVariableReference
---@param Value int32
function UInjectionCallbackProxy:SetVariable(Variable, Value) end
---@param AnimNextComponent UUAFComponent
---@param Site FAnimNextVariableReference
---@param Object UObject
---@param FactoryParams FAnimNextFactoryParams
---@param BlendInSettings FAnimNextInjectionBlendSettings
---@param BlendOutSettings FAnimNextInjectionBlendSettings
function UInjectionCallbackProxy:CreateProxyObjectForInjection(AnimNextComponent, Site, Object, FactoryParams, BlendInSettings, BlendOutSettings) end


---@class UPlayAnimCallbackProxy : UObject
---@field OnCompleted FPlayAnimCallbackProxyOnCompleted
---@field OnBlendOut FPlayAnimCallbackProxyOnBlendOut
---@field OnInterrupted FPlayAnimCallbackProxyOnInterrupted
local UPlayAnimCallbackProxy = {}

---@param AnimNextComponent UUAFComponent
---@param SiteName FName
---@param Object UObject
---@param Payload FInstancedStruct
---@param BlendInSettings FAnimNextInjectionBlendSettings
---@param BlendOutSettings FAnimNextInjectionBlendSettings
function UPlayAnimCallbackProxy:CreateProxyObjectForPlayAsset(AnimNextComponent, SiteName, Object, Payload, BlendInSettings, BlendOutSettings) end
---@param AnimNextComponent UUAFComponent
---@param SiteName FName
---@param AnimSequence UAnimSequence
---@param PlayRate float
---@param StartPosition float
---@param BlendInSettings FAnimNextInjectionBlendSettings
---@param BlendOutSettings FAnimNextInjectionBlendSettings
function UPlayAnimCallbackProxy:CreateProxyObjectForPlayAnim(AnimNextComponent, SiteName, AnimSequence, PlayRate, StartPosition, BlendInSettings, BlendOutSettings) end


---@class UPostProcessAnimationUserAssetData : UAssetUserData
---@field AnimationAsset UObject
local UPostProcessAnimationUserAssetData = {}



---@class UUAFAnimGraph : UUAFSharedVariables
---@field ExecuteDefinition FAnimNextGraphEvaluatorExecuteDefinition
---@field EntryPoints TArray<FAnimNextGraphEntryPoint>
---@field GraphReferencedObjects TArray<UObject>
---@field GraphReferencedSoftObjects TArray<FSoftObjectPath>
---@field DefaultEntryPoint FName
---@field DefaultState FAnimNextGraphState
local UUAFAnimGraph = {}



---@class UUAFInjectionLibrary : UBlueprintFunctionLibrary
local UUAFInjectionLibrary = {}

---@param UAFComponent UUAFComponent
---@param SlotNodeName FName
function UUAFInjectionLibrary:IsSlotActive(UAFComponent, SlotNodeName) end


