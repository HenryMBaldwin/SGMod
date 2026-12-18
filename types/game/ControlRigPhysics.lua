---@meta

---@class FRigPhysicsBodyComponent : FRigBaseComponent
---@field BodySolverSettings FRigPhysicsBodySolverSettings
---@field Dynamics FRigPhysicsDynamics
---@field Collision FRigPhysicsCollision
---@field BodyData FPhysicsControlModifierData
---@field KinematicTarget FTransform
---@field NoCollisionBodies TArray<FRigComponentKey>
local FRigPhysicsBodyComponent = {}



---@class FRigPhysicsBodySolverSettings
---@field PhysicsSolverComponentKey FRigComponentKey
---@field bUseAutomaticSolver boolean
---@field SourceBone FRigElementKey
---@field TargetBone FRigElementKey
---@field bIncludeInChecksForReset boolean
local FRigPhysicsBodySolverSettings = {}



---@class FRigPhysicsCollision
---@field Boxes TArray<FRigPhysicsCollisionBox>
---@field Spheres TArray<FRigPhysicsCollisionSphere>
---@field Capsules TArray<FRigPhysicsCollisionCapsule>
---@field Convexes TArray<FRigPhysicsCollisionConvex>
---@field Material FRigPhysicsMaterial
local FRigPhysicsCollision = {}



---@class FRigPhysicsCollisionBox : FRigPhysicsCollisionShape
---@field TM FTransform
---@field Extents FVector
local FRigPhysicsCollisionBox = {}



---@class FRigPhysicsCollisionCapsule : FRigPhysicsCollisionShape
---@field TM FTransform
---@field Radius float
---@field Length float
local FRigPhysicsCollisionCapsule = {}



---@class FRigPhysicsCollisionConvex : FRigPhysicsCollisionShape
---@field TM FTransform
---@field VertexData TArray<FVector>
local FRigPhysicsCollisionConvex = {}



---@class FRigPhysicsCollisionShape
---@field RestOffset float
---@field Name FName
---@field bContributeToMass boolean
local FRigPhysicsCollisionShape = {}



---@class FRigPhysicsCollisionSphere : FRigPhysicsCollisionShape
---@field TM FTransform
---@field Radius float
local FRigPhysicsCollisionSphere = {}



---@class FRigPhysicsConeLimit
---@field ConeConstraint FConeConstraint
local FRigPhysicsConeLimit = {}



---@class FRigPhysicsControlComponent : FRigBaseComponent
---@field ParentBodyComponentKey FRigComponentKey
---@field bUseParentBodyAsDefault boolean
---@field ChildBodyComponentKey FRigComponentKey
---@field ControlData FPhysicsControlData
---@field ControlMultiplier FPhysicsControlMultiplier
---@field ControlTarget FPhysicsControlTarget
local FRigPhysicsControlComponent = {}



---@class FRigPhysicsDriveData
---@field LinearDriveConstraint FLinearDriveConstraint
---@field AngularDriveConstraint FAngularDriveConstraint
---@field bUseSkeletalAnimation boolean
---@field SkeletalAnimationVelocityMultiplier float
local FRigPhysicsDriveData = {}



---@class FRigPhysicsDynamics
---@field Density float
---@field MassOverride float
---@field bOverrideCentreOfMass boolean
---@field CentreOfMassOverride FVector
---@field CentreOfMassNudge FVector
---@field bOverrideMomentsOfInertia boolean
---@field MomentsOfInertiaOverride FVector
---@field LinearDamping float
---@field AngularDamping float
---@field bScaleDampingByInverseMass boolean
local FRigPhysicsDynamics = {}



---@class FRigPhysicsInertialForceSettings
---@field Amount float
---@field LinearEulerAmount float
---@field AngularEulerAmount float
---@field CentrifugalAmount float
---@field CoriolisAmount float
local FRigPhysicsInertialForceSettings = {}



