---@meta

---@class APhysicsControlActor : AActor
---@field ControlComponent UPhysicsControlComponent
---@field ControlInitializerComponent UPhysicsControlInitializerComponent
local APhysicsControlActor = {}



---@class FAnimNode_RigidBodyWithControl : FAnimNode_SkeletalControlBase
---@field OverridePhysicsAsset UPhysicsAsset
---@field bDefaultToSkeletalMeshPhysicsAsset boolean
---@field OverrideWorldGravity FVector
---@field ExternalForce FVector
---@field ComponentLinearAccScale FVector
---@field ComponentLinearVelScale FVector
---@field ComponentAppliedLinearAccClamp FVector
---@field SimSpaceSettings FSimSpaceSettings
---@field CachedBoundsScale float
---@field bUpdateCacheEveryFrame boolean
---@field BaseBoneRef FBoneReference
---@field OverlapChannel ECollisionChannel
---@field SimulationSpace ESimulationSpace
---@field bCalculateVelocitiesForWorldGeometry boolean
---@field bForceDisableCollisionBetweenConstraintBodies boolean
---@field bUseExternalClothCollision boolean
---@field bMakeKinematicConstraints boolean
---@field bEnableWorldGeometry boolean
---@field bWorldGeometryCollisionEnabledHasPhysics boolean
---@field bWorldGeometryCollisionEnabledHasQuery boolean
---@field bWorldGeometryCollisionEnabledHasProbe boolean
---@field bOverrideWorldGravity boolean
---@field bTransferBoneVelocities boolean
---@field bFreezeIncomingPoseOnStart boolean
---@field PhysicsAssetConditioningConstraintPosition MapConstraintsBehaviorType
---@field PhysicsAssetConditioningConstraintOrientation MapConstraintsBehaviorType
---@field WorldSpaceMinimumScale float
---@field EvaluationResetTime float
---@field bEnableControls boolean
---@field PhysicsControlAsset UPhysicsControlAsset
---@field BoneToBodyNameMap TMap<FName, FName>
---@field CharacterSetupData FPhysicsControlCharacterSetupData
---@field bEnableCharacterSetupData boolean
---@field AdditionalControlsAndBodyModifiers FPhysicsControlAndBodyModifierCreationDatas
---@field AdditionalSets FPhysicsControlSetUpdates
---@field InitialControlAndBodyModifierUpdates FPhysicsControlControlAndModifierParameters
---@field ControlAndModifierParameters FPhysicsControlControlAndModifierParameters
---@field ControlAndModifierUpdates FPhysicsControlControlAndModifierUpdates
---@field ControlTargets FRigidBodyControlTargets
---@field KinematicTargets FRigidBodyKinematicTargets
---@field ForcesAndTorques FRigidBodyForcesAndTorques
---@field PhysicsAssetAuthoredSkeletalMesh USkeletalMesh
---@field ConstraintProfile FName
---@field ControlProfile FName
---@field BoundsVelocityMultiplier float
---@field MaxVelocityBoundsExpansion float
---@field bAllowCCD boolean
---@field SimulationTiming ESimulationTiming
local FAnimNode_RigidBodyWithControl = {}



---@class FInitialBodyModifier
---@field Actor TWeakObjectPtr<AActor>
---@field MeshComponentName FName
---@field BoneName FName
---@field BodyModifierData FPhysicsControlModifierData
---@field KinematicTargetPosition FVector
---@field KinematicTargetOrientation FRotator
local FInitialBodyModifier = {}



---@class FInitialCharacterControls
---@field CharacterActor TWeakObjectPtr<AActor>
---@field SkeletalMeshComponentName FName
---@field LimbSetupData TArray<FPhysicsControlLimbSetupData>
---@field WorldSpaceControlData FPhysicsControlData
---@field ParentSpaceControlData FPhysicsControlData
---@field BodyModifierData FPhysicsControlModifierData
local FInitialCharacterControls = {}



---@class FInitialPhysicsControl
---@field ParentActor TWeakObjectPtr<AActor>
---@field ParentMeshComponentName FName
---@field ParentBoneName FName
---@field ChildActor TWeakObjectPtr<AActor>
---@field ChildMeshComponentName FName
---@field ChildBoneName FName
---@field ControlData FPhysicsControlData
---@field ControlMultiplier FPhysicsControlMultiplier
---@field ControlTarget FPhysicsControlTarget
local FInitialPhysicsControl = {}



---@class FPhysicsBodyModifier
---@field BoneName FName
---@field ModifierData FPhysicsControlModifierData
local FPhysicsBodyModifier = {}



---@class FPhysicsBodyModifierCreationData
---@field Modifier FPhysicsBodyModifier
---@field Sets TArray<FName>
local FPhysicsBodyModifierCreationData = {}



---@class FPhysicsControl
---@field ParentBoneName FName
---@field ChildBoneName FName
---@field ControlData FPhysicsControlData
---@field ControlMultiplier FPhysicsControlMultiplier
local FPhysicsControl = {}



---@class FPhysicsControlAndBodyModifierCreationDatas
---@field Controls TMap<FName, FPhysicsControlCreationData>
---@field Modifiers TMap<FName, FPhysicsBodyModifierCreationData>
local FPhysicsControlAndBodyModifierCreationDatas = {}



---@class FPhysicsControlCharacterSetupData
---@field LimbSetupData TArray<FPhysicsControlLimbSetupData>
---@field DefaultWorldSpaceControlData FPhysicsControlData
---@field DefaultParentSpaceControlData FPhysicsControlData
---@field DefaultBodyModifierData FPhysicsControlModifierData
local FPhysicsControlCharacterSetupData = {}



