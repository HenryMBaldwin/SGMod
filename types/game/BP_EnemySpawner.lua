---@meta

---@class ABP_EnemySpawner_C : ANG_EnemySpawner
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InitLocation UStaticMeshComponent
---@field DeactivationCollider UBoxComponent
---@field ActivationCollider UBoxComponent
---@field DeactivationColliders USceneComponent
---@field ActivationColliders USceneComponent
---@field DebugSpawnLocationCone UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field AvailableBlood double
---@field SpawnList TMap<TSoftClassPtr<ANG_NonPlayable_Character>, double>
---@field PlayerCountActivation int32
---@field NumberWaves TArray<int32>
---@field BloodPerWave TArray<double>
---@field WaveSpawnInterval TArray<double>
---@field EnemySpawnInterval TArray<double>
---@field InitialDelay TArray<double>
---@field IsEnabled boolean
---@field IsActive boolean
---@field NearbyPlayers TArray<ANG_Player_Character>
---@field TimeSinceLastSpawn double
---@field TotalWeight double
---@field Random double
---@field BloodLeftToSpawn double
---@field EnemyDataStructs TArray<FEnemyData>
---@field OnStarted FBP_EnemySpawner_COnStarted
---@field OnActivated FBP_EnemySpawner_COnActivated
---@field OnDeactivated FBP_EnemySpawner_COnDeactivated
---@field AffordableEnemies TArray<FEnemyData>
---@field ActualWaveValue double
---@field ActualWaveInterval double
---@field HasSpawned boolean
---@field WaveValueMultiplier double
---@field EnemyManagerRef ABP_Enemy_Manager_C
---@field UseSpawnBucket boolean
---@field CumulativeWeights boolean
---@field SpawnBuckets TArray<FName>
---@field SpawnChanceList TMap<TSoftClassPtr<ANG_NonPlayable_Character>, double>
---@field EnemyBloodValueScalar double
---@field SplineActor ABP_AI_Spline_C
---@field TeamID ENG_TeamId
---@field WaveCounter int32
---@field MaxElites TArray<int32>
---@field SpawnedElites int32
---@field MaxElites_PerWave TArray<int32>
---@field SpawnedElites_PerWave int32
---@field AdjustedSpawnList TMap<TSoftClassPtr<ANG_NonPlayable_Character>, double>
---@field SpawnMessageEnabled boolean
---@field ExcludeFromBloodScaling boolean
---@field GateActors TArray<AActor>
---@field ReinforcementsMessage FText
local ABP_EnemySpawner_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_EnemySpawner_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_EnemySpawner_C:CloseGates() end
---@param EnemyToReplace TSoftClassPtr<ANG_NonPlayable_Character>
---@param ReplacementEnemy TSoftClassPtr<ANG_NonPlayable_Character>
function ABP_EnemySpawner_C:ReplaceEnemy(EnemyToReplace, ReplacementEnemy) end
ABP_EnemySpawner_C['NotAtFinalWave?'] = function(self) end
function ABP_EnemySpawner_C:EndSpawning() end
function ABP_EnemySpawner_C:WillSpawn() end
---@param Object UObject
function ABP_EnemySpawner_C:UpdateNearbyPlayers(Object) end
ABP_EnemySpawner_C['End Spawning and Destroy Actor'] = function(self) end
---@param Output FEnemyData
function ABP_EnemySpawner_C:GetEnemyToSpawn(Output) end
---@param EnemyClass TSoftClassPtr<ANG_NonPlayable_Character>
---@param BloodValue double
function ABP_EnemySpawner_C:SpawnEnemy(EnemyClass, BloodValue) end
function ABP_EnemySpawner_C:UserConstructionScript() end
---@param Loaded UObject
function ABP_EnemySpawner_C:OnLoaded_01CF9A704976EC81DE2786971BA85F42(Loaded) end
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_EnemySpawner_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_EnemySpawner_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param DeltaSeconds float
function ABP_EnemySpawner_C:ReceiveTick(DeltaSeconds) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_EnemySpawner_C:OnComponentBeginOverlap_Event(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_EnemySpawner_C:OnComponentEndOverlap_Event(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
function ABP_EnemySpawner_C:InitSpawner() end
---@param OwningActor AActor
---@param DeathStateStruct FNG_DeathStateStruct
function ABP_EnemySpawner_C:BndEvt__BP_EnemySpawner_AttributeComponent_K2Node_ComponentBoundEvent_2_NG_SharedDeathEvent__DelegateSignature(OwningActor, DeathStateStruct) end
function ABP_EnemySpawner_C:MulticastPlaySpawnSound() end
---@param WaveIntervalMultiplier double
---@param WaveValueMultiplier double
---@param TotalBloodMultiplier double
function ABP_EnemySpawner_C:SetSpawnParameters(WaveIntervalMultiplier, WaveValueMultiplier, TotalBloodMultiplier) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:PostInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_EnemySpawner_C:CancelInteraction(InteractionComponent) end
---@param EntryPoint int32
function ABP_EnemySpawner_C:ExecuteUbergraph_BP_EnemySpawner(EntryPoint) end
function ABP_EnemySpawner_C:OnDeactivated__DelegateSignature() end
function ABP_EnemySpawner_C:OnActivated__DelegateSignature() end
function ABP_EnemySpawner_C:OnStarted__DelegateSignature() end