---@class FRigPhysicsJointComponent : FRigBaseComponent
---@field ParentBodyComponentKey FRigComponentKey
---@field ChildBodyComponentKey FRigComponentKey
---@field JointData FRigPhysicsJointData
---@field DriveData FRigPhysicsDriveData
local FRigPhysicsJointComponent = {}



---@class FRigPhysicsJointData
---@field bEnabled boolean
---@field bAutoCalculateParentOffset boolean
---@field ExtraParentOffset FTransform
---@field bAutoCalculateChildOffset boolean
---@field ExtraChildOffset FTransform
---@field LinearConstraint FLinearConstraint
---@field ConeConstraint FConeConstraint
---@field TwistConstraint FTwistConstraint
---@field bDisableCollision boolean
---@field LinearProjectionAmount float
---@field AngularProjectionAmount float
---@field ParentInverseMassScale float
local FRigPhysicsJointData = {}



---@class FRigPhysicsLinearLimit
---@field LinearConstraint FLinearConstraint
local FRigPhysicsLinearLimit = {}



---@class FRigPhysicsMaterial
---@field Friction float
---@field Restitution float
---@field FrictionCombineMode ERigPhysicsCombineMode
---@field RestitutionCombineMode ERigPhysicsCombineMode
local FRigPhysicsMaterial = {}



---@class FRigPhysicsSimulationDragSettings
---@field LinearDragMultiplier float
---@field AngularDragMultiplier float
---@field ExternalLinearDrag FVector
---@field ExternalLinearVelocity FVector
---@field ExternalAngularVelocity FVector
---@field ExternalTurbulenceVelocity FVector
local FRigPhysicsSimulationDragSettings = {}



---@class FRigPhysicsSimulationSpaceMotion
---@field VerticalMotionScale float
---@field bClampLinearVelocity boolean
---@field MaxLinearVelocity float
---@field bClampAngularVelocity boolean
---@field MaxAngularVelocity float
---@field bClampLinearAcceleration boolean
---@field MaxLinearAcceleration float
---@field bClampAngularAcceleration boolean
---@field MaxAngularAcceleration float
---@field InertialForces FRigPhysicsInertialForceSettings
---@field Drag FRigPhysicsSimulationDragSettings
local FRigPhysicsSimulationSpaceMotion = {}



---@class FRigPhysicsSimulationSpaceSettings
---@field SpaceMovementAmount float
---@field VelocityScaleZ float
---@field bClampLinearVelocity boolean
---@field MaxLinearVelocity float
---@field bClampAngularVelocity boolean
---@field MaxAngularVelocity float
---@field bClampLinearAcceleration boolean
---@field MaxLinearAcceleration float
---@field bClampAngularAcceleration boolean
---@field MaxAngularAcceleration float
---@field LinearAccelerationThresholdForTeleport float
---@field AngularAccelerationThresholdForTeleport float
---@field PositionChangeThresholdForTeleport float
---@field OrientationChangeThresholdForTeleport float
---@field LinearDragMultiplier float
---@field AngularDragMultiplier float
---@field ExternalLinearDrag FVector
---@field ExternalLinearVelocity FVector
---@field ExternalAngularVelocity FVector
---@field ExternalTurbulenceVelocity FVector
local FRigPhysicsSimulationSpaceSettings = {}



---@class FRigPhysicsSolver
local FRigPhysicsSolver = {}


---@class FRigPhysicsSolverComponent : FRigBaseComponent
---@field SolverSettings FRigPhysicsSolverSettings
---@field SpaceMotion FRigPhysicsSimulationSpaceMotion
---@field TeleportDetection FRigPhysicsTeleportDetectionSettings
local FRigPhysicsSolverComponent = {}



