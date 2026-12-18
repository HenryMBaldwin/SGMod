---@meta

---@class FAnimNode_IKRig : FAnimNode_CustomProperty
---@field Source FPoseLink
---@field RigDefinitionAsset UIKRigDefinition
---@field Goals TArray<FIKRigGoal>
---@field bStartFromRefPose boolean
---@field AlphaInputType EAnimAlphaInputType
---@field bAlphaBoolEnabled boolean
---@field Alpha float
---@field AlphaScaleBias FInputScaleBias
---@field AlphaBoolBlend FInputAlphaBoolBlend
---@field AlphaCurveName FName
---@field AlphaScaleBiasClamp FInputScaleBiasClamp
---@field GoalCreators TArray<UActorComponent>
local FAnimNode_IKRig = {}



---@class FAnimNode_RetargetPoseFromMesh : FAnimNode_CustomProperty
---@field Source FPoseLink
---@field RetargetFrom ERetargetSourceMode
---@field SourceMeshComponent TWeakObjectPtr<USkeletalMeshComponent>
---@field IKRetargeterAsset UIKRetargeter
---@field CustomRetargetProfile FRetargetProfile
---@field bUseCustomOverrideSets boolean
---@field OverrideSetsToApply TArray<FName>
---@field LODThreshold int32
---@field LODThresholdForIK int32
---@field bSuppressWarnings boolean
---@field bUseAttachedParent boolean
---@field RuntimeVariables FInstancedPropertyBag
---@field BoundCurveValues TMap<FName, float>
local FAnimNode_RetargetPoseFromMesh = {}



---@class FBoneChain
---@field ChainName FName
---@field StartBone FBoneReference
---@field EndBone FBoneReference
---@field IKGoalName FName
local FBoneChain = {}



---@class FCurveRemapPair
---@field SourceCurve FName
---@field TargetCurve FName
local FCurveRemapPair = {}



---@class FFilterBoneData
---@field TargetBone FBoneReference
local FFilterBoneData = {}



---@class FFloorConstraintChainSettings : FIKRetargetOpSkeletonProvider
---@field TargetChainName FName
---@field EnableFloorConstraint boolean
---@field Alpha double
---@field MaintainHeightOffset double
---@field bUseFoot boolean
---@field bUseToes boolean
---@field Foot FFloorConstraintFootDefinition
---@field Toes FFloorConstraintToesDefinition
local FFloorConstraintChainSettings = {}



---@class FFloorConstraintFootDefinition
---@field MedialOffset double
---@field LateralOffset double
---@field HeelOffset double
---@field ToeOffset double
---@field VerticalOffset double
local FFloorConstraintFootDefinition = {}



---@class FFloorConstraintToeDefinition
---@field ToeBone FBoneReference
---@field Length double
---@field YawOffset double
---@field VerticalOffset double
local FFloorConstraintToeDefinition = {}



---@class FFloorConstraintToesDefinition
---@field Alpha double
---@field Responsiveness float
---@field CutoffFrequency float
---@field VelocityCutoffFrequency float
---@field AllToes TArray<FFloorConstraintToeDefinition>
local FFloorConstraintToesDefinition = {}



---@class FGoalBone
local FGoalBone = {}


---@class FIKRetargetAdditivePoseOp : FIKRetargetOpBase
---@field Settings FIKRetargetAdditivePoseOpSettings
local FIKRetargetAdditivePoseOp = {}



---@class FIKRetargetAdditivePoseOpSettings : FIKRetargetOpSettingsBase
---@field PoseToApply FName
---@field Alpha float
local FIKRetargetAdditivePoseOpSettings = {}



---@class FIKRetargetAlignPoleVectorOp : FIKRetargetOpBase
---@field Settings FIKRetargetAlignPoleVectorOpSettings
---@field ChainMapping FRetargetChainMapping
local FIKRetargetAlignPoleVectorOp = {}



---@class FIKRetargetAlignPoleVectorOpSettings : FIKRetargetOpSettingsBase
---@field IKRigAsset UIKRigDefinition
---@field ChainsToAlign TArray<FRetargetPoleVectorSettings>
---@field Alpha double
local FIKRetargetAlignPoleVectorOpSettings = {}



---@class FIKRetargetBlendToSourceChainSettings
---@field TargetChainName FName
---@field BlendToSource double
---@field TranslationAlpha double
---@field RotationAlpha double
---@field TranslationPerAxisAlpha FVector
---@field ApplyPelvisOffset double
local FIKRetargetBlendToSourceChainSettings = {}



---@class FIKRetargetBlendToSourceOp : FIKRetargetOpBase
---@field Settings FIKRetargetBlendToSourceOpSettings
local FIKRetargetBlendToSourceOp = {}



---@class FIKRetargetBlendToSourceOpSettings : FIKRetargetOpSettingsBase
---@field Chains TArray<FIKRetargetBlendToSourceChainSettings>
---@field Alpha double
---@field DebugDrawSize double
local FIKRetargetBlendToSourceOpSettings = {}



---@class FIKRetargetCopyBasePoseOp : FIKRetargetOpBase
---@field Settings FIKRetargetCopyBasePoseOpSettings
local FIKRetargetCopyBasePoseOp = {}



---@class FIKRetargetCopyBasePoseOpSettings : FIKRetargetOpSettingsBase
---@field bCopyBasePose boolean
---@field CopyFromStart FBoneReference
---@field BonesToExclude TArray<FBoneReference>
---@field CopyBasePoseRoot FName
local FIKRetargetCopyBasePoseOpSettings = {}



---@class FIKRetargetCurveRemapOp : FIKRetargetCurvesOpBase
---@field Settings FIKRetargetCurveRemapOpSettings
local FIKRetargetCurveRemapOp = {}



---@class FIKRetargetCurveRemapOpSettings : FIKRetargetOpSettingsBase
---@field bCopyAllSourceCurves boolean
---@field bRemapCurves boolean
---@field CurvesToRemap TArray<FCurveRemapPair>
local FIKRetargetCurveRemapOpSettings = {}



---@class FIKRetargetCurvesOpBase : FIKRetargetOpBase
---@field bTakeInputCurvesFromSourceAnimInstance boolean
local FIKRetargetCurvesOpBase = {}



---@class FIKRetargetFKChainsOp : FIKRetargetOpBase
---@field Settings FIKRetargetFKChainsOpSettings
---@field ChainMapping FRetargetChainMapping
local FIKRetargetFKChainsOp = {}



---@class FIKRetargetFKChainsOpSettings : FIKRetargetOpSettingsBase
---@field IKRigAsset UIKRigDefinition
---@field ChainsToRetarget TArray<FRetargetFKChainSettings>
---@field bDrawChainLines boolean
---@field bDrawSingleBoneChains boolean
---@field ChainDrawThickness double
---@field ChainDrawSize double
---@field ChainMapping FRetargetChainMapping
local FIKRetargetFKChainsOpSettings = {}



---@class FIKRetargetFilterBoneOp : FIKRetargetOpBase
---@field Settings FIKRetargetFilterBoneOpSettings
local FIKRetargetFilterBoneOp = {}



---@class FIKRetargetFilterBoneOpSettings : FIKRetargetOpSettingsBase
---@field BonesToFilter TArray<FFilterBoneData>
---@field Alpha double
---@field FilterSettings FOneEuroFilterSettings
---@field bResetPlayback boolean
local FIKRetargetFilterBoneOpSettings = {}



