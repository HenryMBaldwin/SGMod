---@meta

---@class ABuoyancyManager : AActor
---@field BuoyancyComponents TArray<UBuoyancyComponent>
local ABuoyancyManager = {}

---@param WorldContextObject UObject
---@param Manager ABuoyancyManager
function ABuoyancyManager:GetBuoyancyComponentManager(WorldContextObject, Manager) end


---@class AWaterBody : AActor
---@field SplineComp UWaterSplineComponent
---@field WaterSplineMetadata UWaterSplineMetadata
---@field WaterBodyComponent UWaterBodyComponent
---@field WaterBodyIndex int32
---@field WaterBodyType EWaterBodyType
---@field WaterWaves UWaterWavesBase
---@field WaterInfoMeshComponent UWaterBodyInfoMeshComponent
---@field DilatedWaterInfoMeshComponent UWaterBodyInfoMeshComponent
---@field WaterBodyStaticMeshComponents TArray<UWaterBodyStaticMeshComponent>
---@field WaterBodyRiverComponentClass TSubclassOf<UWaterBodyRiverComponent>
---@field WaterBodyLakeComponentClass TSubclassOf<UWaterBodyLakeComponent>
---@field WaterBodyOceanComponentClass TSubclassOf<UWaterBodyOceanComponent>
---@field WaterBodyCustomComponentClass TSubclassOf<UWaterBodyCustomComponent>
local AWaterBody = {}

---@param InWaterWaves UWaterWavesBase
function AWaterBody:SetWaterWaves(InWaterWaves) end
---@param InMaterial UMaterialInterface
function AWaterBody:SetWaterMaterial(InMaterial) end
---@param bShapeOrPositionChanged boolean
---@param bWeightmapSettingsChanged boolean
function AWaterBody:OnWaterBodyChanged(bShapeOrPositionChanged, bWeightmapSettingsChanged) end
---@param InKey float
function AWaterBody:GetWaterVelocityVectorAtSplineInputKey(InKey) end
---@param InKey float
function AWaterBody:GetWaterVelocityAtSplineInputKey(InKey) end
function AWaterBody:GetWaterSpline() end
function AWaterBody:GetWaterMaterialInstance() end
function AWaterBody:GetWaterBodyType() end
function AWaterBody:GetWaterBodyComponent() end
function AWaterBody:GetRiverToOceanTransitionMaterialInstance() end
function AWaterBody:GetRiverToLakeTransitionMaterialInstance() end
function AWaterBody:GetIslands() end
function AWaterBody:GetExclusionVolumes() end
---@param InKey float
function AWaterBody:GetAudioIntensityAtSplineInputKey(InKey) end


---@class AWaterBodyCustom : AWaterBody
local AWaterBodyCustom = {}


---@class AWaterBodyExclusionVolume : APhysicsVolume
---@field ExclusionMode EWaterExclusionMode
---@field WaterBodies TArray<TSoftObjectPtr<AWaterBody>>
local AWaterBodyExclusionVolume = {}



---@class AWaterBodyIsland : AActor
---@field WaterCurveSettings FWaterCurveSettings
---@field WaterHeightmapSettings FWaterBodyHeightmapSettings
---@field WaterWeightmapSettings TMap<FName, FWaterBodyWeightmapSettings>
---@field SplineComp UWaterSplineComponent
local AWaterBodyIsland = {}

function AWaterBodyIsland:GetWaterSpline() end


---@class AWaterBodyLake : AWaterBody
local AWaterBodyLake = {}


---@class AWaterBodyOcean : AWaterBody
local AWaterBodyOcean = {}


---@class AWaterBodyRiver : AWaterBody
local AWaterBodyRiver = {}