---@class FRigPhysicsSolverSettings
---@field bAutomaticallyAddPhysicsBodyComponents boolean
---@field SimulationSpace ERigPhysicsSimulationSpace
---@field CollisionSpace ERigPhysicsSimulationSpace
---@field SpaceBone FRigElementKey
---@field Collision FRigPhysicsCollision
---@field Gravity FVector
---@field WorldCollisionType ERigPhysicsWorldCollisionType
---@field bWorldCollisionIncludePhysics boolean
---@field bWorldCollisionIncludeQuery boolean
---@field bWorldCollisionIncludeProbe boolean
---@field WorldCollisionBoundsExpansion float
---@field PositionIterations int32
---@field VelocityIterations int32
---@field ProjectionIterations int32
---@field MaxNumRollingAverageStepTimes int32
---@field CollisionBoundsExpansion float
---@field BoundsVelocityMultiplier float
---@field MaxVelocityBoundsExpansion float
---@field MaxDepenetrationVelocity float
---@field FixedTimeStep float
---@field MaxTimeSteps int32
---@field MaxDeltaTime float
---@field bUseLinearJointSolver boolean
---@field bSolveJointPositionsLast boolean
---@field bUseManifolds boolean
---@field bAllowCCD boolean
---@field bResetFromPosition boolean
---@field PositionThresholdForReset float
---@field bResetFromKinematicSpeed boolean
---@field KinematicSpeedThresholdForReset float
---@field bResetFromKinematicAcceleration boolean
---@field KinematicAccelerationThresholdForReset float
---@field bResetFromEvaluationInterval boolean
---@field EvaluationIntervalThresholdForReset float
local FRigPhysicsSolverSettings = {}



---@class FRigPhysicsTeleportDetectionSettings
---@field bFromPositionChange boolean
---@field PositionChangeThreshold float
---@field bFromOrientationChange boolean
---@field OrientationChangeThreshold float
---@field bFromLinearAcceleration boolean
---@field LinearAccelerationThreshold float
---@field bFromAngularAcceleration boolean
---@field AngularAccelerationThreshold float
local FRigPhysicsTeleportDetectionSettings = {}



---@class FRigPhysicsTwistLimit
---@field TwistConstraint FTwistConstraint
local FRigPhysicsTwistLimit = {}



---@class FRigPhysicsVisualizationSettings
---@field bEnableVisualization boolean
---@field LineThickness float
---@field ShapeSize int32
---@field ShapeDetail int32
---@field bShowBodies boolean
---@field bShowCentreOfMass boolean
---@field bShowJoints boolean
---@field bShowControls boolean
---@field bShowWorldObjects boolean
---@field bShowWorldOverlapBox boolean
---@field bShowActiveContacts boolean
---@field bShowInactiveContacts boolean
local FRigPhysicsVisualizationSettings = {}



---@class FRigPhysicsVisualizationSettings1
---@field LineThickness float
---@field ShapeSize int32
---@field ShapeDetail int32
---@field bShowBodies boolean
---@field bShowCentreOfMass boolean
---@field bShowJoints boolean
---@field bShowControls boolean
---@field bShowWorldObjects boolean
---@field bShowWorldOverlapBox boolean
---@field bShowActiveContacts boolean
---@field bShowInactiveContacts boolean
local FRigPhysicsVisualizationSettings1 = {}



---@class FRigUnit_AddPhysicsBody : FRigUnit_PhysicsBaseMutable
---@field Owner FRigElementKey
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Solver FRigPhysicsBodySolverSettings
---@field Dynamics FRigPhysicsDynamics
---@field Collision FRigPhysicsCollision
---@field BodyData FPhysicsControlModifierData
local FRigUnit_AddPhysicsBody = {}



---@class FRigUnit_AddPhysicsComponents : FRigUnit_PhysicsBaseMutable
---@field Owner FRigElementKey
---@field bAddJoint boolean
---@field bAddSimSpaceControl boolean
---@field bAddParentSpaceControl boolean
---@field PhysicsBodyComponentKey FRigComponentKey
---@field PhysicsJointComponentKey FRigComponentKey
---@field SimSpaceControlComponentKey FRigComponentKey
---@field ParentSpaceControlComponentKey FRigComponentKey
---@field Solver FRigPhysicsBodySolverSettings
---@field Dynamics FRigPhysicsDynamics
---@field Collision FRigPhysicsCollision
---@field BodyData FPhysicsControlModifierData
---@field JointData FRigPhysicsJointData
---@field DriveData FRigPhysicsDriveData
---@field SimSpaceControlData FPhysicsControlData
---@field ParentSpaceControlData FPhysicsControlData
local FRigUnit_AddPhysicsComponents = {}