---@class FIKRetargetFloorConstraintOp : FIKRetargetOpBase
---@field Settings FIKRetargetFloorConstraintOpSettings
local FIKRetargetFloorConstraintOp = {}



---@class FIKRetargetFloorConstraintOpSettings : FIKRetargetOpSettingsBase
---@field ChainsToAffect TArray<FFloorConstraintChainSettings>
---@field Alpha double
---@field HeightFalloffOffset double
---@field HeightFalloffDistance double
local FIKRetargetFloorConstraintOpSettings = {}



---@class FIKRetargetIKChainsOp : FIKRetargetOpBase
---@field Settings FIKRetargetIKChainsOpSettings
local FIKRetargetIKChainsOp = {}



---@class FIKRetargetIKChainsOpSettings : FIKRetargetOpSettingsBase
---@field ChainsToRetarget TArray<FRetargetIKChainSettings>
---@field bDrawFinalGoals boolean
---@field bDrawSourceLocations boolean
---@field GoalDrawSize double
---@field GoalDrawThickness double
local FIKRetargetIKChainsOpSettings = {}



---@class FIKRetargetOffsetGoalsChainSettings
---@field TargetChainName FName
---@field Alpha double
---@field GlobalTranslationOffset FVector
---@field LocalTranslationOffset FVector
---@field GlobalRotationOffset FRotator
---@field LocalRotationOffset FRotator
local FIKRetargetOffsetGoalsChainSettings = {}



---@class FIKRetargetOffsetGoalsOp : FIKRetargetOpBase
---@field Settings FIKRetargetOffsetGoalsOpSettings
local FIKRetargetOffsetGoalsOp = {}



---@class FIKRetargetOffsetGoalsOpSettings : FIKRetargetOpSettingsBase
---@field Chains TArray<FIKRetargetOffsetGoalsChainSettings>
---@field Alpha double
---@field TranslationAlpha double
---@field RotationAlpha double
local FIKRetargetOffsetGoalsOpSettings = {}



---@class FIKRetargetOpBase
---@field Name FName
---@field ParentOpName FName
---@field bIsEnabled boolean
local FIKRetargetOpBase = {}



---@class FIKRetargetOpSettingsBase : FIKRetargetOpSkeletonProvider
---@field bEnabled boolean
---@field LODThreshold int32
---@field bDebugDraw boolean
local FIKRetargetOpSettingsBase = {}



---@class FIKRetargetOpSkeletonProvider
local FIKRetargetOpSkeletonProvider = {}


---@class FIKRetargetPelvisMotionOp : FIKRetargetOpBase
---@field Settings FIKRetargetPelvisMotionOpSettings
local FIKRetargetPelvisMotionOp = {}



---@class FIKRetargetPelvisMotionOpSettings : FIKRetargetOpSettingsBase
---@field SourcePelvisBone FBoneReference
---@field TargetPelvisBone FBoneReference
---@field BlendToAbsoluteOffset FVector
---@field FloorConstraintWeight double
---@field SourceCrotchOffset double
---@field TargetCrotchOffset double
---@field bUseGroundFalloff boolean
---@field GroundFalloffHeightPercent double
---@field RotationAlpha double
---@field RotationOffsetLocal FRotator
---@field RotationOffsetGlobal FRotator
---@field TranslationAlpha double
---@field TranslationOffsetLocal FVector
---@field TranslationOffsetGlobal FVector
---@field BlendToSourceTranslation double
---@field BlendToSourceTranslationWeights FVector
---@field ScaleHorizontal double
---@field ScaleVertical double
---@field AffectIKHorizontal double
---@field AffectIKVertical double
---@field DebugDrawSize double
---@field DebugDrawThickness double
---@field TranslationOffset FVector
---@field RotationOffset FRotator
---@field bEnableDebugDraw boolean
local FIKRetargetPelvisMotionOpSettings = {}



---@class FIKRetargetPinBoneOp : FIKRetargetOpBase
---@field Settings FIKRetargetPinBoneOpSettings
local FIKRetargetPinBoneOp = {}



---@class FIKRetargetPinBoneOpSettings : FIKRetargetOpSettingsBase
---@field BonesToPin TArray<FPinBoneData>
---@field SkeletonToCopyFrom ERetargetSourceOrTarget
---@field bCopyTranslation boolean
---@field TranslationMode EPinBoneTranslationMode
---@field bCopyRotation boolean
---@field RotationMode EPinBoneRotationMode
---@field bCopyScale boolean
---@field bPropagateToChildren boolean
---@field GlobalOffset FTransform
---@field LocalOffset FTransform
local FIKRetargetPinBoneOpSettings = {}



---@class FIKRetargetPose
---@field RootTranslationOffset FVector
---@field BoneRotationOffsets TMap<FName, FQuat>
local FIKRetargetPose = {}



---@class FIKRetargetPoseOp : FIKRetargetOpBase
---@field Settings FIKRetargetPoseOpSettings
local FIKRetargetPoseOp = {}



---@class FIKRetargetPoseOpSettings : FIKRetargetOpSettingsBase
---@field bOverrideSourcePose boolean
---@field SourcePoseToUse FName
---@field bOverrideTargetPose boolean
---@field TargetPoseToUse FName
local FIKRetargetPoseOpSettings = {}



---@class FIKRetargetRootMotionOp : FIKRetargetOpBase
---@field Settings FIKRetargetRootMotionOpSettings
local FIKRetargetRootMotionOp = {}



---@class FIKRetargetRootMotionOpSettings : FIKRetargetOpSettingsBase
---@field SourceRoot FBoneReference
---@field TargetRoot FBoneReference
---@field RootMotionSource ERootMotionSource
---@field TargetPelvis FBoneReference
---@field bRotateWithPelvis boolean
---@field RootHeightSource ERootMotionHeightSource
---@field GlobalOffset FTransform
---@field bMaintainOffsetFromPelvis boolean
---@field bPropagateToNonRetargetedChildren boolean
---@field SourceRootBone FName
---@field TargetRootBone FName
---@field TargetPelvisBone FName
local FIKRetargetRootMotionOpSettings = {}



---@class FIKRetargetRunIKRigChainSettings
---@field TargetChainName FName
---@field bEnableIK boolean
---@field ChainPositionAlpha double
---@field ChainRotationAlpha double
---@field bOverrideGoalAlpha boolean
---@field FinalPositionAlpha double
---@field FinalRotationAlpha double
local FIKRetargetRunIKRigChainSettings = {}



---@class FIKRetargetRunIKRigOp : FIKRetargetOpBase
---@field Settings FIKRetargetRunIKRigOpSettings
---@field ChainMapping FRetargetChainMapping
local FIKRetargetRunIKRigOp = {}



---@class FIKRetargetRunIKRigOpSettings : FIKRetargetOpSettingsBase
---@field Chains TArray<FIKRetargetRunIKRigChainSettings>
---@field IKRigAsset UIKRigDefinition
---@field bDrawGoals boolean
---@field bDrawGoalBoneLocations boolean
---@field GoalDrawSize double
---@field GoalDrawThickness double
local FIKRetargetRunIKRigOpSettings = {}