---@class AWaterZone : AActor
---@field WaterInfoTextureArray UTextureRenderTarget2DArray
---@field WaterInfoTextureArrayNumSlices int32
---@field OwnedWaterBodies TArray<TWeakObjectPtr<UWaterBodyComponent>>
---@field RenderTargetResolution FIntPoint
---@field WaterMesh UWaterMeshComponent
---@field ZoneExtent FVector2D
---@field CaptureZOffset float
---@field bHalfPrecisionTexture boolean
---@field VelocityBlurRadius int32
---@field OverlapPriority int32
---@field bEnableLocalOnlyTessellation boolean
---@field LocalTessellationExtent FVector
---@field bAutoIncludeLandscapesAsTerrain boolean
---@field WaterZoneIndex int32
---@field OnWaterInfoTextureArrayCreated FWaterZoneOnWaterInfoTextureArrayCreated
local AWaterZone = {}

---@param InFarMaterial UMaterialInterface
function AWaterZone:SetFarMeshMaterial(InFarMaterial) end
function AWaterZone:GetWaterZoneIndex() end


---@class FBuoyancyData
---@field Pontoons TArray<FSphericalPontoon>
---@field bCenterPontoonsOnCOM boolean
---@field BuoyancyCoefficient float
---@field BuoyancyDamp float
---@field BuoyancyDamp2 float
---@field BuoyancyRampMinVelocity float
---@field BuoyancyRampMaxVelocity float
---@field BuoyancyRampMax float
---@field MaxBuoyantForce float
---@field bApplyDragForcesInWater boolean
---@field DragCoefficient float
---@field DragCoefficient2 float
---@field AngularDragCoefficient float
---@field MaxDragSpeed float
---@field bApplyRiverForces boolean
---@field RiverPontoonIndex int32
---@field WaterShorePushFactor float
---@field RiverTraversalPathWidth float
---@field MaxShorePushForce float
---@field WaterVelocityStrength float
---@field MaxWaterForce float
---@field bAlwaysAllowLateralPush boolean
---@field bAllowCurrentWhenMovingFastUpstream boolean
---@field bApplyDownstreamAngularRotation boolean
---@field DownstreamAxisOfRotation FVector
---@field DownstreamRotationStrength float
---@field DownstreamRotationStiffness float
---@field DownstreamRotationAngularDamping float
---@field DownstreamMaxAcceleration float
local FBuoyancyData = {}



---@class FGerstnerWave
---@field WaveLength float
---@field Amplitude float
---@field Steepness float
---@field Direction FVector
---@field WaveVector FVector2D
---@field WaveSpeed float
---@field WKA float
---@field Q float
---@field PhaseOffset float
local FGerstnerWave = {}



---@class FGerstnerWaveOctave
---@field NumWaves int32
---@field AmplitudeScale float
---@field MainDirection float
---@field SpreadAngle float
---@field bUniformSpread boolean
local FGerstnerWaveOctave = {}



---@class FShallowWaterSimulationGrid_DEPRECATED
---@field ArrayValues TArray<FVector4>
---@field NumCells FIntVector2
---@field position FVector
---@field Size FVector2D
---@field Dx FVector2D
---@field BakedTexture UTexture2D
local FShallowWaterSimulationGrid_DEPRECATED = {}



---@class FSphericalPontoon
---@field CenterSocket FName
---@field RelativeLocation FVector
---@field Radius float
---@field bFXEnabled boolean
---@field LocalForce FVector
---@field CenterLocation FVector
---@field SocketRotation FQuat
---@field Offset FVector
---@field WaterHeight float
---@field WaterDepth float
---@field ImmersionDepth float
---@field WaterPlaneLocation FVector
---@field WaterPlaneNormal FVector
---@field WaterSurfacePosition FVector
---@field WaterVelocity FVector
---@field WaterBodyIndex int32
---@field bIsInWater boolean
---@field CurrentWaterBodyComponent UWaterBodyComponent
local FSphericalPontoon = {}



---@class FUnderwaterPostProcessSettings
---@field bEnabled boolean
---@field Priority float
---@field BlendRadius float
---@field BlendWeight float
---@field PostProcessSettings FPostProcessSettings
---@field UnderwaterPostProcessMaterial UMaterialInterface
local FUnderwaterPostProcessSettings = {}



---@class FWaterBodyHeightmapSettings
---@field BlendMode EWaterBrushBlendType
---@field FalloffSettings FWaterFalloffSettings
---@field Effects FWaterBrushEffects
---@field bInvertShape boolean
---@field Priority int32
local FWaterBodyHeightmapSettings = {}