---@class FRigUnit_AddPhysicsControl : FRigUnit_PhysicsBaseMutable
---@field Owner FRigElementKey
---@field ControlComponentKey FRigComponentKey
---@field ParentBodyComponentKey FRigComponentKey
---@field bUseParentBodyAsDefault boolean
---@field ChildBodyComponentKey FRigComponentKey
---@field ControlData FPhysicsControlData
---@field ControlMultiplier FPhysicsControlMultiplier
---@field ControlTarget FPhysicsControlTarget
local FRigUnit_AddPhysicsControl = {}



---@class FRigUnit_AddPhysicsJoint : FRigUnit_PhysicsBaseMutable
---@field Owner FRigElementKey
---@field PhysicsJointComponentKey FRigComponentKey
---@field ParentBodyComponentKey FRigComponentKey
---@field ChildBodyComponentKey FRigComponentKey
---@field JointData FRigPhysicsJointData
---@field DriveData FRigPhysicsDriveData
local FRigUnit_AddPhysicsJoint = {}



---@class FRigUnit_AddPhysicsSolver : FRigUnit_PhysicsBaseMutable
---@field Owner FRigElementKey
---@field PhysicsSolverComponentKey FRigComponentKey
---@field SolverSettings FRigPhysicsSolverSettings
---@field SimulationSpaceSettings FRigPhysicsSimulationSpaceSettings
local FRigUnit_AddPhysicsSolver = {}



---@class FRigUnit_GetPhysicsBodyExists : FRigUnit_PhysicsBase
---@field PhysicsBodyComponentKey FRigComponentKey
---@field bExists boolean
local FRigUnit_GetPhysicsBodyExists = {}



---@class FRigUnit_GetPhysicsControlExists : FRigUnit_PhysicsBase
---@field PhysicsControlComponentKey FRigComponentKey
---@field bExists boolean
local FRigUnit_GetPhysicsControlExists = {}



---@class FRigUnit_GetPhysicsJointExists : FRigUnit_PhysicsBase
---@field PhysicsJointComponentKey FRigComponentKey
---@field bExists boolean
local FRigUnit_GetPhysicsJointExists = {}



---@class FRigUnit_GetPhysicsSolverExists : FRigUnit_PhysicsBase
---@field PhysicsSolverComponentKey FRigComponentKey
---@field bExists boolean
local FRigUnit_GetPhysicsSolverExists = {}



---@class FRigUnit_GetPhysicsSolverSimulationSpaceSettings : FRigUnit_PhysicsBase
---@field PhysicsSolverComponentKey FRigComponentKey
---@field SimulationSpaceSettings FRigPhysicsSimulationSpaceSettings
local FRigUnit_GetPhysicsSolverSimulationSpaceSettings = {}



---@class FRigUnit_GetPhysicsSolverSpaceData : FRigUnit_PhysicsBase
---@field PhysicsSolverComponentKey FRigComponentKey
---@field LinearVelocity FVector
---@field AngularVelocity FVector
---@field LinearAcceleration FVector
---@field AngularAcceleration FVector
---@field Gravity FVector
local FRigUnit_GetPhysicsSolverSpaceData = {}



---@class FRigUnit_GetPhysicsSolverSpaceMotion : FRigUnit_PhysicsBase
---@field PhysicsSolverComponentKey FRigComponentKey
---@field SpaceMotion FRigPhysicsSimulationSpaceMotion
local FRigUnit_GetPhysicsSolverSpaceMotion = {}



---@class FRigUnit_GetPhysicsSolverTeleportDetection : FRigUnit_PhysicsBase
---@field PhysicsSolverComponentKey FRigComponentKey
---@field TeleportDetection FRigPhysicsTeleportDetectionSettings
local FRigUnit_GetPhysicsSolverTeleportDetection = {}