---@class FIKRetargetScaleGoalsChainSettings
---@field TargetChainName FName
---@field ScaleVertical double
---@field ScaleHorizontal double
---@field ScaleAlongChain double
local FIKRetargetScaleGoalsChainSettings = {}



---@class FIKRetargetScaleGoalsOp : FIKRetargetOpBase
---@field Settings FIKRetargetScaleGoalsOpSettings
local FIKRetargetScaleGoalsOp = {}



---@class FIKRetargetScaleGoalsOpSettings : FIKRetargetOpSettingsBase
---@field Chains TArray<FIKRetargetScaleGoalsChainSettings>
---@field Alpha double
local FIKRetargetScaleGoalsOpSettings = {}



---@class FIKRetargetScaleSourceOp : FIKRetargetOpBase
---@field Settings FIKRetargetScaleSourceOpSettings
local FIKRetargetScaleSourceOp = {}



---@class FIKRetargetScaleSourceOpSettings : FIKRetargetOpSettingsBase
---@field SourceScaleFactor double
---@field ScalePivot EScaleSourcePivot
---@field ScalePivotBone FBoneReference
---@field bProjectScalePivotToFloor boolean
local FIKRetargetScaleSourceOpSettings = {}



---@class FIKRetargetSpeedPlantingOp : FIKRetargetOpBase
---@field Settings FIKRetargetSpeedPlantingOpSettings
local FIKRetargetSpeedPlantingOp = {}



---@class FIKRetargetSpeedPlantingOpSettings : FIKRetargetOpSettingsBase
---@field ChainsToSpeedPlant TArray<FRetargetSpeedPlantingSettings>
---@field Alpha float
---@field SpeedThreshold double
---@field BlendMethod ESpeedPlantBlendMethod
---@field MaxBlendSpeed double
---@field TimeToMaxSpeed double
---@field ArrivalSpeedGain double
---@field SpringStrength double
---@field Stiffness double
---@field DebugDrawSize double
local FIKRetargetSpeedPlantingOpSettings = {}



---@class FIKRetargetStretchChainOp : FIKRetargetOpBase
---@field Settings FIKRetargetStretchChainOpSettings
---@field ChainMapping FRetargetChainMapping
local FIKRetargetStretchChainOp = {}



---@class FIKRetargetStretchChainOpSettings : FIKRetargetOpSettingsBase
---@field IKRigAsset UIKRigDefinition
---@field ChainsToStretch TArray<FRetargetStretchChainSettings>
local FIKRetargetStretchChainOpSettings = {}



---@class FIKRetargetStrideWarpingOp : FIKRetargetOpBase
---@field Settings FIKRetargetStrideWarpingOpSettings
local FIKRetargetStrideWarpingOp = {}



---@class FIKRetargetStrideWarpingOpSettings : FIKRetargetOpSettingsBase
---@field ChainSettings TArray<FRetargetStrideWarpChainSettings>
---@field Alpha float
---@field DirectionSource EWarpingDirectionSource
---@field ForwardDirection EBasicAxis
---@field DirectionChain FName
---@field WarpForwards double
---@field SidewaysOffset double
---@field WarpSplay double
---@field DebugDrawSize double
---@field DebugDrawThickness double
---@field bEnableDebugDraw boolean
local FIKRetargetStrideWarpingOpSettings = {}



---@class FIKRetargetWeaponGoalOp : FIKRetargetOpBase
---@field Settings FIKRetargetWeaponGoalsOpSettings
local FIKRetargetWeaponGoalOp = {}



---@class FIKRetargetWeaponGoalsOpSettings : FIKRetargetOpSettingsBase
---@field LeftWeaponBone FBoneReference
---@field RightWeaponBone FBoneReference
---@field LeftHandAttachBone FBoneReference
---@field RightHandAttachBone FBoneReference
---@field LeftHandBone FBoneReference
---@field RightHandBone FBoneReference
---@field IKHandLeftBone FBoneReference
---@field IKHandRightBone FBoneReference
---@field IKHandGun FBoneReference
---@field Alpha float
---@field bEnableWeaponScale boolean
---@field WeaponScale double
---@field bSnapIKHandGun boolean
---@field LeftRightHandIKAlpha double
---@field LeftHandIKAlpha double
---@field RightHandIKAlpha double
---@field bSuppressMissingBoneWarnings boolean
local FIKRetargetWeaponGoalsOpSettings = {}



---@class FIKRigBodyMoverGoalSettings : FIKRigGoalSettingsBase
---@field BoneName FName
---@field InfluenceMultiplier float
local FIKRigBodyMoverGoalSettings = {}



---@class FIKRigBodyMoverSettings : FIKRigSolverSettingsBase
---@field StartBone FName
---@field PositionAlpha float
---@field PositionPositiveX float
---@field PositionNegativeX float
---@field PositionPositiveY float
---@field PositionNegativeY float
---@field PositionPositiveZ float
---@field PositionNegativeZ float
---@field RotationAlpha float
---@field RotateXAlpha float
---@field RotateYAlpha float
---@field RotateZAlpha float
local FIKRigBodyMoverSettings = {}



---@class FIKRigBodyMoverSolver : FIKRigSolverBase
---@field Settings FIKRigBodyMoverSettings
---@field AllGoalSettings TArray<FIKRigBodyMoverGoalSettings>
local FIKRigBodyMoverSolver = {}



---@class FIKRigBoneSettingsBase : FIKRigSettingsBase
---@field bone FName
local FIKRigBoneSettingsBase = {}



---@class FIKRigFBIKBoneSettings : FIKRigBoneSettingsBase
---@field RotationStiffness float
---@field PositionStiffness float
---@field X EPBIKLimitType
---@field MinX float
---@field MaxX float
---@field Y EPBIKLimitType
---@field MinY float
---@field MaxY float
---@field Z EPBIKLimitType
---@field MinZ float
---@field MaxZ float
---@field bUsePreferredAngles boolean
---@field PreferredAngles FVector
local FIKRigFBIKBoneSettings = {}



---@class FIKRigFBIKGoalSettings : FIKRigGoalSettingsBase
---@field BoneName FName
---@field ChainDepth int32
---@field StrengthAlpha float
---@field PullChainAlpha float
---@field PinRotation float
---@field IndexInSolver int32
local FIKRigFBIKGoalSettings = {}



---@class FIKRigFBIKSettings : FIKRigSolverSettingsBase
---@field RootBone FName
---@field Iterations int32
---@field SubIterations int32
---@field MassMultiplier float
---@field bAllowStretch boolean
---@field RootBehavior EPBIKRootBehavior
---@field PrePullRootSettings FRootPrePullSettings
---@field GlobalPullChainAlpha float
---@field MaxAngle float
---@field OverRelaxation float
local FIKRigFBIKSettings = {}



---@class FIKRigFullBodyIKSolver : FIKRigSolverBase
---@field Settings FIKRigFBIKSettings
---@field AllGoalSettings TArray<FIKRigFBIKGoalSettings>
---@field AllBoneSettings TArray<FIKRigFBIKBoneSettings>
local FIKRigFullBodyIKSolver = {}