---@class FWaterBodyStaticMeshSettings
---@field bEnableWaterBodyStaticMesh boolean
---@field bSectionWaterBodyStaticMesh boolean
---@field SectionSize double
local FWaterBodyStaticMeshSettings = {}



---@class FWaterBodyWeightmapSettings
---@field FalloffWidth float
---@field EdgeOffset float
---@field ModulationTexture TSoftObjectPtr<UTexture2D>
---@field TextureTiling float
---@field TextureInfluence float
---@field Midpoint float
---@field FinalOpacity float
local FWaterBodyWeightmapSettings = {}



---@class FWaterBrushEffectBlurring
---@field bBlurShape boolean
---@field Radius int32
local FWaterBrushEffectBlurring = {}



---@class FWaterBrushEffectCurlNoise
---@field Curl1Amount float
---@field Curl2Amount float
---@field Curl1Tiling float
---@field Curl2Tiling float
local FWaterBrushEffectCurlNoise = {}



---@class FWaterBrushEffectCurves
---@field bUseCurveChannel boolean
---@field ElevationCurveAsset UCurveFloat
---@field ChannelEdgeOffset float
---@field ChannelDepth float
---@field CurveRampWidth float
local FWaterBrushEffectCurves = {}



---@class FWaterBrushEffectDisplacement
---@field DisplacementHeight float
---@field DisplacementTiling float
---@field Texture TSoftObjectPtr<UTexture2D>
---@field Midpoint float
---@field Channel FLinearColor
---@field WeightmapInfluence float
local FWaterBrushEffectDisplacement = {}



---@class FWaterBrushEffectSmoothBlending
---@field InnerSmoothDistance float
---@field OuterSmoothDistance float
local FWaterBrushEffectSmoothBlending = {}



---@class FWaterBrushEffectTerracing
---@field TerraceAlpha float
---@field TerraceSpacing float
---@field TerraceSmoothness float
---@field MaskLength float
---@field MaskStartOffset float
local FWaterBrushEffectTerracing = {}



---@class FWaterBrushEffects
---@field Blurring FWaterBrushEffectBlurring
---@field CurlNoise FWaterBrushEffectCurlNoise
---@field Displacement FWaterBrushEffectDisplacement
---@field SmoothBlending FWaterBrushEffectSmoothBlending
---@field Terracing FWaterBrushEffectTerracing
local FWaterBrushEffects = {}



---@class FWaterCurveSettings
---@field bUseCurveChannel boolean
---@field ElevationCurveAsset UCurveFloat
---@field ChannelEdgeOffset float
---@field ChannelDepth float
---@field CurveRampWidth float
local FWaterCurveSettings = {}



---@class FWaterFalloffSettings
---@field FalloffMode EWaterBrushFalloffMode
---@field FalloffAngle float
---@field FalloffWidth float
---@field EdgeOffset float
---@field ZOffset float
local FWaterFalloffSettings = {}



---@class FWaterSplineCurveDefaults
---@field DefaultDepth float
---@field DefaultWidth float
---@field DefaultVelocity float
---@field DefaultAudioIntensity float
local FWaterSplineCurveDefaults = {}



---@class IWaterBrushActorInterface : IInterface
local IWaterBrushActorInterface = {}


---@class UBakedShallowWaterSimulationComponent : UPrimitiveComponent
---@field BakedSimulationData UShallowWaterSimulationDataBase
---@field WaterBodies TSet<TSoftObjectPtr<AWaterBody>>
local UBakedShallowWaterSimulationComponent = {}



---@class UBuoyancyComponent : UActorComponent
---@field Pontoons TArray<FSphericalPontoon>
---@field OnEnteredWaterDelegate FBuoyancyComponentOnEnteredWaterDelegate
---@field OnExitedWaterDelegate FBuoyancyComponentOnExitedWaterDelegate
---@field BuoyancyData FBuoyancyData
---@field CurrentWaterBodyComponents TArray<UWaterBodyComponent>
---@field SimulatingComponent UPrimitiveComponent
local UBuoyancyComponent = {}

