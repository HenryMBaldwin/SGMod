---@meta

---@class FAttributeBasedRootMotionComponentPrePhysicsTickFunction : FTickFunction
local FAttributeBasedRootMotionComponentPrePhysicsTickFunction = {}


---@class FMotionDeltaTrack
---@field BoneTransformTrack TArray<FTransform>
---@field DeltaTranslationTrack TArray<FVector>
---@field DeltaRotationTrack TArray<FRotator>
---@field TotalTranslation FVector
---@field TotalRotation FRotator
local FMotionDeltaTrack = {}



---@class FMotionDeltaTrackContainer
---@field Tracks TArray<FMotionDeltaTrack>
local FMotionDeltaTrackContainer = {}



---@class FMotionWarpingSwapState
---@field Modifiers TArray<URootMotionModifier>
---@field WarpTargets TArray<FMotionWarpingTarget>
---@field SwitchOffConditions TArray<FSwitchOffConditionData>
local FMotionWarpingSwapState = {}



---@class FMotionWarpingTarget
---@field Name FName
---@field Location FVector
---@field Rotation FRotator
---@field Component TWeakObjectPtr<USceneComponent>
---@field BoneName FName
---@field bFollowComponent boolean
---@field LocationOffsetDirection EWarpTargetLocationOffsetDirection
---@field LocationOffset FVector
---@field RotationOffset FRotator
---@field AvatarActor TWeakObjectPtr<AActor>
local FMotionWarpingTarget = {}



---@class FMotionWarpingUpdateContext
---@field Animation TWeakObjectPtr<UAnimSequenceBase>
---@field PreviousPosition float
---@field CurrentPosition float
---@field Weight float
---@field PlayRate float
---@field DeltaSeconds float
local FMotionWarpingUpdateContext = {}



---@class FMotionWarpingWindowData
---@field AnimNotify UAnimNotifyState_MotionWarping
---@field StartTime float
---@field EndTime float
local FMotionWarpingWindowData = {}



---@class FPrecomputedWarpCurve
---@field CurveType EPrecomputedWarpWeightCurveType
---@field StartRatio float
---@field EndRatio float
local FPrecomputedWarpCurve = {}



---@class FPrecomputedWarpSteeringSettings
---@field bEnableSmoothing boolean
---@field SmoothStiffness float
---@field SmoothDamping float
---@field AngleThreshold float
local FPrecomputedWarpSteeringSettings = {}



---@class FSwitchOffConditionData
---@field WarpTargetName FName
---@field SwitchOffConditions TArray<UMotionWarpingSwitchOffCondition>
local FSwitchOffConditionData = {}



---@class UAnimNotifyState_MotionWarping : UAnimNotifyState
---@field RootMotionModifier URootMotionModifier
local UAnimNotifyState_MotionWarping = {}

---@param MotionWarpingComp UMotionWarpingComponent
---@param Modifier URootMotionModifier
function UAnimNotifyState_MotionWarping:OnWarpUpdate(MotionWarpingComp, Modifier) end
---@param MotionWarpingComp UMotionWarpingComponent
---@param Modifier URootMotionModifier
function UAnimNotifyState_MotionWarping:OnWarpEnd(MotionWarpingComp, Modifier) end
---@param MotionWarpingComp UMotionWarpingComponent
---@param Modifier URootMotionModifier
function UAnimNotifyState_MotionWarping:OnWarpBegin(MotionWarpingComp, Modifier) end
---@param MotionWarpingComp UMotionWarpingComponent
---@param Modifier URootMotionModifier
function UAnimNotifyState_MotionWarping:OnRootMotionModifierUpdate(MotionWarpingComp, Modifier) end
---@param MotionWarpingComp UMotionWarpingComponent
---@param Modifier URootMotionModifier
function UAnimNotifyState_MotionWarping:OnRootMotionModifierDeactivate(MotionWarpingComp, Modifier) end
---@param MotionWarpingComp UMotionWarpingComponent
---@param Modifier URootMotionModifier
function UAnimNotifyState_MotionWarping:OnRootMotionModifierActivate(MotionWarpingComp, Modifier) end
---@param MotionWarpingComp UMotionWarpingComponent
---@param Animation UAnimSequenceBase
---@param StartTime float
---@param EndTime float
function UAnimNotifyState_MotionWarping:AddRootMotionModifier(MotionWarpingComp, Animation, StartTime, EndTime) end