---@class FRigUnit_HierarchyAddPhysicsBodyForce : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field ForceAndTorque FPhysicsControlForceAndTorqueData
---@field Name FName
local FRigUnit_HierarchyAddPhysicsBodyForce = {}



---@class FRigUnit_HierarchyAutoCalculateCollision : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field MinAspectRatio float
---@field MinSize float
local FRigUnit_HierarchyAutoCalculateCollision = {}



---@class FRigUnit_HierarchyDisableCollisionBetween : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey1 FRigComponentKey
---@field PhysicsBodyComponentKey2 FRigComponentKey
local FRigUnit_HierarchyDisableCollisionBetween = {}



---@class FRigUnit_HierarchyGetControlData : FRigUnit_PhysicsBase
---@field PhysicsControlComponentKey FRigComponentKey
---@field ControlData FPhysicsControlData
local FRigUnit_HierarchyGetControlData = {}



---@class FRigUnit_HierarchyGetJointData : FRigUnit_PhysicsBase
---@field PhysicsJointComponentKey FRigComponentKey
---@field JointData FRigPhysicsJointData
local FRigUnit_HierarchyGetJointData = {}



---@class FRigUnit_HierarchyGetJointDriveData : FRigUnit_PhysicsBase
---@field PhysicsJointComponentKey FRigComponentKey
---@field DriveData FRigPhysicsDriveData
local FRigUnit_HierarchyGetJointDriveData = {}



---@class FRigUnit_HierarchyGetPhysicsBodyAngularVelocity : FRigUnit_PhysicsBase
---@field PhysicsBodyComponentKey FRigComponentKey
---@field AngularVelocity FVector
local FRigUnit_HierarchyGetPhysicsBodyAngularVelocity = {}



---@class FRigUnit_HierarchyGetPhysicsBodyCoMTransform : FRigUnit_PhysicsBase
---@field PhysicsBodyComponentKey FRigComponentKey
---@field CoMTransform FTransform
local FRigUnit_HierarchyGetPhysicsBodyCoMTransform = {}



---@class FRigUnit_HierarchyGetPhysicsBodyLinearVelocity : FRigUnit_PhysicsBase
---@field PhysicsBodyComponentKey FRigComponentKey
---@field LinearVelocity FVector
local FRigUnit_HierarchyGetPhysicsBodyLinearVelocity = {}



---@class FRigUnit_HierarchyGetPhysicsBodyPointVelocity : FRigUnit_PhysicsBase
---@field PhysicsBodyComponentKey FRigComponentKey
---@field position FVector
---@field Space EPhysicsControlSpace
---@field Velocity FVector
local FRigUnit_HierarchyGetPhysicsBodyPointVelocity = {}



---@class FRigUnit_HierarchyGetPhysicsBodyTransform : FRigUnit_PhysicsBase
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Transform FTransform
local FRigUnit_HierarchyGetPhysicsBodyTransform = {}



---@class FRigUnit_HierarchyImportCollisionFromPhysicsAsset : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field bUseAutomaticSolver boolean
---@field PhysicsAsset UPhysicsAsset
---@field BonesToUse TArray<FName>
---@field Namespace FName
---@field Owner FRigElementKey
---@field BoneKeys TArray<FRigElementKey>
---@field PhysicsBodyComponentKeys TArray<FRigComponentKey>
local FRigUnit_HierarchyImportCollisionFromPhysicsAsset = {}



---@class FRigUnit_HierarchyInstantiateFromPhysicsAsset : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field bUseAutomaticSolver boolean
---@field PhysicsAsset UPhysicsAsset
---@field ConstraintProfileName FName
---@field BonesToUse TArray<FRigElementKey>
---@field bEnableJoints boolean
---@field bEnableDrives boolean
---@field bAddSimSpaceControl boolean
---@field bAddParentSpaceControl boolean
---@field bMakeHelperBodies boolean
---@field SimSpaceControlData FPhysicsControlData
---@field ParentSpaceControlData FPhysicsControlData
---@field PhysicsBodyComponentKeys TArray<FRigComponentKey>
---@field PhysicsJointComponentKeys TArray<FRigComponentKey>
---@field SimSpaceControlComponentKeys TArray<FRigComponentKey>
---@field ParentSpaceControlComponentKeys TArray<FRigComponentKey>
local FRigUnit_HierarchyInstantiateFromPhysicsAsset = {}