---@param Pontoon FSphericalPontoon
function UBuoyancyComponent:OnPontoonExitedWater(Pontoon) end
---@param Pontoon FSphericalPontoon
function UBuoyancyComponent:OnPontoonEnteredWater(Pontoon) end
function UBuoyancyComponent:IsOverlappingWaterBody() end
function UBuoyancyComponent:IsInWaterBody() end
---@param OutWaterPlaneLocation FVector
---@param OutWaterPlaneNormal FVector
---@param OutWaterSurfacePosition FVector
---@param OutWaterDepth float
---@param OutWaterBodyIdx int32
---@param OutWaterVelocity FVector
function UBuoyancyComponent:GetLastWaterSurfaceInfo(OutWaterPlaneLocation, OutWaterPlaneNormal, OutWaterSurfacePosition, OutWaterDepth, OutWaterBodyIdx, OutWaterVelocity) end
function UBuoyancyComponent:GetCurrentWaterBodyComponents() end


---@class UDEPRECATED_CustomMeshGenerator : UDEPRECATED_WaterBodyGenerator
---@field MeshComp UStaticMeshComponent
local UDEPRECATED_CustomMeshGenerator = {}



---@class UDEPRECATED_LakeGenerator : UDEPRECATED_WaterBodyGenerator
---@field LakeMeshComp UStaticMeshComponent
---@field LakeCollisionComp UBoxComponent
---@field LakeCollision ULakeCollisionComponent
local UDEPRECATED_LakeGenerator = {}



---@class UDEPRECATED_OceanGenerator : UDEPRECATED_WaterBodyGenerator
---@field CollisionBoxes TArray<UOceanBoxCollisionComponent>
---@field CollisionHullSets TArray<UOceanCollisionComponent>
local UDEPRECATED_OceanGenerator = {}



---@class UDEPRECATED_RiverGenerator : UDEPRECATED_WaterBodyGenerator
---@field SplineMeshComponents TArray<USplineMeshComponent>
local UDEPRECATED_RiverGenerator = {}



---@class UDEPRECATED_WaterBodyGenerator : UObject
local UDEPRECATED_WaterBodyGenerator = {}


---@class UEnvQueryTest_InsideWaterBody : UEnvQueryTest
---@field bIncludeWaves boolean
---@field bSimpleWaves boolean
---@field bIgnoreExclusionVolumes boolean
local UEnvQueryTest_InsideWaterBody = {}



---@class UGerstnerWaterWaveGeneratorBase : UObject
local UGerstnerWaterWaveGeneratorBase = {}

---@param OutWaves TArray<FGerstnerWave>
function UGerstnerWaterWaveGeneratorBase:GenerateGerstnerWaves(OutWaves) end


---@class UGerstnerWaterWaveGeneratorSimple : UGerstnerWaterWaveGeneratorBase
---@field NumWaves int32
---@field Seed int32
---@field Randomness float
---@field MinWavelength float
---@field MaxWavelength float
---@field WavelengthFalloff float
---@field MinAmplitude float
---@field MaxAmplitude float
---@field AmplitudeFalloff float
---@field WindAngleDeg float
---@field DirectionAngularSpreadDeg float
---@field SmallWaveSteepness float
---@field LargeWaveSteepness float
---@field SteepnessFalloff float
local UGerstnerWaterWaveGeneratorSimple = {}



---@class UGerstnerWaterWaveGeneratorSpectrum : UGerstnerWaterWaveGeneratorBase
---@field SpectrumType EWaveSpectrumType
---@field Octaves TArray<FGerstnerWaveOctave>
local UGerstnerWaterWaveGeneratorSpectrum = {}



---@class UGerstnerWaterWaveSubsystem : UEngineSubsystem
local UGerstnerWaterWaveSubsystem = {}


---@class UGerstnerWaterWaves : UWaterWaves
---@field GerstnerWaveGenerator UGerstnerWaterWaveGeneratorBase
---@field GerstnerWaves TArray<FGerstnerWave>
---@field MaxWaveHeight float
local UGerstnerWaterWaves = {}