---@class UAttributeBasedRootMotionComponent : UActorComponent
---@field bEnableRootMotion boolean
---@field Mode EAttributeBasedRootMotionMode
---@field CharacterOwner TWeakObjectPtr<ACharacter>
local UAttributeBasedRootMotionComponent = {}



---@class UDEPRECATED_RootMotionModifier_SimpleWarp : URootMotionModifier_Warp
local UDEPRECATED_RootMotionModifier_SimpleWarp = {}


---@class UMotionWarpingBaseAdapter : UObject
local UMotionWarpingBaseAdapter = {}


---@class UMotionWarpingCharacterAdapter : UMotionWarpingBaseAdapter
local UMotionWarpingCharacterAdapter = {}


---@class UMotionWarpingComponent : UActorComponent
---@field bSearchForWindowsInAnimsWithinMontages boolean
---@field OnPreUpdate FMotionWarpingComponentOnPreUpdate
---@field OwnerAdapter UMotionWarpingBaseAdapter
---@field PredictionAdapter UMotionWarpingBaseAdapter
---@field CachedOwnerAdapter UMotionWarpingBaseAdapter
---@field Modifiers TArray<URootMotionModifier>
---@field WarpTargets TArray<FMotionWarpingTarget>
---@field SwitchOffConditions TArray<FSwitchOffConditionData>
---@field bPredictingTrajectory boolean
local UMotionWarpingComponent = {}

---@param WarpTargetNames TArray<FName>
function UMotionWarpingComponent:RemoveWarpTargets(WarpTargetNames) end
---@param WarpTargetName FName
function UMotionWarpingComponent:RemoveWarpTarget(WarpTargetName) end
function UMotionWarpingComponent:RemoveAllWarpTargets() end
---@param WarpTargetName FName
---@param MotionWarpingTarget FMotionWarpingTarget
---@param bFound boolean
function UMotionWarpingComponent:FindWarpTarget(WarpTargetName, MotionWarpingTarget, bFound) end
function UMotionWarpingComponent:DisableAllRootMotionModifiers() end
---@param WarpTargetName FName
---@param Condition UMotionWarpingSwitchOffCondition
function UMotionWarpingComponent:AddSwitchOffCondition(WarpTargetName, Condition) end
---@param WarpTargetName FName
---@param TargetTransform FTransform
function UMotionWarpingComponent:AddOrUpdateWarpTargetFromTransform(WarpTargetName, TargetTransform) end
---@param WarpTargetName FName
---@param TargetLocation FVector
---@param TargetRotation FRotator
function UMotionWarpingComponent:AddOrUpdateWarpTargetFromLocationAndRotation(WarpTargetName, TargetLocation, TargetRotation) end
---@param WarpTargetName FName
---@param TargetLocation FVector
function UMotionWarpingComponent:AddOrUpdateWarpTargetFromLocation(WarpTargetName, TargetLocation) end
---@param WarpTargetName FName
---@param Component USceneComponent
---@param BoneName FName
---@param bFollowComponent boolean
---@param LocationOffsetDirection EWarpTargetLocationOffsetDirection
---@param LocationOffset FVector
---@param RotationOffset FRotator
function UMotionWarpingComponent:AddOrUpdateWarpTargetFromComponent(WarpTargetName, Component, BoneName, bFollowComponent, LocationOffsetDirection, LocationOffset, RotationOffset) end
---@param WarpTarget FMotionWarpingTarget
function UMotionWarpingComponent:AddOrUpdateWarpTarget(WarpTarget) end