---@class FPhysicsControlControlAndModifierParameters
---@field ControlParameters TArray<FPhysicsControlNamedControlParameters>
---@field ControlMultiplierParameters TArray<FPhysicsControlNamedControlMultiplierParameters>
---@field ModifierParameters TArray<FPhysicsControlNamedModifierParameters>
local FPhysicsControlControlAndModifierParameters = {}



---@class FPhysicsControlControlAndModifierUpdates
---@field ControlUpdates TArray<FPhysicsControlNamedControlParameters>
---@field ControlMultiplierUpdates TArray<FPhysicsControlNamedControlMultiplierParameters>
---@field ModifierUpdates TArray<FPhysicsControlNamedModifierParameters>
local FPhysicsControlControlAndModifierUpdates = {}



---@class FPhysicsControlCreationData
---@field Control FPhysicsControl
---@field Sets TArray<FName>
local FPhysicsControlCreationData = {}



---@class FPhysicsControlData
---@field bEnabled boolean
---@field LinearStrength float
---@field LinearDampingRatio float
---@field LinearExtraDamping float
---@field MaxForce float
---@field AngularStrength float
---@field AngularDampingRatio float
---@field AngularExtraDamping float
---@field MaxTorque float
---@field LinearTargetVelocityMultiplier float
---@field AngularTargetVelocityMultiplier float
---@field CustomControlPoint FVector
---@field bUseCustomControlPoint boolean
---@field bUseSkeletalAnimation boolean
---@field bDisableCollision boolean
---@field bOnlyControlChildObject boolean
---@field bUseAccelerationDriveMode boolean
local FPhysicsControlData = {}



---@class FPhysicsControlForceAndTorqueData
---@field LocationSpace EPhysicsControlSpace
---@field ForceAndTorqueSpace EPhysicsControlSpace
---@field Type EPhysicsControlForceType
---@field Linear FVector
---@field Angular FVector
---@field Location FVector
local FPhysicsControlForceAndTorqueData = {}



---@class FPhysicsControlLimbBones
local FPhysicsControlLimbBones = {}


---@class FPhysicsControlLimbSetupData
---@field LimbName FName
---@field StartBone FName
---@field bIncludeParentBone boolean
---@field bCreateWorldSpaceControls boolean
---@field bCreateParentSpaceControls boolean
---@field bCreateBodyModifiers boolean
local FPhysicsControlLimbSetupData = {}



---@class FPhysicsControlModifierData
---@field MovementType EPhysicsMovementType
---@field CollisionType ECollisionEnabled::Type
---@field KinematicTargetSpace EPhysicsControlKinematicTargetSpace
---@field GravityMultiplier float
---@field PhysicsBlendWeight float
---@field bUpdateKinematicFromSimulation boolean
---@field bEnableCCD boolean
local FPhysicsControlModifierData = {}



---@class FPhysicsControlModifierSparseData
---@field MovementType EPhysicsMovementType
---@field CollisionType ECollisionEnabled::Type
---@field GravityMultiplier float
---@field PhysicsBlendWeight float
---@field KinematicTargetSpace EPhysicsControlKinematicTargetSpace
---@field bUpdateKinematicFromSimulation boolean
---@field bEnableCCD boolean
---@field bEnableMovementType boolean
---@field bEnableCollisionType boolean
---@field bEnableGravityMultiplier boolean
---@field bEnablePhysicsBlendWeight boolean
---@field bEnableKinematicTargetSpace boolean
---@field bEnablebUpdateKinematicFromSimulation boolean
---@field bEnablebEnableCCD boolean
local FPhysicsControlModifierSparseData = {}



---@class FPhysicsControlMultiplier
---@field LinearStrengthMultiplier FVector
---@field LinearDampingRatioMultiplier FVector
---@field LinearExtraDampingMultiplier FVector
---@field MaxForceMultiplier FVector
---@field AngularStrengthMultiplier float
---@field AngularDampingRatioMultiplier float
---@field AngularExtraDampingMultiplier float
---@field MaxTorqueMultiplier float
local FPhysicsControlMultiplier = {}



---@class FPhysicsControlNamedControlMultiplierParameters
---@field Name FName
---@field Data FPhysicsControlSparseMultiplier
local FPhysicsControlNamedControlMultiplierParameters = {}



---@class FPhysicsControlNamedControlParameters
---@field Name FName
---@field Data FPhysicsControlSparseData
local FPhysicsControlNamedControlParameters = {}



---@class FPhysicsControlNamedForceAndTorqueData
---@field Name FName
---@field ForceAndTorqueData FPhysicsControlForceAndTorqueData
local FPhysicsControlNamedForceAndTorqueData = {}



---@class FPhysicsControlNamedModifierParameters
---@field Name FName
---@field Data FPhysicsControlModifierSparseData
local FPhysicsControlNamedModifierParameters = {}



---@class FPhysicsControlNames
---@field Names TArray<FName>
local FPhysicsControlNames = {}



---@class FPhysicsControlSetUpdate
---@field SetName FName
---@field Names TArray<FName>
local FPhysicsControlSetUpdate = {}



---@class FPhysicsControlSetUpdates
---@field ControlSetUpdates TArray<FPhysicsControlSetUpdate>
---@field ModifierSetUpdates TArray<FPhysicsControlSetUpdate>
local FPhysicsControlSetUpdates = {}