---@class ULakeCollisionComponent : UPrimitiveComponent
---@field CachedBodySetup UBodySetup
---@field BoxExtent FVector
local ULakeCollisionComponent = {}



---@class UNiagaraDataInterfaceWater : UNiagaraDataInterface
---@field bFindWaterBodyOnSpawn boolean
---@field bEvaluateSystemDepth boolean
---@field bEvaluateSystemDepthPerFrame boolean
---@field SourceBodyComponent TSoftObjectPtr<UObject>
local UNiagaraDataInterfaceWater = {}



---@class UNiagaraWaterFunctionLibrary : UBlueprintFunctionLibrary
local UNiagaraWaterFunctionLibrary = {}

---@param NiagaraSystem UNiagaraComponent
---@param OverrideName FString
---@param WaterBodyComponent UWaterBodyComponent
function UNiagaraWaterFunctionLibrary:SetWaterBodyComponent(NiagaraSystem, OverrideName, WaterBodyComponent) end
---@param NiagaraSystem UNiagaraComponent
---@param OverrideName FString
---@param WaterBody AWaterBody
function UNiagaraWaterFunctionLibrary:SetWaterBody(NiagaraSystem, OverrideName, WaterBody) end


---@class UOceanBoxCollisionComponent : UBoxComponent
local UOceanBoxCollisionComponent = {}


---@class UOceanCollisionComponent : UPrimitiveComponent
---@field CachedBodySetup UBodySetup
local UOceanCollisionComponent = {}



---@class UShallowWaterSimulationData : UShallowWaterSimulationDataBase
---@field ArrayValues TArray<FVector4>
local UShallowWaterSimulationData = {}



---@class UShallowWaterSimulationData16 : UShallowWaterSimulationDataBase
---@field ArrayValues TArray<uint16>
local UShallowWaterSimulationData16 = {}



---@class UShallowWaterSimulationDataBase : UObject
---@field NumCells FIntVector2
---@field position FVector
---@field Size FVector2D
---@field BakedTexture UTexture2D
local UShallowWaterSimulationDataBase = {}



---@class UShallowWaterSimulationDataSparse : UShallowWaterSimulationDataBase
---@field BlockValues TArray<uint16>
---@field GridIndexToBlockIndex TMap<FIntVector2, int32>
local UShallowWaterSimulationDataSparse = {}



---@class UUnderwaterPostProcessVolume : UObject
local UUnderwaterPostProcessVolume = {}


---@class UWaterBodyComponent : UPrimitiveComponent
---@field TargetWaveMaskDepth float
---@field MaxWaveHeightOffset float
---@field UnderwaterPostProcessSettings FUnderwaterPostProcessSettings
---@field CurveSettings FWaterCurveSettings
---@field WaterMaterial UMaterialInterface
---@field WaterHLODMaterial UMaterialInterface
---@field WaterStaticMeshMaterial UMaterialInterface
---@field UnderwaterPostProcessMaterial UMaterialInterface
---@field WaterInfoMaterial UMaterialInterface
---@field WaterHeightmapSettings FWaterBodyHeightmapSettings
---@field LayerWeightmapSettings TMap<FName, FWaterBodyWeightmapSettings>
---@field ShapeDilation float
---@field CollisionHeightOffset float
---@field bAffectsLandscape boolean
---@field StaticMeshSettings FWaterBodyStaticMeshSettings
---@field WaterBodyIndex int32
---@field WaterMeshOverride UStaticMesh
---@field bAlwaysGenerateWaterMeshTiles boolean
---@field OverlapMaterialPriority int32
---@field WaterSplineMetadata UWaterSplineMetadata
---@field WaterMID UMaterialInstanceDynamic
---@field WaterStaticMeshMID UMaterialInstanceDynamic
---@field UnderwaterPostProcessMID UMaterialInstanceDynamic
---@field WaterInfoMID UMaterialInstanceDynamic
---@field WaterBodyIslands TArray<TSoftObjectPtr<AWaterBodyIsland>>
---@field WaterBodyExclusionVolumes TArray<TSoftObjectPtr<AWaterBodyExclusionVolume>>
---@field Landscape TWeakObjectPtr<ALandscapeProxy>
---@field OwningWaterZone TSoftObjectPtr<AWaterZone>
---@field WaterZoneOverride TSoftObjectPtr<AWaterZone>
---@field CurrentPostProcessSettings FPostProcessSettings
---@field WaterNavAreaClass TSubclassOf<UNavAreaBase>
---@field FixedWaterDepth double
---@field BakedShallowWaterSim TWeakObjectPtr<UBakedShallowWaterSimulationComponent>
---@field bUseBakedSimForQueriesAndPhysics boolean
local UWaterBodyComponent = {}

