---@meta

---@class FAnimNode_FootPlacement : FAnimNode_SkeletalControlBase
---@field PlantSpeedMode EWarpingEvaluationMode
---@field IKFootRootBone FBoneReference
---@field PelvisBone FBoneReference
---@field PelvisSettings FFootPlacementPelvisSettings
---@field LegDefinitions TArray<FFootPlacemenLegDefinition>
---@field PlantSettings FFootPlacementPlantSettings
---@field InterpolationSettings FFootPlacementInterpolationSettings
---@field TraceSettings FFootPlacementTraceSettings
---@field BaseTranslationDelta FVector
local FAnimNode_FootPlacement = {}



---@class FAnimNode_OffsetRootBone : FAnimNode_Base
---@field Source FPoseLink
local FAnimNode_OffsetRootBone = {}



---@class FAnimNode_OrientationWarping : FAnimNode_SkeletalControlBase
---@field Mode EWarpingEvaluationMode
---@field TargetTime float
---@field OrientationAngle float
---@field LocomotionAngle float
---@field LocomotionDirection FVector
---@field MinRootMotionSpeedThreshold float
---@field LocomotionAngleDeltaThreshold float
---@field SpineBones TArray<FBoneReference>
---@field IKFootRootBone FBoneReference
---@field IKFootBones TArray<FBoneReference>
---@field CurrentAnimAsset UAnimationAsset
---@field CurrentAnimAssetTime float
---@field RotationAxis EAxis::Type
---@field DistributedBoneOrientationAlpha float
---@field RotationInterpSpeed float
---@field CounterCompensateInterpSpeed float
---@field MaxCorrectionDegrees float
---@field MaxRootMotionDeltaToCompensateDegrees float
---@field bCounterCompenstateInterpolationByRootMotion boolean
---@field bScaleByGlobalBlendWeight boolean
---@field bUseManualRootMotionVelocity boolean
---@field ManualRootMotionVelocity FVector
---@field WarpingSpace EOrientationWarpingSpace
---@field WarpingSpaceTransform FTransform
local FAnimNode_OrientationWarping = {}



---@class FAnimNode_OverrideRootMotion : FAnimNode_Base
---@field Source FPoseLink
local FAnimNode_OverrideRootMotion = {}



---@class FAnimNode_SlopeWarping : FAnimNode_SkeletalControlBase
---@field IKFootRootBone FBoneReference
---@field PelvisBone FBoneReference
---@field FeetDefinitions TArray<FSlopeWarpingFootDefinition>
---@field FeetData TArray<FSlopeWarpingFootData>
---@field PelvisOffsetInterpolator FVectorRK4SpringInterpolator
---@field GravityDir FVector
---@field CustomFloorOffset FVector
---@field CachedDeltaTime float
---@field TargetFloorNormalWorldSpace FVector
---@field FloorNormalInterpolator FVectorRK4SpringInterpolator
---@field TargetFloorOffsetLocalSpace FVector
---@field FloorOffsetInterpolator FVectorRK4SpringInterpolator
---@field MaxStepHeight float
---@field bKeepMeshInsideOfCapsule boolean
---@field bPullPelvisDown boolean
---@field bUseCustomFloorOffset boolean
---@field bWasOnGround boolean
---@field bShowDebug boolean
---@field bFloorSmoothingInitialized boolean
---@field ActorLocation FVector
---@field GravityDirCompSpace FVector
local FAnimNode_SlopeWarping = {}



---@class FAnimNode_Steering : FAnimNode_SkeletalControlBase
---@field TargetOrientation FQuat
---@field bMirrored boolean
---@field ProceduralTargetTime float
---@field TargetTime float
---@field AnimatedTargetTime float
---@field RootMotionThreshold float
---@field DisableSteeringBelowSpeed float
---@field DisableAdditiveBelowSpeed float
---@field MinScaleRatio float
---@field MaxScaleRatio float
---@field MirrorDataTable UMirrorDataTable
---@field CurrentAnimAsset UAnimationAsset
---@field CurrentAnimAssetTime float
local FAnimNode_Steering = {}



---@class FAnimNode_StrideWarping : FAnimNode_SkeletalControlBase
---@field Mode EWarpingEvaluationMode
---@field StrideDirection FVector
---@field StrideScale float
---@field LocomotionSpeed float
---@field MinRootMotionSpeedThreshold float
---@field PelvisBone FBoneReference
---@field IKFootRootBone FBoneReference
---@field FootDefinitions TArray<FStrideWarpingFootDefinition>
---@field StrideScaleModifier FInputClampConstants
---@field FloorNormalDirection FWarpingVectorValue
---@field GravityDirection FWarpingVectorValue
---@field PelvisIKFootSolver FIKFootPelvisPullDownSolver
---@field bOrientStrideDirectionUsingFloorNormal boolean
---@field bCompensateIKUsingFKThighRotation boolean
---@field bClampIKUsingFKLimits boolean
---@field bDisableIfMissingRootMotion boolean
local FAnimNode_StrideWarping = {}