---@class FPhysicsControlSparseData
---@field LinearStrength float
---@field LinearDampingRatio float
---@field LinearExtraDamping float
---@field MaxForce float
---@field AngularStrength float
---@field AngularDampingRatio float
---@field AngularExtraDamping float
---@field MaxTorque float
---@field LinearTargetVelocityMultiplier float
---@field AngularTargetVelocityMultiplier float
---@field CustomControlPoint FVector
---@field bEnabled boolean
---@field bUseCustomControlPoint boolean
---@field bUseSkeletalAnimation boolean
---@field bDisableCollision boolean
---@field bOnlyControlChildObject boolean
---@field bUseAccelerationDriveMode boolean
---@field bEnableLinearStrength boolean
---@field bEnableLinearDampingRatio boolean
---@field bEnableLinearExtraDamping boolean
---@field bEnableMaxForce boolean
---@field bEnableAngularStrength boolean
---@field bEnableAngularDampingRatio boolean
---@field bEnableAngularExtraDamping boolean
---@field bEnableMaxTorque boolean
---@field bEnableLinearTargetVelocityMultiplier boolean
---@field bEnableAngularTargetVelocityMultiplier boolean
---@field bEnableCustomControlPoint boolean
---@field bEnablebEnabled boolean
---@field bEnablebUseCustomControlPoint boolean
---@field bEnablebUseSkeletalAnimation boolean
---@field bEnablebDisableCollision boolean
---@field bEnablebOnlyControlChildObject boolean
---@field bEnablebUseAccelerationDriveMode boolean
local FPhysicsControlSparseData = {}



---@class FPhysicsControlSparseMultiplier
---@field LinearStrengthMultiplier FVector
---@field LinearDampingRatioMultiplier FVector
---@field LinearExtraDampingMultiplier FVector
---@field MaxForceMultiplier FVector
---@field AngularStrengthMultiplier float
---@field AngularDampingRatioMultiplier float
---@field AngularExtraDampingMultiplier float
---@field MaxTorqueMultiplier float
---@field bEnableLinearStrengthMultiplier boolean
---@field bEnableLinearDampingRatioMultiplier boolean
---@field bEnableLinearExtraDampingMultiplier boolean
---@field bEnableMaxForceMultiplier boolean
---@field bEnableAngularStrengthMultiplier boolean
---@field bEnableAngularDampingRatioMultiplier boolean
---@field bEnableAngularExtraDampingMultiplier boolean
---@field bEnableMaxTorqueMultiplier boolean
local FPhysicsControlSparseMultiplier = {}



---@class FPhysicsControlTarget
---@field TargetPosition FVector
---@field TargetVelocity FVector
---@field TargetOrientation FRotator
---@field TargetAngularVelocity FVector
---@field bApplyControlPointToTarget boolean
local FPhysicsControlTarget = {}



---@class FRigidBodyControlTarget
---@field TargetPosition FVector
---@field TargetOrientation FRotator
local FRigidBodyControlTarget = {}



---@class FRigidBodyControlTargets
---@field Targets TMap<FName, FRigidBodyControlTarget>
local FRigidBodyControlTargets = {}



---@class FRigidBodyForcesAndTorques
---@field ForcesAndTorques TMap<FName, FPhysicsControlForceAndTorqueData>
local FRigidBodyForcesAndTorques = {}



---@class FRigidBodyKinematicTarget
---@field TargetPosition FVector
---@field TargetOrientation FRotator
local FRigidBodyKinematicTarget = {}



---@class FRigidBodyKinematicTargets
---@field Targets TMap<FName, FRigidBodyKinematicTarget>
local FRigidBodyKinematicTargets = {}



---@class FRigidBodyWithControlReference : FAnimNodeReference
local FRigidBodyWithControlReference = {}


---@class UPhysicsControlAsset : UObject
---@field CharacterSetupData FPhysicsControlCharacterSetupData
---@field AdditionalControlsAndModifiers FPhysicsControlAndBodyModifierCreationDatas
---@field AdditionalSets FPhysicsControlSetUpdates
---@field InitialControlAndModifierUpdates TArray<FPhysicsControlControlAndModifierUpdates>
---@field Profiles TMap<FName, FPhysicsControlControlAndModifierUpdates>
local UPhysicsControlAsset = {}



---@class UPhysicsControlBPLibrary : UBlueprintFunctionLibrary
local UPhysicsControlBPLibrary = {}