---@class FRigUnit_HierarchyRemovePhysicsBodyForce : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Name FName
local FRigUnit_HierarchyRemovePhysicsBodyForce = {}



---@class FRigUnit_HierarchySetBodySolverSettings : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field BodySolverSettings FRigPhysicsBodySolverSettings
local FRigUnit_HierarchySetBodySolverSettings = {}



---@class FRigUnit_HierarchySetCollision : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Collision FRigPhysicsCollision
local FRigUnit_HierarchySetCollision = {}



---@class FRigUnit_HierarchySetControlAngularDampingRatio : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field DampingRatio float
local FRigUnit_HierarchySetControlAngularDampingRatio = {}



---@class FRigUnit_HierarchySetControlAngularStrength : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field Strength float
local FRigUnit_HierarchySetControlAngularStrength = {}



---@class FRigUnit_HierarchySetControlCustomControlPoint : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field CustomControlPoint FVector
---@field bUseCustomControlPoint boolean
local FRigUnit_HierarchySetControlCustomControlPoint = {}



---@class FRigUnit_HierarchySetControlData : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field ControlData FPhysicsControlData
local FRigUnit_HierarchySetControlData = {}



---@class FRigUnit_HierarchySetControlDataAndMultiplier : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field ControlData FPhysicsControlData
---@field ControlMultiplier FPhysicsControlMultiplier
local FRigUnit_HierarchySetControlDataAndMultiplier = {}



---@class FRigUnit_HierarchySetControlEnabled : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field bEnabled boolean
local FRigUnit_HierarchySetControlEnabled = {}



---@class FRigUnit_HierarchySetControlLinearDampingRatio : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field DampingRatio float
local FRigUnit_HierarchySetControlLinearDampingRatio = {}



---@class FRigUnit_HierarchySetControlLinearStrength : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field Strength float
local FRigUnit_HierarchySetControlLinearStrength = {}



---@class FRigUnit_HierarchySetControlMultiplier : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field ControlMultiplier FPhysicsControlMultiplier
local FRigUnit_HierarchySetControlMultiplier = {}



---@class FRigUnit_HierarchySetControlTarget : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field ControlTarget FPhysicsControlTarget
local FRigUnit_HierarchySetControlTarget = {}



---@class FRigUnit_HierarchySetControlTargetVelocityMultipliers : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field LinearTargetVelocityMultiplier float
---@field AngularTargetVelocityMultiplier float
local FRigUnit_HierarchySetControlTargetVelocityMultipliers = {}



---@class FRigUnit_HierarchySetDynamics : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Dynamics FRigPhysicsDynamics
local FRigUnit_HierarchySetDynamics = {}



---@class FRigUnit_HierarchySetJointConeLimit : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field ConeLimit FRigPhysicsConeLimit
local FRigUnit_HierarchySetJointConeLimit = {}



---@class FRigUnit_HierarchySetJointData : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field JointData FRigPhysicsJointData
local FRigUnit_HierarchySetJointData = {}



---@class FRigUnit_HierarchySetJointDriveData : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field DriveData FRigPhysicsDriveData
local FRigUnit_HierarchySetJointDriveData = {}



---@class FRigUnit_HierarchySetJointDriveUseSkeletalAnimation : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field bUseSkeletalAnimation boolean
local FRigUnit_HierarchySetJointDriveUseSkeletalAnimation = {}



---@class FRigUnit_HierarchySetJointEnabled : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field bEnabled boolean
local FRigUnit_HierarchySetJointEnabled = {}