---@class UMotionWarpingFunctionLibrary : UBlueprintFunctionLibrary
local UMotionWarpingFunctionLibrary = {}

---@param Name FName
---@param Location FVector
---@param Rotation FRotator
---@param Component USceneComponent
---@param BoneName FName
---@param bFollowComponent boolean
---@param LocationOffsetDirection EWarpTargetLocationOffsetDirection
---@param AvatarActor AActor
---@param LocationOffset FVector
---@param RotationOffset FRotator
function UMotionWarpingFunctionLibrary:MakeMotionWarpingTarget(Name, Location, Rotation, Component, BoneName, bFollowComponent, LocationOffsetDirection, AvatarActor, LocationOffset, RotationOffset) end


---@class UMotionWarpingMontageTrajectoryAdapter : UMotionWarpingBaseAdapter
---@field CachedWarpState FMotionWarpingSwapState
---@field Montage UAnimMontage
local UMotionWarpingMontageTrajectoryAdapter = {}



---@class UMotionWarpingSwitchOffAngleToTargetCondition : UMotionWarpingSwitchOffCondition
---@field Operator ESwitchOffConditionAngleOp
---@field Angle float
---@field bIgnoreZAxis boolean
local UMotionWarpingSwitchOffAngleToTargetCondition = {}

---@param InOwnerActor AActor
---@param InEffect ESwitchOffConditionEffect
---@param InOperator ESwitchOffConditionAngleOp
---@param InAngle float
---@param bInIgnoreZAxis boolean
---@param bInUseWarpTargetAsTargetLocation boolean
---@param InTargetActor AActor
function UMotionWarpingSwitchOffAngleToTargetCondition:CreateSwitchOffAngleToTargetCondition(InOwnerActor, InEffect, InOperator, InAngle, bInIgnoreZAxis, bInUseWarpTargetAsTargetLocation, InTargetActor) end


---@class UMotionWarpingSwitchOffBlueprintableCondition : UMotionWarpingSwitchOffCondition
local UMotionWarpingSwitchOffBlueprintableCondition = {}

---@param InOwnerActor AActor
---@param InEffect ESwitchOffConditionEffect
---@param InBlueprintableCondition TSubclassOf<UMotionWarpingSwitchOffBlueprintableCondition>
---@param bInUseWarpTargetAsTargetLocation boolean
---@param InTargetActor AActor
function UMotionWarpingSwitchOffBlueprintableCondition:CreateSwitchOffBlueprintableCondition(InOwnerActor, InEffect, InBlueprintableCondition, bInUseWarpTargetAsTargetLocation, InTargetActor) end
---@param InOwnerActor AActor
---@param InTargetActor AActor
---@param InTargetLocation FVector
---@param bInUseWarpTargetAsTargetLocation boolean
function UMotionWarpingSwitchOffBlueprintableCondition:BP_ExtraDebugInfo(InOwnerActor, InTargetActor, InTargetLocation, bInUseWarpTargetAsTargetLocation) end
---@param InOwnerActor AActor
---@param InTargetActor AActor
---@param InTargetLocation FVector
---@param bInUseWarpTargetAsTargetLocation boolean
function UMotionWarpingSwitchOffBlueprintableCondition:BP_Check(InOwnerActor, InTargetActor, InTargetLocation, bInUseWarpTargetAsTargetLocation) end


---@class UMotionWarpingSwitchOffCompositeCondition : UMotionWarpingSwitchOffCondition
---@field SwitchOffConditionA UMotionWarpingSwitchOffCondition
---@field LogicOperator ESwitchOffConditionCompositeOp
---@field SwitchOffConditionB UMotionWarpingSwitchOffCondition
local UMotionWarpingSwitchOffCompositeCondition = {}