---@param Node FRigidBodyWithControlReference
---@param PhysicsAsset UPhysicsAsset
function UPhysicsControlBPLibrary:SetOverridePhysicsAsset(Node, PhysicsAsset) end
---@param RigidBodyWithControl FRigidBodyWithControlReference
---@param SetName FName
function UPhysicsControlBPLibrary:GetControlNamesInSet(RigidBodyWithControl, SetName) end
---@param RigidBodyWithControl FRigidBodyWithControlReference
---@param SetName FName
function UPhysicsControlBPLibrary:GetBodyModifierNamesInSet(RigidBodyWithControl, SetName) end
---@param FirstComponent UPrimitiveComponent
---@param FirstBoneNames TArray<FName>
---@param SecondComponent UPrimitiveComponent
---@param SecondBoneNames TArray<FName>
function UPhysicsControlBPLibrary:EnableCollisionBetweenBodyArrays(FirstComponent, FirstBoneNames, SecondComponent, SecondBoneNames) end
---@param FirstComponent UPrimitiveComponent
---@param FirstBoneName FName
---@param SecondComponent UPrimitiveComponent
---@param SecondBoneName FName
function UPhysicsControlBPLibrary:EnableCollisionBetweenBodies(FirstComponent, FirstBoneName, SecondComponent, SecondBoneName) end
---@param FirstComponent UPrimitiveComponent
---@param FirstBoneNames TArray<FName>
---@param SecondComponent UPrimitiveComponent
---@param SecondBoneNames TArray<FName>
function UPhysicsControlBPLibrary:DisableCollisionBetweenBodyArrays(FirstComponent, FirstBoneNames, SecondComponent, SecondBoneNames) end
---@param FirstComponent UPrimitiveComponent
---@param FirstBoneName FName
---@param SecondComponent UPrimitiveComponent
---@param SecondBoneName FName
function UPhysicsControlBPLibrary:DisableCollisionBetweenBodies(FirstComponent, FirstBoneName, SecondComponent, SecondBoneName) end
---@param Node FAnimNodeReference
---@param RigidBodyWithControl FRigidBodyWithControlReference
---@param Result boolean
function UPhysicsControlBPLibrary:ConvertToRigidBodyWithControlPure(Node, RigidBodyWithControl, Result) end
---@param Node FAnimNodeReference
---@param Result EAnimNodeReferenceConversionResult
function UPhysicsControlBPLibrary:ConvertToRigidBodyWithControl(Node, Result) end
---@param InParametersA FPhysicsControlControlAndModifierParameters
---@param InParametersB FPhysicsControlControlAndModifierParameters
---@param InInterpolationWeight float
---@param OutParameters FPhysicsControlControlAndModifierParameters
function UPhysicsControlBPLibrary:BlendParameters(InParametersA, InParametersB, InInterpolationWeight, OutParameters) end
---@param InParameters FPhysicsControlControlAndModifierParameters
---@param InStartModifierParameters FPhysicsControlNamedModifierParameters
---@param InEndModifierParameters FPhysicsControlNamedModifierParameters
---@param ModifierNames TArray<FName>
---@param OutParameters FPhysicsControlControlAndModifierParameters
function UPhysicsControlBPLibrary:BlendModifierParametersThroughSet(InParameters, InStartModifierParameters, InEndModifierParameters, ModifierNames, OutParameters) end
---@param InParameters FPhysicsControlControlAndModifierParameters
---@param InStartControlParameters FPhysicsControlNamedControlParameters
---@param InEndControlParameters FPhysicsControlNamedControlParameters
---@param ControlNames TArray<FName>
---@param OutParameters FPhysicsControlControlAndModifierParameters
function UPhysicsControlBPLibrary:BlendControlParametersThroughSet(InParameters, InStartControlParameters, InEndControlParameters, ControlNames, OutParameters) end
---@param InParameters FPhysicsControlControlAndModifierParameters
---@param OutParameters FPhysicsControlControlAndModifierParameters
---@param Names TArray<FName>
---@param ModifierData FPhysicsControlModifierSparseData
function UPhysicsControlBPLibrary:AddMultipleModifierParameters(InParameters, OutParameters, Names, ModifierData) end
---@param InParameters FPhysicsControlControlAndModifierParameters
---@param OutParameters FPhysicsControlControlAndModifierParameters
---@param Names TArray<FName>
---@param ControlData FPhysicsControlSparseData
function UPhysicsControlBPLibrary:AddMultipleControlParameters(InParameters, OutParameters, Names, ControlData) end
---@param InParameters FPhysicsControlControlAndModifierParameters
---@param OutParameters FPhysicsControlControlAndModifierParameters
---@param Name FName
---@param ModifierData FPhysicsControlModifierSparseData
function UPhysicsControlBPLibrary:AddModifierParameters(InParameters, OutParameters, Name, ModifierData) end
---@param InParameters FPhysicsControlControlAndModifierParameters
---@param OutParameters FPhysicsControlControlAndModifierParameters
---@param Name FName
---@param ControlData FPhysicsControlSparseData
function UPhysicsControlBPLibrary:AddControlParameters(InParameters, OutParameters, Name, ControlData) end


---@class UPhysicsControlComponent : USceneComponent
---@field PhysicsControlAsset TSoftObjectPtr<UPhysicsControlAsset>
---@field TeleportDistanceThreshold float
---@field TeleportRotationThreshold float
---@field bShowDebugVisualization boolean
---@field VisualizationSizeScale float
---@field bShowDebugControlList boolean
---@field DebugControlDetailFilter FString
---@field bShowDebugBodyModifierList boolean
---@field DebugBodyModifierDetailFilter FString
---@field VelocityPredictionTime float
---@field bWarnAboutInvalidNames boolean
---@field MaxNumControlsOrModifiersPerName int32
---@field bAttemptToRecreateDisabledControls boolean
local UPhysicsControlComponent = {}