---@class FIKRigGoal
---@field Name FName
---@field BoneName FName
---@field TransformSource EIKRigGoalTransformSource
---@field SourceBone FBoneReference
---@field position FVector
---@field Rotation FRotator
---@field PositionAlpha float
---@field RotationAlpha float
---@field PositionSpace EIKRigGoalSpace
---@field RotationSpace EIKRigGoalSpace
---@field FinalBlendedPosition FVector
---@field FinalBlendedRotation FQuat
---@field bEnabled boolean
local FIKRigGoal = {}



---@class FIKRigGoalContainer
local FIKRigGoalContainer = {}


---@class FIKRigGoalInput
---@field GoalName FName
---@field Transform FTransform
---@field PositionAlpha double
---@field RotationAlpha double
local FIKRigGoalInput = {}



---@class FIKRigGoalSettingsBase : FIKRigSettingsBase
---@field Goal FName
local FIKRigGoalSettingsBase = {}



---@class FIKRigInputSkeleton
local FIKRigInputSkeleton = {}


---@class FIKRigLimbSolver : FIKRigSolverBase
---@field Settings FIKRigLimbSolverSettings
local FIKRigLimbSolver = {}



---@class FIKRigLimbSolverSettings : FLimbSolverSettings
---@field StartBone FName
---@field GoalName FName
---@field EndBone FName
local FIKRigLimbSolverSettings = {}



---@class FIKRigPoleSolver : FIKRigSolverBase
---@field Settings FIKRigPoleSolverSettings
local FIKRigPoleSolver = {}



---@class FIKRigPoleSolverSettings : FIKRigSolverSettingsBase
---@field StartBone FName
---@field EndBone FName
---@field AimAtGoal FName
---@field Alpha float
local FIKRigPoleSolverSettings = {}



---@class FIKRigSetTransform : FIKRigSolverBase
---@field Settings FIKRigSetTransformSettings
local FIKRigSetTransform = {}



---@class FIKRigSetTransformSettings : FIKRigSolverSettingsBase
---@field Goal FName
---@field BoneToAffect FName
---@field PositionAlpha float
---@field RotationAlpha float
---@field Alpha float
---@field bPropagateToChildren boolean
local FIKRigSetTransformSettings = {}



---@class FIKRigSettingsBase
local FIKRigSettingsBase = {}


---@class FIKRigSkeleton
---@field SkeletalMesh USkeletalMesh
---@field BoneNames TArray<FName>
---@field ParentIndices TArray<int32>
---@field ExcludedBones TArray<FName>
---@field CurrentPoseGlobal TArray<FTransform>
---@field CurrentPoseLocal TArray<FTransform>
---@field RefPoseGlobal TArray<FTransform>
local FIKRigSkeleton = {}



---@class FIKRigSolverBase
---@field bIsEnabled boolean
local FIKRigSolverBase = {}



---@class FIKRigSolverSettingsBase : FIKRigSettingsBase
local FIKRigSolverSettingsBase = {}


---@class FIKRigStretchLimbBoneSettings : FIKRigBoneSettingsBase
---@field SquashDirection FVector
local FIKRigStretchLimbBoneSettings = {}



---@class FIKRigStretchLimbSettings : FIKRigSolverSettingsBase
---@field StartBone FName
---@field EndBone FName
---@field Goal FName
---@field bEnableStretching boolean
---@field MaximumStretchDistance double
---@field StretchStartPercent double
---@field RotationMode EStretchLimbRotationMode
---@field RotateEndBoneWithGoal double
---@field Iterations int32
---@field SquashMode EStretchLimbSquashMode
---@field SquashStrength double
local FIKRigStretchLimbSettings = {}



---@class FIKRigStretchLimbSolver : FIKRigSolverBase
---@field Settings FIKRigStretchLimbSettings
---@field AllBoneSettings TArray<FIKRigStretchLimbBoneSettings>
local FIKRigStretchLimbSolver = {}



---@class FIKRigWorkData
local FIKRigWorkData = {}


---@class FLimbLink
local FLimbLink = {}


---@class FLimbSolver
local FLimbSolver = {}


---@class FLimbSolverSettings : FIKRigSolverSettingsBase
---@field ReachPrecision float
---@field HingeRotationAxis EAxis::Type
---@field MaxIterations int32
---@field bEnableLimit boolean
---@field MinRotationAngle float
---@field bAveragePull boolean
---@field PullDistribution float
---@field ReachStepAlpha float
---@field bEnableTwistCorrection boolean
---@field EndBoneForwardAxis EAxis::Type
local FLimbSolverSettings = {}



---@class FOneEuroFilterSettings
---@field Responsiveness double
---@field CutoffFrequency double
---@field VelocityCutoffFrequency double
local FOneEuroFilterSettings = {}



---@class FPinBoneData
---@field BoneToCopyFrom FBoneReference
---@field BoneToCopyTo FBoneReference
---@field BoneToPin FName
---@field BoneToPinTo FName
local FPinBoneData = {}



---@class FRetargetChainMapping
---@field ChainMap TArray<FRetargetChainPair>
---@field SourceIKRig UIKRigDefinition
---@field TargetIKRig UIKRigDefinition
local FRetargetChainMapping = {}



---@class FRetargetChainPair
---@field TargetChainName FName
---@field SourceChainName FName
local FRetargetChainPair = {}



---@class FRetargetDefinition
---@field RootBone FName
---@field PelvisBone FName
---@field BoneChains TArray<FBoneChain>
local FRetargetDefinition = {}



---@class FRetargetFKChainSettings
---@field TargetChainName FName
---@field EnableFK boolean
---@field RotationMode EFKChainRotationMode
---@field RotationAlpha double
---@field TranslationMode EFKChainTranslationMode
---@field TranslationAlpha double
local FRetargetFKChainSettings = {}



---@class FRetargetGlobalSettings
---@field bEnableRoot boolean
---@field bEnableFK boolean
---@field bEnableIK boolean
---@field bEnablePost boolean
---@field bCopyBasePose boolean
---@field CopyBasePoseRoot FName
---@field SourceScaleFactor float
---@field bWarping boolean
---@field DirectionSource EWarpingDirectionSource
---@field ForwardDirection EBasicAxis
---@field DirectionChain FName
---@field WarpForwards float
---@field SidewaysOffset float
---@field WarpSplay float
local FRetargetGlobalSettings = {}



---@class FRetargetIKChainSettings
---@field TargetChainName FName
---@field EnableIK boolean
---@field BlendToSource double
---@field BlendToSourceTranslation double
---@field BlendToSourceRotation double
---@field BlendToSourceWeights FVector
---@field ApplyPelvisOffsetToSourceGoals boolean
---@field StaticOffset FVector
---@field StaticLocalOffset FVector
---@field StaticRotationOffset FRotator
---@field ScaleVertical double
---@field Extension double
local FRetargetIKChainSettings = {}



---@class FRetargetOpOverrides
---@field OpName FName
---@field PropertyOverrides TArray<FRetargetOpPropertyOverride>
---@field ScriptStruct UScriptStruct
local FRetargetOpOverrides = {}



---@class FRetargetOpProfile
---@field OpToApplySettingsTo FName
---@field SettingsToApply FInstancedStruct
local FRetargetOpProfile = {}



---@class FRetargetOpPropertyOverride
---@field PropertyPath FString
---@field PropertyPathHash uint32
---@field ValueAsString FString
---@field BoundVariableName FName
---@field BoundCurveName FName
local FRetargetOpPropertyOverride = {}



