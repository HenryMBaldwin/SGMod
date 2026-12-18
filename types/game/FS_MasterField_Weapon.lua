---@meta

---@class AFS_MasterField_Weapon_C : AFieldSystemActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FieldSystemMetaDataProcessingResolution UFieldSystemMetaDataProcessingResolution
---@field FieldSystemMetaDataFilter UFieldSystemMetaDataFilter
---@field RadialFalloff_FalloffSwitch URadialFalloff
---@field BoxFalloff_SwitchFunction UBoxFalloff
---@field BoxFalloff_Culling_Strain UBoxFalloff
---@field RadialFalloff_Strain URadialFalloff
---@field BoxFalloff_Strain UBoxFalloff
---@field RadialFalloff_ForceDynamic URadialFalloff
---@field OperatorField_ForceDynamic UOperatorField
---@field BoxFalloff_ForceDynamic UBoxFalloff
---@field BoxFalloff_InternalStrain UBoxFalloff
---@field OperatorField_InternalStrain UOperatorField
---@field RadialFalloff_InternalStrain URadialFalloff
---@field UniformIntegerFalloff UUniformInteger
---@field SphereVolumeCol USphereComponent
---@field OperatorField_FalloffSwitch UOperatorField
---@field OperatorField_FalloffAndCull UOperatorField
---@field OperatorField_FalloffSwitch_Box UOperatorField
---@field CullingField_Box UCullingField
---@field BoxFalloff_Culling UBoxFalloff
---@field BoxFalloff UBoxFalloff
---@field BoxFalloff_Magnitude UBoxFalloff
---@field UniformScalarDecay UUniformScalar
---@field OperatorFieldDecay1 UOperatorField
---@field OperatorFieldDecay2 UOperatorField
---@field ReturnResultsTerminal UReturnResultsTerminal
---@field OperatorField_torqueC UOperatorField
---@field OperatorField_dirNoise UOperatorField
---@field OperatorField_radNoise UOperatorField
---@field NoiseField_Torque UNoiseField
---@field OperatorField_torque_A UOperatorField
---@field UniformScalar_torque UUniformScalar
---@field CullingField_DynamicState UCullingField
---@field UniformInteger UUniformInteger
---@field ['CullingField-Decay'] UCullingField
---@field CullingFieldSphere UCullingField
---@field RadialFalloffMagnitude URadialFalloff
---@field RadialFalloff_cullVolume URadialFalloff
---@field OperatorFieldDecay4 UOperatorField
---@field CullingField UCullingField
---@field RadialFalloff URadialFalloff
---@field OperatorField_torque_B UOperatorField
---@field UniformVector_torque UUniformVector
---@field RandomVector_torque URandomVector
---@field NoiseField_dir UNoiseField
---@field NoiseField_rad UNoiseField
---@field UniformVector_dir UUniformVector
---@field RadialVector_rad URadialVector
---@field ['Field Active'] boolean
---@field Debug boolean
---@field ActivationType ENG_FieldActivationType::Type
---@field UseTick boolean
---@field DelayAmount double
---@field ['Use External Strain'] boolean
---@field ['Strain Magnitude'] double
---@field StrainFalloffType EFieldFalloffType
---@field StrainFalloffMinMax FVector2D
---@field NumStrainHits int32
---@field UseRadialVector boolean
---@field ['Radial Magnitude'] double
---@field UseDirectionalVector boolean
---@field DirectionalMagnitude double
---@field UseTorque boolean
---@field TorqueMult double
---@field VelocityFieldFalloffType EFieldFalloffType
---@field VelocityFalloffMinMax FVector2D
---@field UseNoise boolean
---@field NoiseMinMax FVector2D
---@field UseDecay boolean
---@field DecayAmount double
---@field DecayFalloffType EFieldFalloffType
---@field DecayFalloffMinMax FVector2D
---@field FieldVolume UStaticMeshComponent
---@field DecayDelay double
---@field MaxDecayAmount double
---@field RadialPositionOffset FVector
---@field OverideDIrectionalVector boolean
---@field DIrectionalVectorOveride FVector
---@field TorqueVectorOveride FVector
---@field ['Force/Velocity Vector Switch'] ENG_FieldForceVel::Type
---@field ForceMult double
---@field ['Force Dynamic Switch'] boolean
---@field ActivateTaggedStaticAndSkeletal boolean
---@field FieldColour FLinearColor
---@field ShowDebugText boolean
---@field ShowWireFrame boolean
---@field ShowSolidShapes boolean
---@field DirectionalDisplayScale double
---@field RadialDisplayScale double
---@field ['Text Vertical Offset'] double
---@field LinearPhysicsType EFieldPhysicsType
---@field AngularPhysicsType EFieldPhysicsType
---@field FieldFalloffType EFieldFalloffType
---@field ['Field Falloff Noise'] EFieldFalloffType
---@field ['Field Falloff Torque'] EFieldFalloffType
---@field UseLifespan boolean
---@field FieldLifespan double
---@field UseFramesForTiming boolean
---@field FPS double
---@field ['Dynamic State'] EObjectStateTypeEnum
---@field TotalDecay double
---@field FalloffMinMax FVector2D
---@field DIrectionalVelocityVector FVector
---@field UpVector FVector
---@field WorldLocation FVector
---@field forwardVector FVector
---@field rightVector FVector
---@field skel USkeletalMeshComponent
---@field SimmableStaticMeshes TArray<AStaticMeshActor>
---@field SimmableSkelMeshes TArray<ASkeletalMeshActor>
---@field PulseLevel FName
---@field AllText TArray<UTextRenderComponent>
---@field ArrowColour_Dir FLinearColor
---@field ArrowColour_Normal FLinearColor
---@field DeactivatedColour FLinearColor
---@field DeactivatedTextColour FLinearColor
---@field TimeElapsed double
---@field NoiseScaleMult double
---@field NewVar_0 FTransform
---@field isTriggered boolean
---@field NoiseScaleBase double
---@field DestroyActor boolean
local AFS_MasterField_Weapon_C = {}