---@class FRigUnit_HierarchySetJointLinearLimit : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field LinearLimit FRigPhysicsLinearLimit
local FRigUnit_HierarchySetJointLinearLimit = {}



---@class FRigUnit_HierarchySetJointTwistLimit : FRigUnit_PhysicsBaseMutable
---@field PhysicsJointComponentKey FRigComponentKey
---@field TwistLimit FRigPhysicsTwistLimit
local FRigUnit_HierarchySetJointTwistLimit = {}



---@class FRigUnit_HierarchySetPhysicsBodyCollisionType : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field CollisionType ECollisionEnabled::Type
local FRigUnit_HierarchySetPhysicsBodyCollisionType = {}



---@class FRigUnit_HierarchySetPhysicsBodyDamping : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field LinearDamping float
---@field AngularDamping float
local FRigUnit_HierarchySetPhysicsBodyDamping = {}



---@class FRigUnit_HierarchySetPhysicsBodyEnableCCD : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field bEnableCCD boolean
local FRigUnit_HierarchySetPhysicsBodyEnableCCD = {}



---@class FRigUnit_HierarchySetPhysicsBodyGravityMultiplier : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field GravityMultiplier float
local FRigUnit_HierarchySetPhysicsBodyGravityMultiplier = {}



---@class FRigUnit_HierarchySetPhysicsBodyIncludeInChecksForReset : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field bInclude boolean
local FRigUnit_HierarchySetPhysicsBodyIncludeInChecksForReset = {}



---@class FRigUnit_HierarchySetPhysicsBodyKinematicTarget : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field KinematicTarget FTransform
local FRigUnit_HierarchySetPhysicsBodyKinematicTarget = {}



---@class FRigUnit_HierarchySetPhysicsBodyKinematicTargetSpace : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field KinematicTargetSpace EPhysicsControlKinematicTargetSpace
local FRigUnit_HierarchySetPhysicsBodyKinematicTargetSpace = {}



---@class FRigUnit_HierarchySetPhysicsBodyMaterial : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Material FRigPhysicsMaterial
local FRigUnit_HierarchySetPhysicsBodyMaterial = {}



---@class FRigUnit_HierarchySetPhysicsBodyMovementType : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field MovementType EPhysicsMovementType
local FRigUnit_HierarchySetPhysicsBodyMovementType = {}



---@class FRigUnit_HierarchySetPhysicsBodyPhysicsBlendWeight : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field PhysicsBlendWeight float
local FRigUnit_HierarchySetPhysicsBodyPhysicsBlendWeight = {}



---@class FRigUnit_HierarchySetPhysicsBodySourceBone : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field SourceBone FRigElementKey
local FRigUnit_HierarchySetPhysicsBodySourceBone = {}



---@class FRigUnit_HierarchySetPhysicsBodySparseData : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field Data FPhysicsControlModifierSparseData
local FRigUnit_HierarchySetPhysicsBodySparseData = {}



---@class FRigUnit_HierarchySetPhysicsBodyTargetBone : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field TargetBone FRigElementKey
local FRigUnit_HierarchySetPhysicsBodyTargetBone = {}



---@class FRigUnit_HierarchySetPhysicsBodyUpdateKinematicFromSimulation : FRigUnit_PhysicsBaseMutable
---@field PhysicsBodyComponentKey FRigComponentKey
---@field bUpdateKinematicFromSimulation boolean
local FRigUnit_HierarchySetPhysicsBodyUpdateKinematicFromSimulation = {}



---@class FRigUnit_HierarchySetPhysicsSolverAllowCCD : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field bAllowCCD boolean
local FRigUnit_HierarchySetPhysicsSolverAllowCCD = {}



---@class FRigUnit_HierarchyUpdateControlTarget : FRigUnit_PhysicsBaseMutable
---@field PhysicsControlComponentKey FRigComponentKey
---@field TargetPosition FVector
---@field TargetOrientation FRotator
---@field DeltaTime float
local FRigUnit_HierarchyUpdateControlTarget = {}



---@class FRigUnit_InstantiatePhysics : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
local FRigUnit_InstantiatePhysics = {}