---@class FRetargetOverrideSet
---@field Name FName
---@field ParentName FName
---@field OpOverrides TArray<FRetargetOpOverrides>
---@field bActiveByDefault boolean
---@field DisplayOrder int32
local FRetargetOverrideSet = {}



---@class FRetargetPoleVectorSettings
---@field TargetChainName FName
---@field bEnabled boolean
---@field AlignAlpha double
---@field StaticAngularOffset double
---@field MaintainOffset boolean
local FRetargetPoleVectorSettings = {}



---@class FRetargetProfile
---@field RetargetOpProfiles TArray<FRetargetOpProfile>
---@field bApplyTargetRetargetPose boolean
---@field TargetRetargetPoseName FName
---@field bApplySourceRetargetPose boolean
---@field SourceRetargetPoseName FName
---@field bForceAllIKOff boolean
---@field bApplyChainSettings boolean
---@field ChainSettings TMap<FName, FTargetChainSettings>
---@field bApplyRootSettings boolean
---@field RootSettings FTargetRootSettings
---@field bApplyGlobalSettings boolean
---@field GlobalSettings FRetargetGlobalSettings
local FRetargetProfile = {}



---@class FRetargetSpeedPlantingSettings
---@field TargetChainName FName
---@field Alpha float
---@field SpeedCurveName FName
local FRetargetSpeedPlantingSettings = {}



---@class FRetargetStretchChainSettings
---@field TargetChainName FName
---@field bEnabled boolean
---@field MatchSourceLength double
---@field ScaleChainLength double
local FRetargetStretchChainSettings = {}



---@class FRetargetStrideWarpChainSettings
---@field TargetChainName FName
---@field EnableStrideWarping boolean
---@field Alpha float
local FRetargetStrideWarpChainSettings = {}



---@class FRetargetVariableContainer
---@field Bag FInstancedPropertyBag
local FRetargetVariableContainer = {}



---@class FRigUnit_IKRig : FRigUnit_HighlevelBaseMutable
---@field IKRigAsset UIKRigDefinition
---@field Goals TArray<FIKRigGoalInput>
---@field WorkData FIKRigWorkData
local FRigUnit_IKRig = {}



---@class FTargetChainFKSettings
---@field EnableFK boolean
---@field RotationMode ERetargetRotationMode
---@field RotationAlpha float
---@field TranslationMode ERetargetTranslationMode
---@field TranslationAlpha float
---@field PoleVectorMatching float
---@field PoleVectorMaintainOffset boolean
---@field PoleVectorOffset float
local FTargetChainFKSettings = {}



---@class FTargetChainIKSettings
---@field EnableIK boolean
---@field BlendToSource float
---@field BlendToSourceTranslation float
---@field BlendToSourceRotation float
---@field BlendToSourceWeights FVector
---@field StaticOffset FVector
---@field StaticLocalOffset FVector
---@field StaticRotationOffset FRotator
---@field ScaleVertical float
---@field Extension float
---@field bAffectedByIKWarping boolean
local FTargetChainIKSettings = {}



---@class FTargetChainSettings
---@field FK FTargetChainFKSettings
---@field IK FTargetChainIKSettings
---@field SpeedPlanting FTargetChainSpeedPlantSettings
local FTargetChainSettings = {}



---@class FTargetChainSpeedPlantSettings
---@field EnableSpeedPlanting boolean
---@field SpeedCurveName FName
---@field SpeedThreshold float
---@field UnplantStiffness float
---@field UnplantCriticalDamping float
local FTargetChainSpeedPlantSettings = {}



---@class FTargetRootSettings
---@field RotationAlpha float
---@field TranslationAlpha float
---@field BlendToSource float
---@field BlendToSourceWeights FVector
---@field ScaleHorizontal float
---@field ScaleVertical float
---@field TranslationOffset FVector
---@field RotationOffset FRotator
---@field AffectIKHorizontal float
---@field AffectIKVertical float
local FTargetRootSettings = {}



---@class IIKGoalCreatorInterface : IInterface
local IIKGoalCreatorInterface = {}

---@param OutGoals TMap<FName, FIKRigGoal>
function IIKGoalCreatorInterface:AddIKGoals(OutGoals) end


---@class UCurveRemapOp : URetargetOpBase
---@field CurvesToRemap TArray<FCurveRemapPair>
---@field bCopyAllSourceCurves boolean
local UCurveRemapOp = {}



---@class UIKRetargetAdditivePoseController : UIKRetargetOpControllerBase
local UIKRetargetAdditivePoseController = {}

---@param InSettings FIKRetargetAdditivePoseOpSettings
function UIKRetargetAdditivePoseController:SetSettings(InSettings) end
function UIKRetargetAdditivePoseController:GetSettings() end


---@class UIKRetargetAlignPoleVectorController : UIKRetargetOpControllerBase
local UIKRetargetAlignPoleVectorController = {}

---@param InSettings FIKRetargetAlignPoleVectorOpSettings
function UIKRetargetAlignPoleVectorController:SetSettings(InSettings) end
function UIKRetargetAlignPoleVectorController:GetSettings() end


---@class UIKRetargetBlendToSourceController : UIKRetargetOpControllerBase
local UIKRetargetBlendToSourceController = {}

---@param InSettings FIKRetargetBlendToSourceOpSettings
function UIKRetargetBlendToSourceController:SetSettings(InSettings) end
function UIKRetargetBlendToSourceController:GetSettings() end


---@class UIKRetargetCopyBasePoseController : UIKRetargetOpControllerBase
local UIKRetargetCopyBasePoseController = {}

---@param InSettings FIKRetargetCopyBasePoseOpSettings
function UIKRetargetCopyBasePoseController:SetSettings(InSettings) end
---@param InBoneName FName
function UIKRetargetCopyBasePoseController:SetCopyFromStart(InBoneName) end
function UIKRetargetCopyBasePoseController:ResetBonesToExclude() end
function UIKRetargetCopyBasePoseController:GetSettings() end
function UIKRetargetCopyBasePoseController:GetCopyFromStart() end
function UIKRetargetCopyBasePoseController:GetBonesToExclude() end
---@param InBoneName FName
function UIKRetargetCopyBasePoseController:AddBoneToExclude(InBoneName) end


---@class UIKRetargetCurveRemapController : UIKRetargetOpControllerBase
local UIKRetargetCurveRemapController = {}

---@param InSettings FIKRetargetCurveRemapOpSettings
function UIKRetargetCurveRemapController:SetSettings(InSettings) end
function UIKRetargetCurveRemapController:GetSettings() end


---@class UIKRetargetFKChainsController : UIKRetargetOpControllerBase
local UIKRetargetFKChainsController = {}

---@param InSettings FIKRetargetFKChainsOpSettings
function UIKRetargetFKChainsController:SetSettings(InSettings) end
function UIKRetargetFKChainsController:GetSettings() end


---@class UIKRetargetFilterBoneController : UIKRetargetOpControllerBase
local UIKRetargetFilterBoneController = {}