---@param FalloffType EFieldFalloffType
---@param FalloffMinMax FVector2D
---@param OperatorFieldOut UOperatorField
function AFS_MasterField_Weapon_C:FalloffSwitch_ForceDynamic(FalloffType, FalloffMinMax, OperatorFieldOut) end
---@param FalloffType EFieldFalloffType
---@param FalloffMinMax FVector2D
---@param OperatorFieldOut UOperatorField
function AFS_MasterField_Weapon_C:FalloffSwitch_InternalStrain(FalloffType, FalloffMinMax, OperatorFieldOut) end
function AFS_MasterField_Weapon_C:MakeDynamic_EnableNonGC() end
function AFS_MasterField_Weapon_C:InitializeFieldVariables() end
function AFS_MasterField_Weapon_C:ForceMultiplier() end
---@param FalloffType EFieldFalloffType
---@param OperatorFieldIn UOperatorField
---@param FalloffMinMax FVector2D
---@param CullingFieldOut UCullingField
function AFS_MasterField_Weapon_C:FalloffAndCullingSwitch(FalloffType, OperatorFieldIn, FalloffMinMax, CullingFieldOut) end
---@param Magnitude double
---@param FalloffType EFieldFalloffType
---@param CullingField UCullingField
AFS_MasterField_Weapon_C['FalloffSwitch - Strain'] = function(self, Magnitude, FalloffType, CullingField) end
---@param FalloffType EFieldFalloffType
---@param FalloffMinMax FVector2D
---@param OperatorFieldOut UOperatorField
function AFS_MasterField_Weapon_C:FalloffSwitch(FalloffType, FalloffMinMax, OperatorFieldOut) end
function AFS_MasterField_Weapon_C:UserConstructionScript() end
function AFS_MasterField_Weapon_C:CE_Trigger() end
---@param DeltaSeconds float
function AFS_MasterField_Weapon_C:ReceiveTick(DeltaSeconds) end
function AFS_MasterField_Weapon_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function AFS_MasterField_Weapon_C:ExecuteUbergraph_FS_MasterField_Weapon(EntryPoint) end