---@param InWaterZoneOverride TSoftObjectPtr<AWaterZone>
function UWaterBodyComponent:SetWaterZoneOverride(InWaterZoneOverride) end
---@param InKey float
---@param InVelocity float
function UWaterBodyComponent:SetWaterVelocityAtSplineInputKey(InKey, InVelocity) end
---@param InMaterial UMaterialInterface
function UWaterBodyComponent:SetWaterStaticMeshMaterial(InMaterial) end
---@param InMaterial UMaterialInterface
function UWaterBodyComponent:SetWaterMaterial(InMaterial) end
---@param InMaterial UMaterialInterface
function UWaterBodyComponent:SetWaterInfoMaterial(InMaterial) end
---@param InWaterMaterial UMaterialInterface
---@param InUnderWaterPostProcessMaterial UMaterialInterface
function UWaterBodyComponent:SetWaterAndUnderWaterPostProcessMaterial(InWaterMaterial, InUnderWaterPostProcessMaterial) end
---@param InMaterial UMaterialInterface
function UWaterBodyComponent:SetUnderwaterPostProcessMaterial(InMaterial) end
---@param InKey float
---@param InAudioIntensity float
function UWaterBodyComponent:SetAudioIntensityAtSplineInputKey(InKey, InAudioIntensity) end
---@param bShapeOrPositionChanged boolean
---@param bWeightmapSettingsChanged boolean
---@param bUserTriggeredChanged boolean
function UWaterBodyComponent:OnWaterBodyChanged(bShapeOrPositionChanged, bWeightmapSettingsChanged, bUserTriggeredChanged) end
function UWaterBodyComponent:GetWaterWaves() end
---@param InKey float
function UWaterBodyComponent:GetWaterVelocityVectorAtSplineInputKey(InKey) end
---@param InKey float
function UWaterBodyComponent:GetWaterVelocityAtSplineInputKey(InKey) end
---@param InLocation FVector
---@param OutWaterSurfaceLocation FVector
---@param OutWaterSurfaceNormal FVector
---@param OutWaterVelocity FVector
---@param OutWaterDepth float
---@param bIncludeDepth boolean
function UWaterBodyComponent:GetWaterSurfaceInfoAtLocation(InLocation, OutWaterSurfaceLocation, OutWaterSurfaceNormal, OutWaterVelocity, OutWaterDepth, bIncludeDepth) end
function UWaterBodyComponent:GetWaterStaticMeshMaterialInstance() end
function UWaterBodyComponent:GetWaterSpline() end
function UWaterBodyComponent:GetWaterMaterialInstance() end
function UWaterBodyComponent:GetWaterMaterial() end
function UWaterBodyComponent:GetWaterLODMaterialInstance() end
function UWaterBodyComponent:GetWaterInfoMaterialInstance() end
function UWaterBodyComponent:GetWaterBodyActor() end
function UWaterBodyComponent:GetUnderwaterPostProcessMaterialInstance() end
function UWaterBodyComponent:GetStandardRenderableComponents() end
function UWaterBodyComponent:GetRiverToOceanTransitionMaterialInstance() end
function UWaterBodyComponent:GetRiverToOceanTransitionMaterial() end
function UWaterBodyComponent:GetRiverToLakeTransitionMaterialInstance() end
function UWaterBodyComponent:GetRiverToLakeTransitionMaterial() end
function UWaterBodyComponent:GetMaxWaveHeight() end
function UWaterBodyComponent:GetIslands() end
function UWaterBodyComponent:GetExclusionVolumes() end
---@param bInOnlyEnabledComponents boolean
function UWaterBodyComponent:GetCollisionComponents(bInOnlyEnabledComponents) end
---@param InKey float
function UWaterBodyComponent:GetAudioIntensityAtSplineInputKey(InKey) end