---@param InSettings FIKRetargetFilterBoneOpSettings
function UIKRetargetFilterBoneController:SetSettings(InSettings) end
function UIKRetargetFilterBoneController:GetSettings() end
function UIKRetargetFilterBoneController:GetAllBonesToFilter() end
function UIKRetargetFilterBoneController:ClearBonesToFilter() end
---@param InTargetBone FName
function UIKRetargetFilterBoneController:AddBoneToFilter(InTargetBone) end


---@class UIKRetargetFloorConstraintController : UIKRetargetOpControllerBase
local UIKRetargetFloorConstraintController = {}

---@param InSettings FIKRetargetFloorConstraintOpSettings
function UIKRetargetFloorConstraintController:SetSettings(InSettings) end
function UIKRetargetFloorConstraintController:GetSettings() end


---@class UIKRetargetGlobalSettings : UObject
---@field Settings FRetargetGlobalSettings
local UIKRetargetGlobalSettings = {}



---@class UIKRetargetIKChainsController : UIKRetargetOpControllerBase
local UIKRetargetIKChainsController = {}

---@param InSettings FIKRetargetIKChainsOpSettings
function UIKRetargetIKChainsController:SetSettings(InSettings) end
function UIKRetargetIKChainsController:GetSettings() end


---@class UIKRetargetOffsetGoalsController : UIKRetargetOpControllerBase
local UIKRetargetOffsetGoalsController = {}

---@param InSettings FIKRetargetOffsetGoalsOpSettings
function UIKRetargetOffsetGoalsController:SetSettings(InSettings) end
function UIKRetargetOffsetGoalsController:GetSettings() end


---@class UIKRetargetOpControllerBase : UObject
local UIKRetargetOpControllerBase = {}


---@class UIKRetargetPelvisMotionController : UIKRetargetOpControllerBase
local UIKRetargetPelvisMotionController = {}

---@param InTargetPelvisBone FName
function UIKRetargetPelvisMotionController:SetTargetPelvisBone(InTargetPelvisBone) end
---@param InSourcePelvisBone FName
function UIKRetargetPelvisMotionController:SetSourcePelvisBone(InSourcePelvisBone) end
---@param InSettings FIKRetargetPelvisMotionOpSettings
function UIKRetargetPelvisMotionController:SetSettings(InSettings) end
function UIKRetargetPelvisMotionController:GetTargetPelvisBone() end
function UIKRetargetPelvisMotionController:GetSourcePelvisBone() end
function UIKRetargetPelvisMotionController:GetSettings() end


---@class UIKRetargetPinBoneController : UIKRetargetOpControllerBase
local UIKRetargetPinBoneController = {}

---@param InSettings FIKRetargetPinBoneOpSettings
function UIKRetargetPinBoneController:SetSettings(InSettings) end
---@param InBoneToCopyFrom FName
---@param InBoneToCopyTo FName
function UIKRetargetPinBoneController:SetBonePair(InBoneToCopyFrom, InBoneToCopyTo) end
function UIKRetargetPinBoneController:GetSettings() end
function UIKRetargetPinBoneController:GetAllBonePairs() end
function UIKRetargetPinBoneController:ClearAllBonePairs() end


---@class UIKRetargetPoseController : UIKRetargetOpControllerBase
local UIKRetargetPoseController = {}

---@param InSettings FIKRetargetPoseOpSettings
function UIKRetargetPoseController:SetSettings(InSettings) end
function UIKRetargetPoseController:GetSettings() end


---@class UIKRetargetProcessor : UObject
local UIKRetargetProcessor = {}


---@class UIKRetargetRootMotionController : UIKRetargetOpControllerBase
local UIKRetargetRootMotionController = {}

---@param InTargetRootBone FName
function UIKRetargetRootMotionController:SetTargetRootBone(InTargetRootBone) end
---@param InTargetPelvisBone FName
function UIKRetargetRootMotionController:SetTargetPelvisBone(InTargetPelvisBone) end
---@param InSourceRootBone FName
function UIKRetargetRootMotionController:SetSourceRootBone(InSourceRootBone) end
---@param InSettings FIKRetargetRootMotionOpSettings
function UIKRetargetRootMotionController:SetSettings(InSettings) end
function UIKRetargetRootMotionController:GetTargetRootBone() end
function UIKRetargetRootMotionController:GetTargetPelvisBone() end
function UIKRetargetRootMotionController:GetSourceRootBone() end
function UIKRetargetRootMotionController:GetSettings() end


---@class UIKRetargetRunIKRigController : UIKRetargetOpControllerBase
local UIKRetargetRunIKRigController = {}

---@param InSettings FIKRetargetRunIKRigOpSettings
function UIKRetargetRunIKRigController:SetSettings(InSettings) end
function UIKRetargetRunIKRigController:GetSettings() end


---@class UIKRetargetScaleGoalsController : UIKRetargetOpControllerBase
local UIKRetargetScaleGoalsController = {}

---@param InSettings FIKRetargetScaleGoalsOpSettings
function UIKRetargetScaleGoalsController:SetSettings(InSettings) end
function UIKRetargetScaleGoalsController:GetSettings() end


---@class UIKRetargetScaleSourceController : UIKRetargetOpControllerBase
local UIKRetargetScaleSourceController = {}

---@param InSettings FIKRetargetScaleSourceOpSettings
function UIKRetargetScaleSourceController:SetSettings(InSettings) end
function UIKRetargetScaleSourceController:GetSettings() end


---@class UIKRetargetSpeedPlantingController : UIKRetargetOpControllerBase
local UIKRetargetSpeedPlantingController = {}

---@param InSettings FIKRetargetSpeedPlantingOpSettings
function UIKRetargetSpeedPlantingController:SetSettings(InSettings) end
function UIKRetargetSpeedPlantingController:GetSettings() end


---@class UIKRetargetStretchChainController : UIKRetargetOpControllerBase
local UIKRetargetStretchChainController = {}

---@param InSettings FIKRetargetStretchChainOpSettings
function UIKRetargetStretchChainController:SetSettings(InSettings) end
function UIKRetargetStretchChainController:GetSettings() end


---@class UIKRetargetStrideWarpingController : UIKRetargetOpControllerBase
local UIKRetargetStrideWarpingController = {}

---@param InSettings FIKRetargetStrideWarpingOpSettings
function UIKRetargetStrideWarpingController:SetSettings(InSettings) end
function UIKRetargetStrideWarpingController:GetSettings() end


---@class UIKRetargetWeaponGoalsOpController : UIKRetargetOpControllerBase
local UIKRetargetWeaponGoalsOpController = {}

---@param InSettings FIKRetargetWeaponGoalsOpSettings
function UIKRetargetWeaponGoalsOpController:SetSettings(InSettings) end
function UIKRetargetWeaponGoalsOpController:GetSettings() end


---@class UIKRetargeter : UObject
---@field Version int32
---@field SourceIKRigAsset UIKRigDefinition
---@field TargetIKRigAsset UIKRigDefinition
---@field RetargetOps TArray<FInstancedStruct>
---@field Profiles TMap<FName, FRetargetProfile>
---@field CurrentProfile FName
---@field OverrideSets TMap<FName, FRetargetOverrideSet>
---@field Variables FRetargetVariableContainer
---@field SourceRetargetPoses TMap<FName, FIKRetargetPose>
---@field TargetRetargetPoses TMap<FName, FIKRetargetPose>
---@field CurrentSourceRetargetPose FName
---@field CurrentTargetRetargetPose FName
---@field bRetargetRoot boolean
---@field bRetargetFK boolean
---@field bRetargetIK boolean
---@field TargetActorOffset float
---@field TargetActorScale float
---@field RetargetPoses TMap<FName, FIKRetargetPose>
---@field CurrentRetargetPose FName
---@field ChainMap FRetargetChainMapping
---@field ChainSettings TArray<URetargetChainSettings>
---@field RootSettings URetargetRootSettings
---@field GlobalSettings UIKRetargetGlobalSettings
---@field OpStack URetargetOpStack
local UIKRetargeter = {}