---@param InOwnerActor AActor
---@param InEffect ESwitchOffConditionEffect
---@param InSwitchOffConditionA UMotionWarpingSwitchOffCondition
---@param InLogicOperator ESwitchOffConditionCompositeOp
---@param InSwitchOffConditionB UMotionWarpingSwitchOffCondition
---@param bInUseWarpTargetAsTargetLocation boolean
---@param InTargetActor AActor
function UMotionWarpingSwitchOffCompositeCondition:CreateSwitchOffCompositeCondition(InOwnerActor, InEffect, InSwitchOffConditionA, InLogicOperator, InSwitchOffConditionB, bInUseWarpTargetAsTargetLocation, InTargetActor) end


---@class UMotionWarpingSwitchOffCondition : UObject
---@field bUseWarpTargetAsTargetLocation boolean
---@field Effect ESwitchOffConditionEffect
---@field OwnerActor AActor
---@field TargetActor AActor
local UMotionWarpingSwitchOffCondition = {}



---@class UMotionWarpingSwitchOffDistanceCondition : UMotionWarpingSwitchOffCondition
---@field Operator ESwitchOffConditionDistanceOp
---@field AxesType ESwitchOffConditionDistanceAxesType
---@field Distance float
local UMotionWarpingSwitchOffDistanceCondition = {}

---@param InOwnerActor AActor
---@param InEffect ESwitchOffConditionEffect
---@param InOperator ESwitchOffConditionDistanceOp
---@param InAxesType ESwitchOffConditionDistanceAxesType
---@param InDistance float
---@param InbUseWarpTargetAsTargetLocation boolean
---@param InTargetActor AActor
function UMotionWarpingSwitchOffDistanceCondition:CreateSwitchOffDistanceCondition(InOwnerActor, InEffect, InOperator, InAxesType, InDistance, InbUseWarpTargetAsTargetLocation, InTargetActor) end


---@class UMotionWarpingUtilities : UBlueprintFunctionLibrary
local UMotionWarpingUtilities = {}

---@param Animation UAnimSequenceBase
---@param OutWindows TArray<FMotionWarpingWindowData>
function UMotionWarpingUtilities:GetMotionWarpingWindowsFromAnimation(Animation, OutWindows) end
---@param Animation UAnimSequenceBase
---@param WarpTargetName FName
---@param OutWindows TArray<FMotionWarpingWindowData>
function UMotionWarpingUtilities:GetMotionWarpingWindowsForWarpTargetFromAnimation(Animation, WarpTargetName, OutWindows) end
---@param Animation UAnimSequenceBase
---@param StartTime float
---@param EndTime float
function UMotionWarpingUtilities:ExtractRootMotionFromAnimation(Animation, StartTime, EndTime) end
---@param AnimInstance UAnimInstance
---@param Animation UAnimSequenceBase
---@param Time float
---@param bExtractRootMotion boolean
---@param BoneName FName
---@param bLocalSpace boolean
---@param OutTransform FTransform
function UMotionWarpingUtilities:ExtractBoneTransformFromAnimationAtTime(AnimInstance, Animation, Time, bExtractRootMotion, BoneName, bLocalSpace, OutTransform) end


---@class URootMotionModifier : UObject
---@field Animation TWeakObjectPtr<UAnimSequenceBase>
---@field StartTime float
---@field EndTime float
---@field PreviousPosition float
---@field CurrentPosition float
---@field Weight float
---@field PlayRate float
---@field StartTransform FTransform
---@field ActualStartTime float
---@field TotalRootMotionWithinWindow FTransform
---@field OnActivateDelegate FRootMotionModifierOnActivateDelegate
---@field OnUpdateDelegate FRootMotionModifierOnUpdateDelegate
---@field OnDeactivateDelegate FRootMotionModifierOnDeactivateDelegate
---@field State ERootMotionModifierState
local URootMotionModifier = {}



---@class URootMotionModifier_AdjustmentBlendWarp : URootMotionModifier_Warp
---@field bWarpIKBones boolean
---@field IKBones TArray<FName>
---@field CachedMeshTransform FTransform
---@field CachedMeshRelativeTransform FTransform
---@field CachedRootMotion FTransform
---@field Result FAnimSequenceTrackContainer
local URootMotionModifier_AdjustmentBlendWarp = {}