---@class UWaterBodyCustomComponent : UWaterBodyComponent
---@field MeshComp UStaticMeshComponent
local UWaterBodyCustomComponent = {}



---@class UWaterBodyHLODBuilder : UHLODBuilder
local UWaterBodyHLODBuilder = {}


---@class UWaterBodyInfoMeshComponent : UWaterBodyMeshComponent
---@field bIsDilatedMesh boolean
---@field bIsConservativeRasterCompatible boolean
local UWaterBodyInfoMeshComponent = {}



---@class UWaterBodyLakeComponent : UWaterBodyComponent
---@field LakeMeshComp UStaticMeshComponent
---@field LakeCollision ULakeCollisionComponent
local UWaterBodyLakeComponent = {}



---@class UWaterBodyMeshComponent : UStaticMeshComponent
local UWaterBodyMeshComponent = {}


---@class UWaterBodyOceanComponent : UWaterBodyComponent
---@field CollisionBoxes TArray<UOceanBoxCollisionComponent>
---@field CollisionHullSets TArray<UOceanCollisionComponent>
---@field CollisionExtents FVector
---@field OceanExtents FVector2D
---@field SavedZoneLocation FVector2D
---@field bCenterOnWaterZone boolean
---@field HeightOffset float
local UWaterBodyOceanComponent = {}



---@class UWaterBodyRiverComponent : UWaterBodyComponent
---@field SplineMeshComponents TArray<USplineMeshComponent>
---@field LakeTransitionMaterial UMaterialInterface
---@field LakeTransitionMID UMaterialInstanceDynamic
---@field OceanTransitionMaterial UMaterialInterface
---@field OceanTransitionMID UMaterialInstanceDynamic
local UWaterBodyRiverComponent = {}

---@param InKey float
---@param InWidth float
function UWaterBodyRiverComponent:SetRiverWidthAtSplineInputKey(InKey, InWidth) end
---@param InKey float
---@param InDepth float
function UWaterBodyRiverComponent:SetRiverDepthAtSplineInputKey(InKey, InDepth) end
---@param InMat UMaterialInterface
function UWaterBodyRiverComponent:SetOceanTransitionMaterial(InMat) end
---@param InMat UMaterialInterface
function UWaterBodyRiverComponent:SetLakeTransitionMaterial(InMat) end
---@param InLakeTransition UMaterialInterface
---@param InOceanTransition UMaterialInterface
function UWaterBodyRiverComponent:SetLakeAndOceanTransitionMaterials(InLakeTransition, InOceanTransition) end
---@param InKey float
function UWaterBodyRiverComponent:GetRiverWidthAtSplineInputKey(InKey) end
---@param InKey float
function UWaterBodyRiverComponent:GetRiverDepthAtSplineInputKey(InKey) end


---@class UWaterBodyStaticMeshComponent : UWaterBodyMeshComponent
local UWaterBodyStaticMeshComponent = {}


---@class UWaterMeshComponent : UMeshComponent
---@field ForceCollapseDensityLevel int32
---@field FarDistanceMaterial UMaterialInterface
---@field FarDistanceMeshExtent float
---@field TileSize float
---@field QuadTreeResolution FIntPoint
---@field UsedMaterials TSet<UMaterialInterface>
---@field MaterialToMID TMap<UMaterialInterface, UMaterialInstanceDynamic>
---@field bUseFarMeshWithoutOcean boolean
---@field FarDistanceMeshHeightWithoutOcean double
---@field TessellationFactor int32
---@field LODScale float
local UWaterMeshComponent = {}

function UWaterMeshComponent:IsEnabled() end