---@class FRigUnit_MakeArticulationDriveData : FRigUnit_PhysicsBase
---@field bEnableAngularDrive boolean
---@field AngularDriveMode EAngularDriveMode::Type
---@field AngularStrength float
---@field AngularDampingRatio float
---@field AngularExtraDamping float
---@field SkeletalAnimationVelocityMultiplier float
---@field DriveData FRigPhysicsDriveData
local FRigUnit_MakeArticulationDriveData = {}



---@class FRigUnit_MakeArticulationJointData : FRigUnit_PhysicsBase
---@field AngularLimit FVector
---@field SoftStrength FVector
---@field SoftDampingRatio FVector
---@field JointData FRigPhysicsJointData
local FRigUnit_MakeArticulationJointData = {}



---@class FRigUnit_MakeDriveData : FRigUnit_PhysicsBase
---@field bEnableLinearDrive boolean
---@field LinearStrength float
---@field LinearDampingRatio float
---@field LinearExtraDamping float
---@field bEnableAngularDrive boolean
---@field AngularDriveMode EAngularDriveMode::Type
---@field AngularStrength float
---@field AngularDampingRatio float
---@field AngularExtraDamping float
---@field SkeletalAnimationVelocityMultiplier float
---@field DriveData FRigPhysicsDriveData
local FRigUnit_MakeDriveData = {}



---@class FRigUnit_PhysicsBase : FRigUnit
local FRigUnit_PhysicsBase = {}


---@class FRigUnit_PhysicsBaseMutable : FRigUnitMutable
local FRigUnit_PhysicsBaseMutable = {}


---@class FRigUnit_SetPhysicsSolverExternalVelocity : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field ExternalLinearVelocity FVector
---@field ExternalAngularVelocity FVector
---@field ExternalTurbulenceVelocity FVector
local FRigUnit_SetPhysicsSolverExternalVelocity = {}



---@class FRigUnit_SetPhysicsSolverSimulationSpaceSettings : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field SimulationSpaceSettings FRigPhysicsSimulationSpaceSettings
local FRigUnit_SetPhysicsSolverSimulationSpaceSettings = {}



---@class FRigUnit_SetPhysicsSolverSpaceMotion : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field SpaceMotion FRigPhysicsSimulationSpaceMotion
local FRigUnit_SetPhysicsSolverSpaceMotion = {}



---@class FRigUnit_SetPhysicsSolverTeleportDetection : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field TeleportDetection FRigPhysicsTeleportDetectionSettings
local FRigUnit_SetPhysicsSolverTeleportDetection = {}



---@class FRigUnit_SpawnPhysicsSolver : FRigUnit_PhysicsBaseMutable
---@field Owner FRigElementKey
---@field PhysicsSolverComponentKey FRigComponentKey
---@field SolverSettings FRigPhysicsSolverSettings
---@field TeleportDetection FRigPhysicsTeleportDetectionSettings
---@field SpaceMotion FRigPhysicsSimulationSpaceMotion
local FRigUnit_SpawnPhysicsSolver = {}



---@class FRigUnit_StepPhysicsSolver : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field DeltaTimeOverride float
---@field SimulationSpaceDeltaTimeOverride float
---@field Alpha float
---@field VisualizationSettings FRigPhysicsVisualizationSettings
local FRigUnit_StepPhysicsSolver = {}



---@class FRigUnit_StepPhysicsSolver1 : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field DeltaTimeOverride float
---@field SimulationSpaceDeltaTimeOverride float
---@field Alpha float
---@field bTrackVelocitiesDuringPassThrough boolean
---@field VisualizationSettings FRigPhysicsVisualizationSettings1
local FRigUnit_StepPhysicsSolver1 = {}



---@class FRigUnit_TrackInputPose : FRigUnit_PhysicsBaseMutable
---@field PhysicsSolverComponentKey FRigComponentKey
---@field NumberOfFrames int32
---@field bForceNumberOfFrames boolean
local FRigUnit_TrackInputPose = {}