---@class URootMotionModifier_Blueprintable : URootMotionModifier
local URootMotionModifier_Blueprintable = {}

---@param Actor AActor
---@param Mesh USkeletalMeshComponent
---@param InRootMotion FTransform
---@param DeltaSeconds float
function URootMotionModifier_Blueprintable:BP_ProcessRootMotion(Actor, Mesh, InRootMotion, DeltaSeconds) end


---@class URootMotionModifier_PrecomputedWarp : URootMotionModifier_Warp
---@field TranslationWarpingCurve FPrecomputedWarpCurve
---@field bSeparateTranslationCurves boolean
---@field TranslationWarpingCurve_InMovementDirection FPrecomputedWarpCurve
---@field TranslationWarpingCurve_OutOfMovementDirection FPrecomputedWarpCurve
---@field RotationWarpingCurve FPrecomputedWarpCurve
---@field AlignOffset FTransform
---@field bForceTargetTransformUpright boolean
---@field UpdateMode EPrecomputedWarpUpdateMode
---@field Disable FName
---@field bEnableSteering boolean
---@field SteeringSettings FPrecomputedWarpSteeringSettings
local URootMotionModifier_PrecomputedWarp = {}



---@class URootMotionModifier_Scale : URootMotionModifier
---@field Scale FVector
local URootMotionModifier_Scale = {}

---@param InMotionWarpingComp UMotionWarpingComponent
---@param InAnimation UAnimSequenceBase
---@param InStartTime float
---@param InEndTime float
---@param InScale FVector
function URootMotionModifier_Scale:AddRootMotionModifierScale(InMotionWarpingComp, InAnimation, InStartTime, InEndTime, InScale) end


---@class URootMotionModifier_SkewWarp : URootMotionModifier_Warp
---@field MaxSpeedClampRatio float
local URootMotionModifier_SkewWarp = {}

---@param InMotionWarpingComp UMotionWarpingComponent
---@param InAnimation UAnimSequenceBase
---@param InStartTime float
---@param InEndTime float
---@param InWarpTargetName FName
---@param InWarpPointAnimProvider EWarpPointAnimProvider
---@param InWarpPointAnimTransform FTransform
---@param InWarpPointAnimBoneName FName
---@param bInWarpTranslation boolean
---@param bInIgnoreZAxis boolean
---@param bInWarpRotation boolean
---@param InRotationType EMotionWarpRotationType
---@param InRotationMethod EMotionWarpRotationMethod
---@param InWarpRotationTimeMultiplier float
---@param InWarpMaxRotationRate float
function URootMotionModifier_SkewWarp:AddRootMotionModifierSkewWarp(InMotionWarpingComp, InAnimation, InStartTime, InEndTime, InWarpTargetName, InWarpPointAnimProvider, InWarpPointAnimTransform, InWarpPointAnimBoneName, bInWarpTranslation, bInIgnoreZAxis, bInWarpRotation, InRotationType, InRotationMethod, InWarpRotationTimeMultiplier, InWarpMaxRotationRate) end


---@class URootMotionModifier_Warp : URootMotionModifier
---@field WarpTargetName FName
---@field WarpPointAnimProvider EWarpPointAnimProvider
---@field WarpPointAnimTransform FTransform
---@field WarpPointAnimBoneName FName
---@field bWarpTranslation boolean
---@field bIgnoreZAxis boolean
---@field bWarpToFeetLocation boolean
---@field AddTranslationEasingFunc EAlphaBlendOption
---@field AddTranslationEasingCurve UCurveFloat
---@field bWarpRotation boolean
---@field RotationType EMotionWarpRotationType
---@field RotationMethod EMotionWarpRotationMethod
---@field bSubtractRemainingRootMotion boolean
---@field AdditionalRotationOffset FRotator
---@field WarpRotationTimeMultiplier float
---@field WarpMaxRotationRate float
---@field CachedTargetTransform FTransform
---@field RootMotionRemainingAfterNotify FTransform
local URootMotionModifier_Warp = {}