---@class FAnimNode_WarpTest : FAnimNode_Base
---@field Source FPoseLink
---@field Transforms TArray<FTransform>
---@field SecondsToWait float
local FAnimNode_WarpTest = {}



---@class FFootPlacemenLegDefinition
---@field FKFootBone FBoneReference
---@field IKFootBone FBoneReference
---@field BallBone FBoneReference
---@field NumBonesInLimb int32
---@field SpeedCurveName FName
---@field DisableLockCurveName FName
---@field DisableLegCurveName FName
local FFootPlacemenLegDefinition = {}



---@class FFootPlacementInterpolationSettings
---@field UnplantLinearStiffness float
---@field UnplantLinearDamping float
---@field UnplantAngularStiffness float
---@field UnplantAngularDamping float
---@field SeparationStiffness float
---@field SeparationDamping float
---@field FloorLinearStiffness float
---@field FloorLinearDamping float
---@field FloorAngularStiffness float
---@field FloorAngularDamping float
---@field bEnableFloorInterpolation boolean
---@field bSmoothRootBone boolean
---@field bEnableSeparationInterpolation boolean
local FFootPlacementInterpolationSettings = {}



---@class FFootPlacementPelvisSettings
---@field MaxOffset float
---@field LinearStiffness float
---@field LinearDamping float
---@field HorizontalRebalancingWeight float
---@field MaxOffsetHorizontal float
---@field HeelLiftRatio float
---@field PelvisHeightMode EPelvisHeightMode
---@field ActorMovementCompensationMode EActorMovementCompensationMode
---@field bEnableInterpolation boolean
---@field bDisablePelvisOffsetInAir boolean
---@field DisablePelvisCurveName FName
local FFootPlacementPelvisSettings = {}



---@class FFootPlacementPlantSettings
---@field SpeedThreshold float
---@field DistanceToGround float
---@field LockType EFootPlacementLockType
---@field UnplantRadius float
---@field ReplantRadiusRatio float
---@field UnplantAngle float
---@field ReplantAngleRatio float
---@field MaxExtensionRatio float
---@field MinExtensionRatio float
---@field SeparatingDistance float
---@field UnalignmentSpeedThreshold float
---@field AnkleTwistReduction float
---@field bReconstructWorldPlantFromVelocity boolean
---@field bAdjustHeelBeforePlanting boolean
local FFootPlacementPlantSettings = {}



---@class FFootPlacementRootDefinition
---@field PelvisBone FBoneReference
---@field IKRootBone FBoneReference
local FFootPlacementRootDefinition = {}



---@class FFootPlacementTraceSettings
---@field StartOffset float
---@field EndOffset float
---@field SweepRadius float
---@field bDisableComplexTrace boolean
---@field ComplexTraceChannel ETraceTypeQuery
---@field MaxGroundPenetration float
---@field SimpleTraceChannel ETraceTypeQuery
---@field bEnabled boolean
local FFootPlacementTraceSettings = {}



---@class FOffsetRootBoneAnimNodeReference : FAnimNodeReference
local FOffsetRootBoneAnimNodeReference = {}


---@class FSlopeWarpingFootData
local FSlopeWarpingFootData = {}


---@class FSlopeWarpingFootDefinition
---@field IKFootBone FBoneReference
---@field FKFootBone FBoneReference
---@field NumBonesInLimb int32
---@field FootSize float
local FSlopeWarpingFootDefinition = {}



---@class FStrideWarpingFootDefinition
---@field IKFootBone FBoneReference
---@field FKFootBone FBoneReference
---@field ThighBone FBoneReference
local FStrideWarpingFootDefinition = {}



---@class UAnimationWarpingLibrary : UBlueprintFunctionLibrary
local UAnimationWarpingLibrary = {}

---@param InCurve UCurveVector
---@param Time float
---@param OutValue FVector
function UAnimationWarpingLibrary:GetVectorValueFromCurve(InCurve, Time, OutValue) end
---@param Node FAnimNodeReference
function UAnimationWarpingLibrary:GetOffsetRootTransform(Node) end
---@param InCurve UCurveFloat
---@param Time float
---@param OutValue float
function UAnimationWarpingLibrary:GetFloatValueFromCurve(InCurve, Time, OutValue) end
---@param Animation UAnimSequenceBase
---@param CurveName FName
---@param Time float
---@param OutValue float
function UAnimationWarpingLibrary:GetCurveValueFromAnimation(Animation, CurveName, Time, OutValue) end
---@param Node FAnimNodeReference
---@param OffsetRootBoneNode FOffsetRootBoneAnimNodeReference
---@param Result boolean
function UAnimationWarpingLibrary:ConvertToOffsetRootBoneNodePure(Node, OffsetRootBoneNode, Result) end
---@param OffsetRootBoneNode FOffsetRootBoneAnimNodeReference
---@param TranslationWorld FVector
---@param RotationWorld FQuat
function UAnimationWarpingLibrary:ApplyDeltaToOffsetRootBone(OffsetRootBoneNode, TranslationWorld, RotationWorld) end