---@param RetargetProfile FRetargetProfile
---@param RootSettings FTargetRootSettings
function UIKRetargeter:SetRootSettingsInRetargetProfile(RetargetProfile, RootSettings) end
---@param RetargetProfile FRetargetProfile
---@param GlobalSettings FRetargetGlobalSettings
function UIKRetargeter:SetGlobalSettingsInRetargetProfile(RetargetProfile, GlobalSettings) end
---@param RetargetProfile FRetargetProfile
---@param SpeedPlantSettings FTargetChainSpeedPlantSettings
---@param TargetChainName FName
function UIKRetargeter:SetChainSpeedPlantSettingsInRetargetProfile(RetargetProfile, SpeedPlantSettings, TargetChainName) end
---@param RetargetProfile FRetargetProfile
---@param ChainSettings FTargetChainSettings
---@param TargetChainName FName
function UIKRetargeter:SetChainSettingsInRetargetProfile(RetargetProfile, ChainSettings, TargetChainName) end
---@param RetargetProfile FRetargetProfile
---@param IKSettings FTargetChainIKSettings
---@param TargetChainName FName
function UIKRetargeter:SetChainIKSettingsInRetargetProfile(RetargetProfile, IKSettings, TargetChainName) end
---@param RetargetProfile FRetargetProfile
---@param FKSettings FTargetChainFKSettings
---@param TargetChainName FName
function UIKRetargeter:SetChainFKSettingsInRetargetProfile(RetargetProfile, FKSettings, TargetChainName) end
function UIKRetargeter:HasTargetIKRig() end
function UIKRetargeter:HasSourceIKRig() end
---@param RetargetProfile FRetargetProfile
function UIKRetargeter:GetRootSettingsFromRetargetProfile(RetargetProfile) end
---@param RetargetAsset UIKRetargeter
---@param OptionalProfileName FName
---@param OutSettings FTargetRootSettings
function UIKRetargeter:GetRootSettingsFromRetargetAsset(RetargetAsset, OptionalProfileName, OutSettings) end
---@param RetargetProfile FRetargetProfile
function UIKRetargeter:GetGlobalSettingsFromRetargetProfile(RetargetProfile) end
---@param RetargetAsset UIKRetargeter
---@param OptionalProfileName FName
---@param OutSettings FRetargetGlobalSettings
function UIKRetargeter:GetGlobalSettingsFromRetargetAsset(RetargetAsset, OptionalProfileName, OutSettings) end
---@param RetargetAsset UIKRetargeter
---@param IKGoalName FName
function UIKRetargeter:GetChainUsingGoalFromRetargetAsset(RetargetAsset, IKGoalName) end
---@param RetargetProfile FRetargetProfile
---@param TargetChainName FName
function UIKRetargeter:GetChainSettingsFromRetargetProfile(RetargetProfile, TargetChainName) end
---@param RetargetAsset UIKRetargeter
---@param TargetChainName FName
---@param OptionalProfileName FName
function UIKRetargeter:GetChainSettingsFromRetargetAsset(RetargetAsset, TargetChainName, OptionalProfileName) end


---@class UIKRigBodyMoverController : UIKRigSolverControllerBase
local UIKRigBodyMoverController = {}

---@param InSettings FIKRigBodyMoverSettings
function UIKRigBodyMoverController:SetSolverSettings(InSettings) end
---@param InGoalName FName
---@param InSettings FIKRigBodyMoverGoalSettings
function UIKRigBodyMoverController:SetGoalSettings(InGoalName, InSettings) end
function UIKRigBodyMoverController:GetSolverSettings() end
---@param InGoalName FName
function UIKRigBodyMoverController:GetGoalSettings(InGoalName) end


---@class UIKRigComponent : UActorComponent
local UIKRigComponent = {}

---@param GoalName FName
---@param Transform FTransform
---@param PositionAlpha float
---@param RotationAlpha float
function UIKRigComponent:SetIKRigGoalTransform(GoalName, Transform, PositionAlpha, RotationAlpha) end
---@param GoalName FName
---@param position FVector
---@param Rotation FQuat
---@param PositionAlpha float
---@param RotationAlpha float
function UIKRigComponent:SetIKRigGoalPositionAndRotation(GoalName, position, Rotation, PositionAlpha, RotationAlpha) end
---@param Goal FIKRigGoal
function UIKRigComponent:SetIKRigGoal(Goal) end
function UIKRigComponent:ClearAllGoals() end


---@class UIKRigDefinition : UObject
---@field PreviewSkeletalMesh TSoftObjectPtr<USkeletalMesh>
---@field Skeleton FIKRigSkeleton
---@field Goals TArray<UIKRigEffectorGoal>
---@field SolverStack TArray<FInstancedStruct>
---@field RetargetDefinition FRetargetDefinition
---@field Solvers TArray<UIKRigSolver>
local UIKRigDefinition = {}



---@class UIKRigEffectorGoal : UObject
---@field GoalName FName
---@field BoneName FName
---@field PositionAlpha float
---@field RotationAlpha float
---@field CurrentTransform FTransform
---@field InitialTransform FTransform
local UIKRigEffectorGoal = {}



---@class UIKRigFBIKController : UIKRigSolverControllerBase
local UIKRigFBIKController = {}

---@param InSettings FIKRigFBIKSettings
function UIKRigFBIKController:SetSolverSettings(InSettings) end
---@param InGoalName FName
---@param InSettings FIKRigFBIKGoalSettings
function UIKRigFBIKController:SetGoalSettings(InGoalName, InSettings) end
---@param InBoneName FName
---@param InSettings FIKRigFBIKBoneSettings
function UIKRigFBIKController:SetBoneSettings(InBoneName, InSettings) end
function UIKRigFBIKController:GetSolverSettings() end
---@param InGoalName FName
function UIKRigFBIKController:GetGoalSettings(InGoalName) end
---@param InBoneName FName
function UIKRigFBIKController:GetBoneSettings(InBoneName) end


---@class UIKRigFBIKSolver : UIKRigSolver
---@field RootBone FName
---@field Iterations int32
---@field SubIterations int32
---@field MassMultiplier float
---@field bAllowStretch boolean
---@field RootBehavior EPBIKRootBehavior
---@field PrePullRootSettings FRootPrePullSettings
---@field PullChainAlpha float
---@field MaxAngle float
---@field OverRelaxation float
---@field Effectors TArray<UIKRig_FBIKEffector>
---@field BoneSettings TArray<UIKRig_FBIKBoneSettings>
local UIKRigFBIKSolver = {}

function UIKRigFBIKSolver:GetEffectors() end
function UIKRigFBIKSolver:GetBoneSettings() end