---@param DeltaTime float
function UPhysicsControlComponent:UpdateTargetCaches(DeltaTime) end
---@param DeltaTime float
function UPhysicsControlComponent:UpdateControls(DeltaTime) end
---@param Name FName
---@param bUseSkeletalAnimation boolean
---@param AngularTargetVelocityMultiplier float
---@param LinearTargetVelocityMultiplier float
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlUseSkeletalAnimation(Name, bUseSkeletalAnimation, AngularTargetVelocityMultiplier, LinearTargetVelocityMultiplier, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ControlTarget FPhysicsControlTarget
---@param bEnableControl boolean
function UPhysicsControlComponent:SetControlTargetsInSet(Set, ControlTarget, bEnableControl) end
---@param Names TArray<FName>
---@param ControlTarget FPhysicsControlTarget
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargets(Names, ControlTarget, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param SetName FName
---@param position FVector
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
function UPhysicsControlComponent:SetControlTargetPositionsInSet(SetName, position, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget) end
---@param Names TArray<FName>
---@param Positions TArray<FVector>
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
function UPhysicsControlComponent:SetControlTargetPositionsFromArray(Names, Positions, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget) end
---@param SetName FName
---@param position FVector
---@param Orientation FRotator
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
function UPhysicsControlComponent:SetControlTargetPositionsAndOrientationsInSet(SetName, position, Orientation, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget) end
---@param Names TArray<FName>
---@param Positions TArray<FVector>
---@param Orientations TArray<FRotator>
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
function UPhysicsControlComponent:SetControlTargetPositionsAndOrientationsFromArray(Names, Positions, Orientations, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget) end
---@param Names TArray<FName>
---@param position FVector
---@param Orientation FRotator
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargetPositionsAndOrientations(Names, position, Orientation, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param position FVector
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargetPositions(Names, position, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param position FVector
---@param Orientation FRotator
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargetPositionAndOrientation(Name, position, Orientation, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param position FVector
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargetPosition(Name, position, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ParentPosition FVector
---@param ParentOrientation FRotator
---@param ChildPosition FVector
---@param ChildOrientation FRotator
---@param VelocityDeltaTime float
---@param bEnableControl boolean
function UPhysicsControlComponent:SetControlTargetPoses(Name, ParentPosition, ParentOrientation, ChildPosition, ChildOrientation, VelocityDeltaTime, bEnableControl) end
---@param SetName FName
---@param Orientation FRotator
---@param AngularVelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
function UPhysicsControlComponent:SetControlTargetOrientationsInSet(SetName, Orientation, AngularVelocityDeltaTime, bEnableControl, bApplyControlPointToTarget) end
---@param Names TArray<FName>
---@param Orientations TArray<FRotator>
---@param VelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
function UPhysicsControlComponent:SetControlTargetOrientationsFromArray(Names, Orientations, VelocityDeltaTime, bEnableControl, bApplyControlPointToTarget) end
---@param Names TArray<FName>
---@param Orientation FRotator
---@param AngularVelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargetOrientations(Names, Orientation, AngularVelocityDeltaTime, bEnableControl, bApplyControlPointToTarget, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param Orientation FRotator
---@param AngularVelocityDeltaTime float
---@param bEnableControl boolean
---@param bApplyControlPointToTarget boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTargetOrientation(Name, Orientation, AngularVelocityDeltaTime, bEnableControl, bApplyControlPointToTarget, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ControlTarget FPhysicsControlTarget
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlTarget(Name, ControlTarget, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param bUseSkeletalAnimation boolean
---@param AngularTargetVelocityMultiplier float
---@param LinearTargetVelocityMultiplier float
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlsUseSkeletalAnimation(Names, bUseSkeletalAnimation, AngularTargetVelocityMultiplier, LinearTargetVelocityMultiplier, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ControlMultiplier FPhysicsControlSparseMultiplier
---@param bEnableControl boolean
function UPhysicsControlComponent:SetControlSparseMultipliersInSet(Set, ControlMultiplier, bEnableControl) end
---@param Names TArray<FName>
---@param ControlMultiplier FPhysicsControlSparseMultiplier
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlSparseMultipliers(Names, ControlMultiplier, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ControlMultiplier FPhysicsControlSparseMultiplier
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlSparseMultiplier(Name, ControlMultiplier, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ControlData FPhysicsControlSparseData
function UPhysicsControlComponent:SetControlSparseDatasInSet(Set, ControlData) end
---@param Names TArray<FName>
---@param ControlData FPhysicsControlSparseData
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlSparseDatas(Names, ControlData, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ControlData FPhysicsControlSparseData
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlSparseData(Name, ControlData, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
---@param bUseSkeletalAnimation boolean
---@param AngularTargetVelocityMultiplier float
---@param LinearTargetVelocityMultiplier float
function UPhysicsControlComponent:SetControlsInSetUseSkeletalAnimation(Set, bUseSkeletalAnimation, AngularTargetVelocityMultiplier, LinearTargetVelocityMultiplier) end
---@param Set FName
---@param bEnable boolean
function UPhysicsControlComponent:SetControlsInSetEnabled(Set, bEnable) end
---@param Set FName
---@param Response EAngularDriveLimitViolationResponse
function UPhysicsControlComponent:SetControlsInSetDriveLimitViolationResponse(Set, Response) end
---@param Set FName
---@param bDisableCollision boolean
function UPhysicsControlComponent:SetControlsInSetDisableCollision(Set, bDisableCollision) end
---@param Names TArray<FName>
---@param bEnable boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlsEnabled(Names, bEnable, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param bDisableCollision boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlsDisableCollision(Names, bDisableCollision, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param position FVector
function UPhysicsControlComponent:SetControlPoint(Name, position) end
---@param Set FName
---@param ParentComponent UPrimitiveComponent
---@param ParentBoneName FName
function UPhysicsControlComponent:SetControlParentsInSet(Set, ParentComponent, ParentBoneName) end
---@param Names TArray<FName>
---@param ParentComponent UPrimitiveComponent
---@param ParentBoneName FName
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlParents(Names, ParentComponent, ParentBoneName, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ParentComponent UPrimitiveComponent
---@param ParentBoneName FName
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlParent(Name, ParentComponent, ParentBoneName, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ControlMultiplier FPhysicsControlMultiplier
---@param bEnableControl boolean
function UPhysicsControlComponent:SetControlMultipliersInSet(Set, ControlMultiplier, bEnableControl) end
---@param Names TArray<FName>
---@param ControlMultiplier FPhysicsControlMultiplier
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlMultipliers(Names, ControlMultiplier, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ControlMultiplier FPhysicsControlMultiplier
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlMultiplier(Name, ControlMultiplier, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param Strength float
---@param DampingRatio float
---@param ExtraDamping float
---@param MaxForce float
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlLinearData(Name, Strength, DampingRatio, ExtraDamping, MaxForce, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param bEnable boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlEnabled(Name, bEnable, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param bDisableCollision boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlDisableCollision(Name, bDisableCollision, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ControlData FPhysicsControlData
function UPhysicsControlComponent:SetControlDatasInSet(Set, ControlData) end
---@param Names TArray<FName>
---@param ControlData FPhysicsControlData
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlDatas(Names, ControlData, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ControlData FPhysicsControlData
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlData(Name, ControlData, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param Strength float
---@param DampingRatio float
---@param ExtraDamping float
---@param MaxTorque float
---@param bEnableControl boolean
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetControlAngularData(Name, Strength, DampingRatio, ExtraDamping, MaxTorque, bEnableControl, bApplyToControlsWithName, bApplyToSetsWithName) end
function UPhysicsControlComponent:SetCachedBoneVelocitiesToZero() end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
---@param TM FTransform
function UPhysicsControlComponent:SetCachedBoneData(SkeletalMeshComponent, BoneName, TM) end
---@param Name FName
---@param bUpdateKinematicFromSimulation boolean
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierUpdateKinematicFromSimulation(Name, bUpdateKinematicFromSimulation, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param bUpdateKinematicFromSimulation boolean
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifiersUpdateKinematicFromSimulation(Names, bUpdateKinematicFromSimulation, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param PhysicsBlendWeight float
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifiersPhysicsBlendWeight(Names, PhysicsBlendWeight, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ModifierData FPhysicsControlModifierSparseData
function UPhysicsControlComponent:SetBodyModifierSparseDatasInSet(Set, ModifierData) end
---@param Names TArray<FName>
---@param ModifierData FPhysicsControlModifierSparseData
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierSparseDatas(Names, ModifierData, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ModifierData FPhysicsControlModifierSparseData
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierSparseData(Name, ModifierData, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param MovementType EPhysicsMovementType
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifiersMovementType(Names, MovementType, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param KinematicTargetSpace EPhysicsControlKinematicTargetSpace
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifiersKinematicTargetSpace(Names, KinematicTargetSpace, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Set FName
---@param bUpdateKinematicFromSimulation boolean
function UPhysicsControlComponent:SetBodyModifiersInSetUpdateKinematicFromSimulation(Set, bUpdateKinematicFromSimulation) end
---@param Set FName
---@param PhysicsBlendWeight float
function UPhysicsControlComponent:SetBodyModifiersInSetPhysicsBlendWeight(Set, PhysicsBlendWeight) end
---@param Set FName
---@param MovementType EPhysicsMovementType
function UPhysicsControlComponent:SetBodyModifiersInSetMovementType(Set, MovementType) end
---@param Set FName
---@param KinematicTargetSpace EPhysicsControlKinematicTargetSpace
function UPhysicsControlComponent:SetBodyModifiersInSetKinematicTargetSpace(Set, KinematicTargetSpace) end
---@param Set FName
---@param GravityMultiplier float
function UPhysicsControlComponent:SetBodyModifiersInSetGravityMultiplier(Set, GravityMultiplier) end
---@param Set FName
---@param CollisionType ECollisionEnabled::Type
function UPhysicsControlComponent:SetBodyModifiersInSetCollisionType(Set, CollisionType) end
---@param Names TArray<FName>
---@param GravityMultiplier float
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifiersGravityMultiplier(Names, GravityMultiplier, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param CollisionType ECollisionEnabled::Type
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifiersCollisionType(Names, CollisionType, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param PhysicsBlendWeight float
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierPhysicsBlendWeight(Name, PhysicsBlendWeight, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param MovementType EPhysicsMovementType
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierMovementType(Name, MovementType, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param KinematicTargetSpace EPhysicsControlKinematicTargetSpace
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierKinematicTargetSpace(Name, KinematicTargetSpace, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param KinematicTargetPosition FVector
---@param KinematicTargetOrienation FRotator
---@param bMakeKinematic boolean
function UPhysicsControlComponent:SetBodyModifierKinematicTarget(Name, KinematicTargetPosition, KinematicTargetOrienation, bMakeKinematic) end
---@param Name FName
---@param GravityMultiplier float
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierGravityMultiplier(Name, GravityMultiplier, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Set FName
---@param ModifierData FPhysicsControlModifierData
function UPhysicsControlComponent:SetBodyModifierDatasInSet(Set, ModifierData) end
---@param Names TArray<FName>
---@param ModifierData FPhysicsControlModifierData
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierDatas(Names, ModifierData, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param ModifierData FPhysicsControlModifierData
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierData(Name, ModifierData, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param CollisionType ECollisionEnabled::Type
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:SetBodyModifierCollisionType(Name, CollisionType, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
function UPhysicsControlComponent:ResetControlPoint(Name) end
---@param Name FName
---@param Behavior EResetToCachedTargetBehavior
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:ResetBodyModifierToCachedBoneTransform(Name, Behavior, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Names TArray<FName>
---@param Behavior EResetToCachedTargetBehavior
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:ResetBodyModifiersToCachedBoneTransforms(Names, Behavior, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param SetName FName
---@param Behavior EResetToCachedTargetBehavior
function UPhysicsControlComponent:ResetBodyModifiersInSetToCachedBoneTransforms(SetName, Behavior) end
function UPhysicsControlComponent:LogControlsAndBodyModifiers() end
function UPhysicsControlComponent:LogControls() end
function UPhysicsControlComponent:LogBodyModifiers() end
---@param ProfileName FName
---@param ControlSetMask FName
---@param BodyModifierSetMask FName
function UPhysicsControlComponent:InvokeControlProfile(ProfileName, ControlSetMask, BodyModifierSetMask) end
---@param Control FName
function UPhysicsControlComponent:GetSetsContainingControl(Control) end
---@param Control FName
function UPhysicsControlComponent:GetSetsContainingBodyModifier(Control) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param LimbSetupData TArray<FPhysicsControlLimbSetupData>
function UPhysicsControlComponent:GetLimbBonesFromSkeletalMesh(SkeletalMeshComponent, LimbSetupData) end
---@param Name FName
---@param ControlTarget FPhysicsControlTarget
function UPhysicsControlComponent:GetControlTarget(Name, ControlTarget) end
---@param Set FName
function UPhysicsControlComponent:GetControlNamesInSet(Set) end
---@param Name FName
---@param ControlMultiplier FPhysicsControlMultiplier
function UPhysicsControlComponent:GetControlMultiplier(Name, ControlMultiplier) end
---@param Name FName
function UPhysicsControlComponent:GetControlExists(Name) end
---@param Name FName
function UPhysicsControlComponent:GetControlEnabled(Name) end
---@param Name FName
---@param ControlData FPhysicsControlData
function UPhysicsControlComponent:GetControlData(Name, ControlData) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneNames TArray<FName>
function UPhysicsControlComponent:GetCachedBoneTransforms(SkeletalMeshComponent, BoneNames) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
function UPhysicsControlComponent:GetCachedBoneTransform(SkeletalMeshComponent, BoneName) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneNames TArray<FName>
function UPhysicsControlComponent:GetCachedBonePositions(SkeletalMeshComponent, BoneNames) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
function UPhysicsControlComponent:GetCachedBonePosition(SkeletalMeshComponent, BoneName) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneNames TArray<FName>
function UPhysicsControlComponent:GetCachedBoneOrientations(SkeletalMeshComponent, BoneNames) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
function UPhysicsControlComponent:GetCachedBoneOrientation(SkeletalMeshComponent, BoneName) end
---@param Set FName
function UPhysicsControlComponent:GetBodyModifierNamesInSet(Set) end
---@param Name FName
function UPhysicsControlComponent:GetBodyModifierExists(Name) end
function UPhysicsControlComponent:GetAllControlNames() end
function UPhysicsControlComponent:GetAllBodyModifierNames() end
---@param Set FName
function UPhysicsControlComponent:DestroyControlsInSet(Set) end
---@param Names TArray<FName>
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:DestroyControls(Names, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Name FName
---@param bApplyToControlsWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:DestroyControl(Name, bApplyToControlsWithName, bApplyToSetsWithName) end
---@param Set FName
function UPhysicsControlComponent:DestroyBodyModifiersInSet(Set) end
---@param Names TArray<FName>
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:DestroyBodyModifiers(Names, bApplyToModifiersWithName, bApplyToSetsWithName) end
---@param Name FName
---@param bApplyToModifiersWithName boolean
---@param bApplyToSetsWithName boolean
function UPhysicsControlComponent:DestroyBodyModifier(Name, bApplyToModifiersWithName, bApplyToSetsWithName) end
function UPhysicsControlComponent:DestroyAllControlsAndBodyModifiers() end
---@param Name FName
---@param ParentComponent UPrimitiveComponent
---@param ParentBoneName FName
---@param ChildComponent UPrimitiveComponent
---@param ChildBoneName FName
---@param ControlData FPhysicsControlData
---@param ControlTarget FPhysicsControlTarget
---@param Set FName
function UPhysicsControlComponent:CreateNamedControl(Name, ParentComponent, ParentBoneName, ChildComponent, ChildBoneName, ControlData, ControlTarget, Set) end
---@param Name FName
---@param Component UPrimitiveComponent
---@param BoneName FName
---@param Set FName
---@param BodyModifierData FPhysicsControlModifierData
function UPhysicsControlComponent:CreateNamedBodyModifier(Name, Component, BoneName, Set, BodyModifierData) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
---@param bIncludeSelf boolean
---@param ControlType EPhysicsControlType
---@param ControlData FPhysicsControlData
---@param Set FName
function UPhysicsControlComponent:CreateControlsFromSkeletalMeshBelow(SkeletalMeshComponent, BoneName, bIncludeSelf, ControlType, ControlData, Set) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
---@param bIncludeSelf boolean
---@param ConstraintProfile FName
---@param Set FName
---@param bEnabled boolean
function UPhysicsControlComponent:CreateControlsFromSkeletalMeshAndConstraintProfileBelow(SkeletalMeshComponent, BoneName, bIncludeSelf, ConstraintProfile, Set, bEnabled) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneNames TArray<FName>
---@param ConstraintProfile FName
---@param Set FName
---@param bEnabled boolean
function UPhysicsControlComponent:CreateControlsFromSkeletalMeshAndConstraintProfile(SkeletalMeshComponent, BoneNames, ConstraintProfile, Set, bEnabled) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneNames TArray<FName>
---@param ControlType EPhysicsControlType
---@param ControlData FPhysicsControlData
---@param Set FName
function UPhysicsControlComponent:CreateControlsFromSkeletalMesh(SkeletalMeshComponent, BoneNames, ControlType, ControlData, Set) end
---@param AllControls FPhysicsControlNames
---@param LimbBones TMap<FName, FPhysicsControlLimbBones>
---@param ConstraintProfile FName
---@param bEnabled boolean
function UPhysicsControlComponent:CreateControlsFromLimbBonesAndConstraintProfile(AllControls, LimbBones, ConstraintProfile, bEnabled) end
---@param AllControls FPhysicsControlNames
---@param LimbBones TMap<FName, FPhysicsControlLimbBones>
---@param ControlType EPhysicsControlType
---@param ControlData FPhysicsControlData
---@param WorldComponent UPrimitiveComponent
---@param WorldBoneName FName
---@param NamePrefix FString
function UPhysicsControlComponent:CreateControlsFromLimbBones(AllControls, LimbBones, ControlType, ControlData, WorldComponent, WorldBoneName, NamePrefix) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param WorldComponent UPrimitiveComponent
---@param WorldBoneName FName
function UPhysicsControlComponent:CreateControlsAndBodyModifiersFromPhysicsControlAsset(SkeletalMeshComponent, WorldComponent, WorldBoneName) end
---@param AllWorldSpaceControls FPhysicsControlNames
---@param LimbWorldSpaceControls TMap<FName, FPhysicsControlNames>
---@param AllParentSpaceControls FPhysicsControlNames
---@param LimbParentSpaceControls TMap<FName, FPhysicsControlNames>
---@param AllBodyModifiers FPhysicsControlNames
---@param LimbBodyModifiers TMap<FName, FPhysicsControlNames>
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param LimbSetupData TArray<FPhysicsControlLimbSetupData>
---@param WorldSpaceControlData FPhysicsControlData
---@param ParentSpaceControlData FPhysicsControlData
---@param BodyModifierData FPhysicsControlModifierData
---@param WorldComponent UPrimitiveComponent
---@param WorldBoneName FName
function UPhysicsControlComponent:CreateControlsAndBodyModifiersFromLimbBones(AllWorldSpaceControls, LimbWorldSpaceControls, AllParentSpaceControls, LimbParentSpaceControls, AllBodyModifiers, LimbBodyModifiers, SkeletalMeshComponent, LimbSetupData, WorldSpaceControlData, ParentSpaceControlData, BodyModifierData, WorldComponent, WorldBoneName) end
---@param ParentComponent UPrimitiveComponent
---@param ParentBoneName FName
---@param ChildComponent UPrimitiveComponent
---@param ChildBoneName FName
---@param ControlData FPhysicsControlData
---@param ControlTarget FPhysicsControlTarget
---@param Set FName
---@param NamePrefix FString
function UPhysicsControlComponent:CreateControl(ParentComponent, ParentBoneName, ChildComponent, ChildBoneName, ControlData, ControlTarget, Set, NamePrefix) end
---@param SkeletalMeshComponent USkeletalMeshComponent
---@param BoneName FName
---@param bIncludeSelf boolean
---@param Set FName
---@param BodyModifierData FPhysicsControlModifierData
function UPhysicsControlComponent:CreateBodyModifiersFromSkeletalMeshBelow(SkeletalMeshComponent, BoneName, bIncludeSelf, Set, BodyModifierData) end
---@param AllBodyModifiers FPhysicsControlNames
---@param LimbBones TMap<FName, FPhysicsControlLimbBones>
---@param BodyModifierData FPhysicsControlModifierData
function UPhysicsControlComponent:CreateBodyModifiersFromLimbBones(AllBodyModifiers, LimbBones, BodyModifierData) end
---@param Component UPrimitiveComponent
---@param BoneName FName
---@param Set FName
---@param BodyModifierData FPhysicsControlModifierData
function UPhysicsControlComponent:CreateBodyModifier(Component, BoneName, Set, BodyModifierData) end
---@param NewSet FPhysicsControlNames
---@param Control FName
---@param Set FName
function UPhysicsControlComponent:AddControlToSet(NewSet, Control, Set) end
---@param NewSet FPhysicsControlNames
---@param Controls TArray<FName>
---@param Set FName
function UPhysicsControlComponent:AddControlsToSet(NewSet, Controls, Set) end
---@param NewSet FPhysicsControlNames
---@param BodyModifier FName
---@param Set FName
function UPhysicsControlComponent:AddBodyModifierToSet(NewSet, BodyModifier, Set) end
---@param NewSet FPhysicsControlNames
---@param BodyModifiers TArray<FName>
---@param Set FName
function UPhysicsControlComponent:AddBodyModifiersToSet(NewSet, BodyModifiers, Set) end


---@class UPhysicsControlInitializerComponent : USceneComponent
---@field InitialCharacterControls FInitialCharacterControls
---@field InitialControls TMap<FName, FInitialPhysicsControl>
---@field InitialBodyModifiers TMap<FName, FInitialBodyModifier>
---@field bCreateControlsAtBeginPlay boolean
local UPhysicsControlInitializerComponent = {}

---@param PhysicsControlComponent UPhysicsControlComponent
function UPhysicsControlInitializerComponent:CreateControls(PhysicsControlComponent) end