---@class UWaterRuntimeSettings : UDeveloperSettings
---@field CollisionChannelForWaterTraces ECollisionChannel
---@field MaterialParameterCollection TSoftObjectPtr<UMaterialParameterCollection>
---@field WaterBodyIconWorldZOffset float
---@field DefaultWaterCollisionProfileName FName
---@field DefaultWaterInfoMaterial TSoftObjectPtr<UMaterialInterface>
---@field WaterBodyRiverComponentClass TSubclassOf<UWaterBodyRiverComponent>
---@field WaterBodyLakeComponentClass TSubclassOf<UWaterBodyLakeComponent>
---@field WaterBodyOceanComponentClass TSubclassOf<UWaterBodyOceanComponent>
---@field WaterBodyCustomComponentClass TSubclassOf<UWaterBodyCustomComponent>
---@field bWarnOnMismatchOceanExtent boolean
local UWaterRuntimeSettings = {}



---@class UWaterSplineComponent : USplineComponent
---@field WaterSplineDefaults FWaterSplineCurveDefaults
---@field PreviousWaterSplineDefaults FWaterSplineCurveDefaults
local UWaterSplineComponent = {}

function UWaterSplineComponent:K2_SynchronizeAndBroadcastDataChange() end


---@class UWaterSplineMetadata : USplineMetadata
---@field Depth FInterpCurveFloat
---@field WaterVelocityScalar FInterpCurveFloat
---@field RiverWidth FInterpCurveFloat
---@field AudioIntensity FInterpCurveFloat
---@field WaterVelocity FInterpCurveVector
local UWaterSplineMetadata = {}



---@class UWaterSubsystem : UTickableWorldSubsystem
---@field BuoyancyManager ABuoyancyManager
---@field OnCameraUnderwaterStateChanged FWaterSubsystemOnCameraUnderwaterStateChanged
---@field OnWaterScalabilityChanged FWaterSubsystemOnWaterScalabilityChanged
---@field DefaultRiverMesh UStaticMesh
---@field DefaultLakeMesh UStaticMesh
---@field MaterialParameterCollection UMaterialParameterCollection
---@field UnderwaterPostProcessVolume UUnderwaterPostProcessVolume
local UWaterSubsystem = {}

---@param InFloodHeight float
function UWaterSubsystem:SetOceanFloodHeight(InFloodHeight) end
---@param Message FString
---@param bWarning boolean
function UWaterSubsystem:PrintToWaterLog(Message, bWarning) end
function UWaterSubsystem:IsWaterRenderingEnabled() end
function UWaterSubsystem:IsUnderwaterPostProcessEnabled() end
function UWaterSubsystem:IsShallowWaterSimulationEnabled() end
function UWaterSubsystem:GetWaterTimeSeconds() end
function UWaterSubsystem:GetUnderwaterPreciseTraceDistance() end
function UWaterSubsystem:GetUnderwaterCollisionTraceDistance() end
function UWaterSubsystem:GetSmoothedWorldTimeSeconds() end
function UWaterSubsystem:GetShallowWaterSimulationRenderTargetSize() end
function UWaterSubsystem:GetShallowWaterMaxImpulseForces() end
function UWaterSubsystem:GetShallowWaterMaxDynamicForces() end
function UWaterSubsystem:GetOceanTotalHeight() end
function UWaterSubsystem:GetOceanFloodHeight() end
function UWaterSubsystem:GetOceanBaseHeight() end
function UWaterSubsystem:GetCameraUnderwaterDepth() end


---@class UWaterTerrainComponent : UActorComponent
---@field WaterZoneOverride TSoftObjectPtr<AWaterZone>
local UWaterTerrainComponent = {}



---@class UWaterWaves : UWaterWavesBase
local UWaterWaves = {}


---@class UWaterWavesAsset : UObject
---@field WaterWaves UWaterWaves
local UWaterWavesAsset = {}



---@class UWaterWavesAssetReference : UWaterWavesBase
---@field WaterWavesAsset UWaterWavesAsset
local UWaterWavesAssetReference = {}



---@class UWaterWavesBase : UObject
local UWaterWavesBase = {}