---@class UIKRigLimbSolverController : UIKRigSolverControllerBase
local UIKRigLimbSolverController = {}

---@param InSettings FIKRigLimbSolverSettings
function UIKRigLimbSolverController:SetSolverSettings(InSettings) end
function UIKRigLimbSolverController:GetSolverSettings() end


---@class UIKRigPoleSolverController : UIKRigSolverControllerBase
local UIKRigPoleSolverController = {}

---@param InSettings FIKRigPoleSolverSettings
function UIKRigPoleSolverController:SetSolverSettings(InSettings) end
function UIKRigPoleSolverController:GetSolverSettings() end


---@class UIKRigProcessor : UObject
local UIKRigProcessor = {}


---@class UIKRigSetTransformController : UIKRigSolverControllerBase
local UIKRigSetTransformController = {}

---@param InSettings FIKRigSetTransformSettings
function UIKRigSetTransformController:SetSolverSettings(InSettings) end
function UIKRigSetTransformController:GetSolverSettings() end


---@class UIKRigSolver : UObject
---@field bIsEnabled boolean
local UIKRigSolver = {}



---@class UIKRigSolverControllerBase : UObject
local UIKRigSolverControllerBase = {}

---@param bIsEnabled boolean
function UIKRigSolverControllerBase:SetEnabled(bIsEnabled) end
function UIKRigSolverControllerBase:GetEnabled() end


---@class UIKRig_BodyMover : UIKRigSolver
---@field RootBone FName
---@field PositionAlpha float
---@field PositionPositiveX float
---@field PositionNegativeX float
---@field PositionPositiveY float
---@field PositionNegativeY float
---@field PositionPositiveZ float
---@field PositionNegativeZ float
---@field RotationAlpha float
---@field RotateXAlpha float
---@field RotateYAlpha float
---@field RotateZAlpha float
---@field Effectors TArray<UIKRig_BodyMoverEffector>
local UIKRig_BodyMover = {}



---@class UIKRig_BodyMoverEffector : UObject
---@field GoalName FName
---@field BoneName FName
---@field InfluenceMultiplier float
local UIKRig_BodyMoverEffector = {}



---@class UIKRig_FBIKBoneSettings : UObject
---@field bone FName
---@field RotationStiffness float
---@field PositionStiffness float
---@field X EPBIKLimitType
---@field MinX float
---@field MaxX float
---@field Y EPBIKLimitType
---@field MinY float
---@field MaxY float
---@field Z EPBIKLimitType
---@field MinZ float
---@field MaxZ float
---@field bUsePreferredAngles boolean
---@field PreferredAngles FVector
local UIKRig_FBIKBoneSettings = {}



---@class UIKRig_FBIKEffector : UObject
---@field GoalName FName
---@field BoneName FName
---@field ChainDepth int32
---@field StrengthAlpha float
---@field PullChainAlpha float
---@field PinRotation float
local UIKRig_FBIKEffector = {}



---@class UIKRig_LimbEffector : UObject
---@field GoalName FName
---@field BoneName FName
local UIKRig_LimbEffector = {}



---@class UIKRig_LimbSolver : UIKRigSolver
---@field RootName FName
---@field ReachPrecision float
---@field HingeRotationAxis EAxis::Type
---@field MaxIterations int32
---@field bEnableLimit boolean
---@field MinRotationAngle float
---@field bAveragePull boolean
---@field PullDistribution float
---@field ReachStepAlpha float
---@field bEnableTwistCorrection boolean
---@field EndBoneForwardAxis EAxis::Type
---@field Effector UIKRig_LimbEffector
local UIKRig_LimbSolver = {}



---@class UIKRig_PoleSolver : UIKRigSolver
---@field RootName FName
---@field EndName FName
---@field Effector UIKRig_PoleSolverEffector
local UIKRig_PoleSolver = {}



---@class UIKRig_PoleSolverEffector : UObject
---@field GoalName FName
---@field BoneName FName
---@field Alpha float
local UIKRig_PoleSolverEffector = {}



---@class UIKRig_SetTransform : UIKRigSolver
---@field Goal FName
---@field RootBone FName
---@field Effector UIKRig_SetTransformEffector
local UIKRig_SetTransform = {}



---@class UIKRig_SetTransformEffector : UObject
---@field bEnablePosition boolean
---@field bEnableRotation boolean
---@field Alpha float
local UIKRig_SetTransformEffector = {}



---@class UPinBoneOp : URetargetOpBase
---@field BonesToPin TArray<FPinBoneData>
---@field PinTo ERetargetSourceOrTarget
---@field bCopyTranslation boolean
---@field bCopyRotation boolean
---@field bCopyScale boolean
---@field TranslationMode EPinBoneTranslationMode
---@field RotationMode EPinBoneRotationMode
---@field GlobalOffset FTransform
---@field LocalOffset FTransform
---@field bMaintainOffset boolean
---@field PinType EPinBoneType
local UPinBoneOp = {}



---@class URetargetChainSettings : UObject
---@field SourceChain FName
---@field TargetChain FName
---@field Settings FTargetChainSettings
---@field CopyPoseUsingFK boolean
---@field RotationMode ERetargetRotationMode
---@field RotationAlpha float
---@field TranslationMode ERetargetTranslationMode
---@field TranslationAlpha float
---@field DriveIKGoal boolean
---@field BlendToSource float
---@field BlendToSourceWeights FVector
---@field StaticOffset FVector
---@field StaticLocalOffset FVector
---@field StaticRotationOffset FRotator
---@field Extension float
---@field UseSpeedCurveToPlantIK boolean
---@field SpeedCurveName FName
---@field VelocityThreshold float
---@field UnplantStiffness float
---@field UnplantCriticalDamping float
local URetargetChainSettings = {}



---@class URetargetOpBase : UObject
---@field bIsEnabled boolean
local URetargetOpBase = {}



---@class URetargetOpStack : UObject
---@field RetargetOps TArray<URetargetOpBase>
local URetargetOpStack = {}



---@class URetargetProfileLibrary : UBlueprintFunctionLibrary
local URetargetProfileLibrary = {}

---@param InRetargetProfile FRetargetProfile
---@param InRetargetOpName FName
function URetargetProfileLibrary:GetOpControllerFromRetargetProfile(InRetargetProfile, InRetargetOpName) end
---@param InRetargetAsset UIKRetargeter
function URetargetProfileLibrary:CopyRetargetProfileFromRetargetAsset(InRetargetAsset) end


---@class URetargetRootSettings : UObject
---@field Settings FTargetRootSettings
---@field RetargetRootTranslation boolean
---@field GlobalScaleHorizontal float
---@field GlobalScaleVertical float
---@field BlendToSource FVector
---@field StaticOffset FVector
---@field StaticRotationOffset FRotator
local URetargetRootSettings = {}



---@class URootMotionGeneratorOp : URetargetOpBase
---@field SourceRootBone FName
---@field TargetRootBone FName
---@field TargetPelvisBone FName
---@field RootMotionSource ERootMotionSource
---@field RootHeightSource ERootMotionHeightSource
---@field bPropagateToNonRetargetedChildren boolean
---@field bMaintainOffsetFromPelvis boolean
---@field bRotateWithPelvis boolean
---@field GlobalOffset FTransform
local URootMotionGeneratorOp = {}



