---@meta

---@class ANG_AI_MovingTarget : AActor
---@field MovementInterpSpeed float
---@field InstantTeleportDistance float
local ANG_AI_MovingTarget = {}

---@param Location FVector
function ANG_AI_MovingTarget:SetTargetLocation(Location) end


---@class ANG_AbilityActor : AActor
---@field DeathDuration float
---@field EDefaultTeamId ENG_TeamId
---@field MaxHealth float
---@field AbilitySystemComponent UNG_AbilitySystemComponent
---@field OnTeamChangedDelegate FNG_AbilityActorOnTeamChangedDelegate
---@field MyTeamID FNG_TeamId
---@field AbilitySet UNG_AbilitySet
---@field GrantedAbilitySetHandles TArray<FNG_AbilitySet_GrantedHandles>
---@field AttributeComponent UNG_SharedAttributeComponent
---@field SharedAttributeSet UNG_SharedAttributeSet
local ANG_AbilityActor = {}

function ANG_AbilityActor:RemoveAfterDeath() end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function ANG_AbilityActor:OnDeathStateChanged(OldState, NewState) end
---@param AbilityActor ANG_AbilityActor
---@param DeathState FNG_DeathStateStruct
function ANG_AbilityActor:K2_OnDeathStarted(AbilityActor, DeathState) end


---@class ANG_BloodPouch : AActor
---@field Blood int32
local ANG_BloodPouch = {}



---@class ANG_Breakable : AGeometryCollectionActor
---@field StaticMesh UStaticMeshComponent
---@field MaxLifeSpanAfterBreak float
---@field CanDissolve boolean
---@field Dissolve_TimeOffset float
---@field Dissolve_FadeOutTime float
---@field MeshShrinkDuration float
---@field MeshShrinkDurationLeft float
local ANG_Breakable = {}

---@param WasBroken boolean
function ANG_Breakable:OnBreakEvent(WasBroken) end
function ANG_Breakable:K2_OnBreak() end
---@param BreakEvent FChaosBreakEvent
function ANG_Breakable:HandleOnBreakEvent(BreakEvent) end


---@class ANG_Breakable_Manager : AActor
---@field BreakableTracker FBreakableContainer
---@field ColliderPool TArray<ANG_PooledFieldSystemActor>
local ANG_Breakable_Manager = {}

---@param Location FVector
---@param Radius float
function ANG_Breakable_Manager:TriggerOnceAtLocation(Location, Radius) end
---@param Collider ANG_PooledFieldSystemActor
function ANG_Breakable_Manager:ReturnCollider(Collider) end
---@param ColliderOwner AActor
---@param EndPlayReason EEndPlayReason::Type
function ANG_Breakable_Manager:OnColliderOwnerDestroyed(ColliderOwner, EndPlayReason) end
---@param ColliderOwner AActor
---@param ColliderRadius float
function ANG_Breakable_Manager:GetCollider(ColliderOwner, ColliderRadius) end
---@param WorldContextObject UObject
function ANG_Breakable_Manager:GetBreakableManager(WorldContextObject) end
function ANG_Breakable_Manager:EmptyTracker() end


---@class ANG_Character : ACharacter
---@field OnDeathStateChangedDelegate FNG_CharacterOnDeathStateChangedDelegate
---@field ShouldTriggerOnDeathEvents boolean
---@field MotionWarpingComponent UMotionWarpingComponent
---@field OnHitboxBeginOverlapDelegate FNG_CharacterOnHitboxBeginOverlapDelegate
---@field StunMontage UAnimMontage
---@field HitReactMontage UAnimMontage
---@field BlockingHitReactMontage UAnimMontage
---@field DeathMontage UAnimMontage
---@field DeathPose UAnimSequence
---@field TotalDamageContribution TMap<ANG_PlayerState, float>
---@field DeathSound USoundBase
---@field TargetComponents TArray<UNG_TargetComponent>
---@field DisplayName FText
---@field HitreactComponent UNG_HitreactComponent
---@field ConversationComponent UNG_ConversationParticipantComponent
---@field NavInvokerComponent UNavigationInvokerComponent
---@field GrantedAbilitySetHandles TArray<FNG_AbilitySet_GrantedHandles>
---@field DamageNumberClass TSubclassOf<UNG_FloatingDamageWidgetComponent>
---@field MovementSpeedTargetInterpSpeed float
---@field TimeDilationTargetInterpSpeed float
---@field SizeScaleTargetInterpSpeed float
---@field MyTeamID FNG_TeamId
---@field OnTeamChangedDelegate FNG_CharacterOnTeamChangedDelegate
---@field DefaultJumpVelocity float
---@field DefaultGravityScale float
local ANG_Character = {}

---@param Location FVector
---@param Rotation FRotator
function ANG_Character:SafeTeleportTo(Location, Rotation) end
---@param Tag FGameplayTag
function ANG_Character:OnTagRemoved(Tag) end
---@param Tag FGameplayTag
function ANG_Character:OnTagGranted(Tag) end
---@param NewScale float
function ANG_Character:OnScaleChanged(NewScale) end
---@param OldTeamID FNG_TeamId
function ANG_Character:OnRep_MyTeamID(OldTeamID) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ANG_Character:OnHitboxBeginOverlap(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function ANG_Character:OnDeathStateChanged(OldState, NewState) end
---@param Message FClientConversationMessagePayload
function ANG_Character:OnConversationUpdated(Message) end
---@param Started boolean
function ANG_Character:OnConversationStatusChanged(Started) end
---@param TeamAgent UObject
---@param OldTeam int32
---@param NewTeam int32
function ANG_Character:OnControllerChangedTeam(TeamAgent, OldTeam, NewTeam) end
---@param Target FName
---@param TargetLocation FVector
function ANG_Character:Multicast_SetWarpTarget(Target, TargetLocation) end
---@param CountAsDeath boolean
function ANG_Character:KillCharacter(CountAsDeath) end
---@param Player ANG_PlayerState
---@param DamageDealt FNG_DamageEvent
function ANG_Character:K2_HandleDamageGameplayCues(Player, DamageDealt) end
function ANG_Character:IsSummon() end
function ANG_Character:IsDeadOrDying() end
function ANG_Character:IsAlive() end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param InstigatorActor AActor
function ANG_Character:InternalOnTimeDilationChange(SharedAttributeComponent, OldValue, NewValue, InstigatorActor) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param InstigatorActor AActor
function ANG_Character:InternalOnSizeScaleChange(SharedAttributeComponent, OldValue, NewValue, InstigatorActor) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param InstigatorActor AActor
function ANG_Character:InternalOnRotationRateChanged(SharedAttributeComponent, OldValue, NewValue, InstigatorActor) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param InstigatorActor AActor
function ANG_Character:InternalOnMovementSpeedChange(SharedAttributeComponent, OldValue, NewValue, InstigatorActor) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param InstigatorActor AActor
function ANG_Character:InternalOnHealthChanged(SharedAttributeComponent, OldValue, NewValue, InstigatorActor) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param InstigatorActor AActor
function ANG_Character:InternalOnEnergyChanged(SharedAttributeComponent, OldValue, NewValue, InstigatorActor) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetSwiftness(UseInstigatorIfAvailable) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetStrength(UseInstigatorIfAvailable) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetStamina(UseInstigatorIfAvailable) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetResilience(UseInstigatorIfAvailable) end
function ANG_Character:GetPlayerAttributes() end
function ANG_Character:GetNGMovementComponent() end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetLuck(UseInstigatorIfAvailable) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetIntelligence(UseInstigatorIfAvailable) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetFinesse(UseInstigatorIfAvailable) end
---@param UseInstigatorIfAvailable boolean
function ANG_Character:GetFaith(UseInstigatorIfAvailable) end
function ANG_Character:GetDeathState() end
function ANG_Character:GetCurrentMovementSpeedScalar() end
function ANG_Character:GetConversationComponent() end
---@param AbilityTags FGameplayTagContainer
---@param ActiveAbilities TArray<UNG_GameplayAbility>
function ANG_Character:GetActiveAbilitiesWithTags(AbilityTags, ActiveAbilities) end
function ANG_Character:CallClientJump() end
---@param AbilityTags FGameplayTagContainer
---@param bAllowRemoteActivation boolean
function ANG_Character:ActivateAbilitiesWithTags(AbilityTags, bAllowRemoteActivation) end


---@class ANG_CurseManager : AActor
---@field OnCurseAdded FNG_CurseManagerOnCurseAdded
---@field OnCurseRemoved FNG_CurseManagerOnCurseRemoved
---@field ReplicatedActiveCurses TArray<UNG_CurseAsset>
---@field ActiveCurses TMap<UNG_CurseAsset, UNG_CorruptionCard>
---@field PreLoadingCurses TMap<UNG_CurseAsset, TSubclassOf<UNG_CorruptionCard>>
---@field AbilitySystemComponent UNG_AbilitySystemComponent
local ANG_CurseManager = {}

---@param OldCurses TArray<UNG_CurseAsset>
function ANG_CurseManager:OnRep_ActiveCurses(OldCurses) end
---@param WorldContextObject UObject
function ANG_CurseManager:GetCurseManager(WorldContextObject) end
---@param WorldContextObject UObject
---@param ProgressionTag FGameplayTag
function ANG_CurseManager:GetCurseByProgressionTag(WorldContextObject, ProgressionTag) end
function ANG_CurseManager:GetActiveCurses() end
function ANG_CurseManager:GetAbilitySystemComponent() end


---@class ANG_DebugHUD : AHUD
local ANG_DebugHUD = {}


---@class ANG_DetourCrowdAIController : AAIController
---@field OnTeamChangedDelegate FNG_DetourCrowdAIControllerOnTeamChangedDelegate
---@field MyTeamID FNG_TeamId
---@field DefaultTeamID FNG_TeamId
local ANG_DetourCrowdAIController = {}



---@class ANG_EnemyManager : AActor
---@field Spawner_WaveIntervalMultiplier float
---@field Spawner_WaveValueMultiplier float
---@field Spawner_TotalBloodMultiplier float
---@field RequestedArbitraryEnemyClasses TArray<TSoftClassPtr<ANG_NonPlayable_Character>>
---@field RequestedLevelEnemyClasses TArray<TSoftClassPtr<ANG_NonPlayable_Character>>
---@field Enemies TArray<ANG_NonPlayable_Character>
---@field LoadedArbitraryEnemyClasses TArray<TSubclassOf<ANG_NonPlayable_Character>>
---@field LoadedLevelEnemyClasses TArray<TSubclassOf<ANG_NonPlayable_Character>>
---@field SpawnDelay float
---@field EnemyBucketData UDataTable
local ANG_EnemyManager = {}

---@param Enemy ANG_NonPlayable_Character
function ANG_EnemyManager:UnRegisterEnemy(Enemy) end
---@param SpawnParams FSpawnEnemyParams
function ANG_EnemyManager:SpawnEnemyUnSafe(SpawnParams) end
---@param Enemy ANG_NonPlayable_Character
function ANG_EnemyManager:RegisterEnemy(Enemy) end
function ANG_EnemyManager:OnSpawnerParametersChanged() end
function ANG_EnemyManager:OnRep_RequestedEnemyClasses() end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ANG_EnemyManager:K2_HandleLevelPreLoad(CurrentLevel, NextLevel) end
function ANG_EnemyManager:InitSpawns() end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ANG_EnemyManager:HandleLevelPreLoad(CurrentLevel, NextLevel) end
---@param Buckets TArray<FName>
---@param CumulativeWeights boolean
function ANG_EnemyManager:GetRandomEnemyFromSpawnBuckets(Buckets, CumulativeWeights) end
---@param Bucket TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float>
---@param BucketTotalWeight float
function ANG_EnemyManager:GetRandomEnemyFromSpawnBucket(Bucket, BucketTotalWeight) end
---@param Buckets TArray<FName>
---@param MergedBucket TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float>
---@param MergedTotalWeight float
---@param CumulativeWeights boolean
function ANG_EnemyManager:GetMergedSpawnBucket(Buckets, MergedBucket, MergedTotalWeight, CumulativeWeights) end
---@param WorldContextObject UObject
function ANG_EnemyManager:Get(WorldContextObject) end
function ANG_EnemyManager:BroadcastSpawnsInitialized() end
---@param SoftClassPtr TSoftClassPtr<ANG_NonPlayable_Character>
function ANG_EnemyManager:AddRequestedArbitraryEnemyClass(SoftClassPtr) end


---@class ANG_EnemySpawner : ANG_AbilityActor
---@field SpawnerComponent UNG_EnemySpawnerComponent
local ANG_EnemySpawner = {}



---@class ANG_Enemy_Character : ANG_NonPlayable_Character
local ANG_Enemy_Character = {}


---@class ANG_EnvironmentalCharacter : AActor
---@field CapsuleComponent UCapsuleComponent
---@field AggroCollisionComponent USphereComponent
---@field SkeletalMeshComponent USkeletalMeshComponent
---@field AggroRadius float
---@field IdleToInitTime float
---@field IsAggroed boolean
---@field AnimInstance UNG_AnimInstance_EnvironmentalChar
---@field IsDying boolean
---@field DeathDuration float
---@field InitSequence UAnimSequenceBase
---@field InitToIdleSequence UAnimSequenceBase
---@field IdleSequence UAnimSequenceBase
---@field IdleToInitSequence UAnimSequenceBase
---@field CowerSequence UAnimSequenceBase
local ANG_EnvironmentalCharacter = {}

function ANG_EnvironmentalCharacter:OnRep_IsDying() end
function ANG_EnvironmentalCharacter:OnRep_IsAggroed() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ANG_EnvironmentalCharacter:OnHitboxCollisionOverlap(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param Source AActor
function ANG_EnvironmentalCharacter:OnHit(Source) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ANG_EnvironmentalCharacter:OnAggroCollisionEndOverlap(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ANG_EnvironmentalCharacter:OnAggroCollisionBeginOverlap(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param NewIsAggroed boolean
function ANG_EnvironmentalCharacter:OnAggroChanged(NewIsAggroed) end


---@class ANG_EventManager : AActor
---@field LoadingEvent FEventData
---@field EventSpawnTransform FTransform
---@field EventActorOwner AActor
---@field EventPortalSpawner ANG_PortalSpawner
---@field PreviouslySpawnedEvents TArray<FName>
---@field CachedEventData UDataTable
---@field QuestEventConditions UDataTable
local ANG_EventManager = {}

---@param EventName FName
---@param InEventActorOwner AActor
---@param Transform FTransform
---@param PortalSpawner ANG_PortalSpawner
function ANG_EventManager:SpawnEventActorFromName(EventName, InEventActorOwner, Transform, PortalSpawner) end
function ANG_EventManager:OnEventActorClassLoaded() end


---@class ANG_Event_Base : AActor
---@field PortalSpawner ANG_PortalSpawner
local ANG_Event_Base = {}



---@class ANG_GameMode : AGameModeBase
---@field InactivePlayerArray TArray<ANG_PlayerState>
---@field MaxInactivePlayers int32
---@field InactivePlayerStateLifeSpan float
---@field IsOnlineGameMode boolean
local ANG_GameMode = {}

---@param Controller ANG_PlayerController
function ANG_GameMode:UnstuckPlayer(Controller) end
---@param FirstTime boolean
function ANG_GameMode:StartTutorial(FirstTime) end
---@param RunInfo FNG_InitRunInfo
function ANG_GameMode:StartRun(RunInfo) end
function ANG_GameMode:LoadRun() end
function ANG_GameMode:HasAllClientsLoadedCurrentWorld() end
---@param InCurrentLevel FNG_LevelLoadingData
---@param InNextLevel FNG_LevelLoadingData
function ANG_GameMode:HandleLevelPreLoad(InCurrentLevel, InNextLevel) end
---@param LoadedLevel FNG_LevelLoadingData
function ANG_GameMode:HandleLevelPostLoad(LoadedLevel) end
function ANG_GameMode:CanLoadRun() end


---@class ANG_GameMode_Startup : AGameModeBase
local ANG_GameMode_Startup = {}


---@class ANG_GameSession : AGameSession
local ANG_GameSession = {}


---@class ANG_GameState : AGameStateBase
---@field OnNumPlayersChanged FNG_GameStateOnNumPlayersChanged
---@field LevelTargetBloodOverride float
---@field OnPlayerStateAdded FNG_GameStateOnPlayerStateAdded
---@field OnPlayerStateRemoved FNG_GameStateOnPlayerStateRemoved
---@field LevelIndex int32
---@field CurrentLevelStruct FNG_LevelLoadingData
---@field CurrentLevelStreamingObject ULevelStreamingDynamic
---@field bServerIsLoadingLevel boolean
---@field SelectedGameMode TSubclassOf<ANG_GameMode>
---@field OnDifficultyChanged FNG_GameStateOnDifficultyChanged
---@field Difficulty ENG_Difficulty
---@field OnAwarenessChanged FNG_GameStateOnAwarenessChanged
---@field AwarenessLevel int32
---@field OnDomainChanged FNG_GameStateOnDomainChanged
---@field Domain ENG_Domain
---@field CurrentGate FNG_ReadyUpGate
---@field CurseManager ANG_CurseManager
---@field InitRunInfo FNG_InitRunInfo
---@field OnNPCDeath FNG_GameStateOnNPCDeath
---@field GameStateTagContainer FGameplayTagContainer
---@field BreakableManager ANG_Breakable_Manager
---@field EnemyManager ANG_EnemyManager
---@field EventManager ANG_EventManager
---@field LootManager ANG_LootManager
---@field EventManagerClass TSubclassOf<ANG_EventManager>
---@field LootManagerClass TSubclassOf<ANG_LootManager>
---@field BreakableManagerClass TSubclassOf<ANG_Breakable_Manager>
local ANG_GameState = {}

---@param MaxWaitDuration float
---@param MaxWaitDurationAfterFirstReady float
function ANG_GameState:StartReadyUpGate(MaxWaitDuration, MaxWaitDurationAfterFirstReady) end
---@param Handle FNG_ReadyUpGateHandle
---@param EndsIn float
function ANG_GameState:SetReadyUpGateEndsIn(Handle, EndsIn) end
---@param LevelDataStruct FNG_LevelLoadingData
function ANG_GameState:ServerLoadLevel(LevelDataStruct) end
---@param PreviousGameMode TSubclassOf<ANG_GameMode>
function ANG_GameState:OnRep_SelectedGameMode(PreviousGameMode) end
function ANG_GameState:OnRep_Domain() end
function ANG_GameState:OnRep_Difficulty() end
---@param PreviousLevel FNG_LevelLoadingData
function ANG_GameState:OnRep_CurrentLevel(PreviousLevel) end
---@param OldGate FNG_ReadyUpGate
function ANG_GameState:OnRep_CurrentGate(OldGate) end
function ANG_GameState:OnRep_Awareness() end
function ANG_GameState:MulticastLevelStarted() end
---@param NPC ANG_NonPlayable_Character
function ANG_GameState:MulticastHandleNPCDeath(NPC) end
---@param NPC ANG_NonPlayable_Character
function ANG_GameState:HandleNPCDeath(NPC) end
function ANG_GameState:GetNumPlayersAlive() end
---@param WorldContextObject UObject
function ANG_GameState:GetNumPlayers(WorldContextObject) end
---@param OutArray TArray<ANG_PlayerState>
function ANG_GameState:GetNGPlayerArray(OutArray) end


---@class ANG_GameplayAbilityTargetActor_NavTrace : AGameplayAbilityTargetActor_GroundTrace
---@field NavProjectionExtent FVector
local ANG_GameplayAbilityTargetActor_NavTrace = {}



---@class ANG_GameplayAbilityTargetActor_PingTrace : AGameplayAbilityTargetActor_Trace
---@field ForwardCollisionRadius float
---@field TopDownCollisionRadius float
---@field PingTraceProfile FCollisionProfileName
local ANG_GameplayAbilityTargetActor_PingTrace = {}



---@class ANG_GameplayAbilityWorldReticle : AGameplayAbilityWorldReticle
---@field TargetedActor AActor
local ANG_GameplayAbilityWorldReticle = {}



---@class ANG_Hub_GameMode : ANG_GameMode
---@field ReviveDelay float
local ANG_Hub_GameMode = {}



---@class ANG_Hub_GameState : ANG_GameState
---@field IsPostRun boolean
---@field Victory boolean
---@field OnSelectedMapIndexChanged FNG_Hub_GameStateOnSelectedMapIndexChanged
---@field SelectedIndex int32
local ANG_Hub_GameState = {}

---@param InSelectedIndex int32
function ANG_Hub_GameState:SetSelectedMapIndex(InSelectedIndex) end
function ANG_Hub_GameState:OnRep_SelectedMapIndex() end


---@class ANG_LevelScriptActor : ALevelScriptActor
local ANG_LevelScriptActor = {}

---@param CurrentLevel FNG_LevelLoadingData
function ANG_LevelScriptActor:OnLevelPreUnLoad(CurrentLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function ANG_LevelScriptActor:OnLevelPostLoad(CurrentLevel) end


---@class ANG_Level_Startup : ALevelScriptActor
local ANG_Level_Startup = {}

---@param Save UNG_SaveFormat_Base
function ANG_Level_Startup:HandleProgressionLoaded(Save) end
---@param LocalUserNum int32
---@param bWasSuccessful boolean
---@param UserId FString
---@param Error FString
function ANG_Level_Startup:HandleLoginComplete(LocalUserNum, bWasSuccessful, UserId, Error) end


---@class ANG_LootItem : AActor
---@field ItemAsset UNG_ItemAsset
---@field ItemLevel int32
local ANG_LootItem = {}



---@class ANG_LootManager : AActor
---@field LootItemClass TSubclassOf<ANG_LootItem>
---@field LootList TArray<ANG_LootItem>
local ANG_LootManager = {}

---@param ItemAsset UNG_ItemAsset
---@param SpawnTransform FTransform
---@param ItemLevel int32
function ANG_LootManager:SpawnLoot(ItemAsset, SpawnTransform, ItemLevel) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ANG_LootManager:HandleLevelPreLoad(CurrentLevel, NextLevel) end
---@param Source AActor
function ANG_LootManager:GetLootSpawnTransform(Source) end
---@param WorldContextObject UObject
function ANG_LootManager:GetLootManager(WorldContextObject) end


---@class ANG_MapCheck_MeshValidator : AActor
local ANG_MapCheck_MeshValidator = {}


---@class ANG_NavigationInvokerActor : AActor
---@field NavInvokerComponent UNavigationInvokerComponent
local ANG_NavigationInvokerActor = {}



---@class ANG_NonPlayable_Character : ANG_Character
---@field AggroMap TMap<AActor, FNG_AggroScoreData>
---@field bAutoInit boolean
---@field bForceAnimationBlueprint boolean
---@field bHasAggroed boolean
---@field BaseClassAbilitySet UNG_AbilitySet
---@field DistinctAbilitySet UNG_AbilitySet
---@field AttributeComponent UNG_SharedAttributeComponent
---@field bClientShouldInitialize boolean
---@field Target AActor
---@field PatrolSpline ANG_Spline_Actor
---@field PatrolForward boolean
---@field PatrolBackAndForth boolean
---@field InitLocation FVector
---@field bIsInitialized boolean
---@field AbilitySystemComponent UNG_AbilitySystemComponent
---@field StateTreeComponent UNG_StateTreeComponent
---@field HealthBarWidgetComponent UNG_HealthBarComponent
---@field StunEndLength float
---@field bInCombat boolean
---@field BloodValue float
---@field ForcedItemDrop UNG_ItemAsset
---@field Lifetime float
---@field DeathDuration float
---@field StartingStats FEnemyData
---@field IdleAnimation UAnimationAsset
---@field RewardsOnDeath TArray<FNG_RewardDefinition>
---@field SpawnerComponent UNG_EnemySpawnerComponent
---@field NearbyEnemies TArray<AActor>
---@field NearbyFriendlies TArray<AActor>
---@field AggroRange float
---@field DeAggroRange float
---@field TargetRefreshedQueued boolean
---@field Phase int32
---@field StateTree FStateTreeReference
---@field DebugIdleStateTree FStateTreeReference
---@field MaterialOverride UMaterial
---@field PublicInstigator AActor
---@field OnDeathStartedDelegate FNG_NonPlayable_CharacterOnDeathStartedDelegate
---@field OnNPCAggroed FNG_NonPlayable_CharacterOnNPCAggroed
---@field OnNPCDeAggroed FNG_NonPlayable_CharacterOnNPCDeAggroed
---@field MoveToTarget AActor
---@field AvoidanceGroup int32
---@field SpawnStateTree UStateTree
---@field AnimLayer TSubclassOf<UAnimInstance>
---@field IgnoreActorRotationDuringHitReact boolean
---@field RagdollingComponent UNG_RagdollingComponent
---@field OutOfCombatMovementTickInterval float
---@field OutOfCombatAnimationTickInterval float
---@field ShouldCrowdSimulate boolean
---@field DeathMontageWeight float
---@field DeathRagdollImpulseWeight float
---@field IsMirrorSummon boolean
---@field UseSummonCollisionAndAvoidanceProfile boolean
local ANG_NonPlayable_Character = {}

---@param Enable boolean
function ANG_NonPlayable_Character:ToggleCrowdSimulation(Enable) end
---@param UseDeathPose boolean
function ANG_NonPlayable_Character:SuspendMesh(UseDeathPose) end
---@param NewTarget AActor
function ANG_NonPlayable_Character:SetTarget(NewTarget) end
---@param DistanceToEndOfPath float
function ANG_NonPlayable_Character:SetFixedBrakingDistance(DistanceToEndOfPath) end
---@param InCombat boolean
function ANG_NonPlayable_Character:ServerSetInCombat(InCombat) end
function ANG_NonPlayable_Character:ServerOnInitEnemy() end
function ANG_NonPlayable_Character:ServerInitEnemy() end
function ANG_NonPlayable_Character:RemoveAfterDeath() end
function ANG_NonPlayable_Character:OnRep_UseSummonCollisionAndAvoidanceProfile() end
function ANG_NonPlayable_Character:OnRep_Target() end
function ANG_NonPlayable_Character:OnRep_MaterialOverride() end
function ANG_NonPlayable_Character:OnRep_InCombat() end
function ANG_NonPlayable_Character:OnRep_ClientShouldInitialize() end
function ANG_NonPlayable_Character:OnDeathMontageBlendOut() end
---@param AnimClass TSubclassOf<UAnimInstance>
function ANG_NonPlayable_Character:LinkCharacterAnimLayer(AnimClass) end
function ANG_NonPlayable_Character:K2_OnRep_InCombat() end
---@param SkeletalMesh USkeletalMeshComponent
function ANG_NonPlayable_Character:K2_OnMeshSuspended(SkeletalMesh) end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function ANG_NonPlayable_Character:K2_OnDeathStarted(NPC, DeathState) end
---@param GameplayTag FGameplayTag
---@param Count int32
function ANG_NonPlayable_Character:HandleUntargetableTagChanged(GameplayTag, Count) end
---@param StateTreeRunStatus EStateTreeRunStatus
function ANG_NonPlayable_Character:HandleSpawnTreeRunStatusChange(StateTreeRunStatus) end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function ANG_NonPlayable_Character:HandleDeathStateChanged(OldState, NewState) end
function ANG_NonPlayable_Character:FinishSuspendMesh() end
function ANG_NonPlayable_Character:ClientInitEnemy() end
function ANG_NonPlayable_Character:ClearFixedBrakingDistance() end


---@class ANG_PlayerCameraManager : APlayerCameraManager
local ANG_PlayerCameraManager = {}

---@param ShakeClass TSubclassOf<UCameraShakeBase>
---@param ActiveCameraShakes TArray<FNG_ActiveCameraShakeInfo>
function ANG_PlayerCameraManager:GetActiveCameraShakesOfClass(ShakeClass, ActiveCameraShakes) end


---@class ANG_PlayerController : APlayerController
---@field OnDamageDealtEventDelegate FNG_PlayerControllerOnDamageDealtEventDelegate
---@field OnDamageReceivedEventDelegate FNG_PlayerControllerOnDamageReceivedEventDelegate
---@field FailedAbilityEnergyCostEventDelegate FNG_PlayerControllerFailedAbilityEnergyCostEventDelegate
---@field FailedAbilityCooldownEventDelegate FNG_PlayerControllerFailedAbilityCooldownEventDelegate
---@field FailedAbilityNumericEventDelegate FNG_PlayerControllerFailedAbilityNumericEventDelegate
---@field OnPlayerStateChanged FNG_PlayerControllerOnPlayerStateChanged
---@field OnShowAdvancedNumbersChanged FNG_PlayerControllerOnShowAdvancedNumbersChanged
---@field ShowAdvancedNumbers boolean
---@field OnDirectionalNavigate FNG_PlayerControllerOnDirectionalNavigate
---@field DrawLockOnDebug boolean
---@field LockOnTargetSnapSpeed float
---@field LockOnTargetMaxDistance float
---@field LockOnTargetNearHeightOffset float
---@field LockOnTargetFarHeightOffset float
---@field LockOnTargetHeightLerpDistance float
---@field DistanceToSearch float
---@field DistanceFromCameraToStartSearch float
---@field WidthToSearch float
---@field HeightToSearch float
---@field InputConfig UNG_InputConfig
---@field TargetLockedInputMapping UInputMappingContext
---@field TurnRateGamepad float
---@field AutoControlRotateSpeed float
---@field AutoControlRotateSpeedBoundingBoxLimit int32
---@field AutoControlRotateSpeedBoundingBoxSize int32
---@field AutoControlRotateSpeedBoundingSize float
---@field AutoControlRotateSpeedActiveScalar float
---@field AutoRotateInterpSpeed float
---@field PreviouslyPossessedPawn TWeakObjectPtr<APawn>
---@field DefaultControlRotation FRotator
---@field ForceFeedbackLight UForceFeedbackEffect
---@field ForceFeedbackMedium UForceFeedbackEffect
---@field ForceFeedbackHeavy UForceFeedbackEffect
---@field bShouldCameraTrackTarget boolean
---@field PlayerCharacter ANG_Player_Character
---@field OnTeamChangedDelegate FNG_PlayerControllerOnTeamChangedDelegate
---@field LastSeenPlayerState APlayerState
local ANG_PlayerController = {}

function ANG_PlayerController:StopAllForceFeedback() end
---@param NewTarget UNG_TargetComponent
function ANG_PlayerController:SetLockOnTarget(NewTarget) end
---@param Weapon FPrimaryAssetId
function ANG_PlayerController:SetDefaultWeapon(Weapon) end
---@param Mushroom FPrimaryAssetId
function ANG_PlayerController:SetDefaultMushroom(Mushroom) end
---@param Class FPrimaryAssetId
function ANG_PlayerController:SetDefaultClass(Class) end
---@param NewTarget UNG_TargetComponent
function ANG_PlayerController:ServerSetLockOnTarget(NewTarget) end
function ANG_PlayerController:ServerPlayerReady() end
function ANG_PlayerController:ServerAttemptUnstuck() end
function ANG_PlayerController:ResumeTrackingCameraMovement() end
---@param Strength EForceFeedbackStrength
function ANG_PlayerController:PlayForceFeedback(Strength) end
function ANG_PlayerController:PauseTrackingCameraMovement() end
---@param TeamAgent UObject
---@param OldTeam int32
---@param NewTeam int32
function ANG_PlayerController:OnPlayerStateChangedTeam(TeamAgent, OldTeam, NewTeam) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ANG_PlayerController:OnLevelPreLoad(CurrentLevel, NextLevel) end
function ANG_PlayerController:OnEndSpectate() end
function ANG_PlayerController:OnBeginSpectate() end
---@param OwningActor AActor
---@param IsTargetable boolean
function ANG_PlayerController:HandleOnTargetableUpdate(OwningActor, IsTargetable) end
function ANG_PlayerController:GetTarget() end
function ANG_PlayerController:GetNGPlayerState() end
function ANG_PlayerController:GetNGPlayerCharacter() end
function ANG_PlayerController:GetNGPlayerCameraManager() end
function ANG_PlayerController:GetNGHUD() end
function ANG_PlayerController:GetMovementInputVector2D() end
function ANG_PlayerController:GetGameState() end
---@param Targetables TArray<UNG_TargetComponent>
---@param Direction ETargetableDirection
function ANG_PlayerController:GetDirectionalTargetableEnemies(Targetables, Direction) end
function ANG_PlayerController:GetBestTargetableEnemy() end
---@param Direction FVector2D
function ANG_PlayerController:GetBestDirectionalTargetable(Direction) end
function ANG_PlayerController:Disconnect() end
function ANG_PlayerController:ClientPlayerReady() end
---@param DamageReceived FNG_DamageEvent
---@param SourceActor AActor
function ANG_PlayerController:Client_Cosmetic_RegisterDamageReceived(DamageReceived, SourceActor) end
---@param DamageDealt FNG_DamageEvent
---@param TargetCharacter ANG_Character
function ANG_PlayerController:Client_Cosmetic_RegisterDamageDealt(DamageDealt, TargetCharacter) end
function ANG_PlayerController:Client_Cosmetic_HealingReceived() end
---@param AbilityTag FGameplayTag
---@param Ability UNG_GameplayAbility
function ANG_PlayerController:BroadcastFailedAbilityNumeric(AbilityTag, Ability) end
function ANG_PlayerController:AttemptUnstuck() end


---@class ANG_PlayerState : APlayerState
---@field PlayerColor ENG_PlayerColor
---@field OnPlayerColorChanged FNG_PlayerStateOnPlayerColorChanged
---@field AbilitySet UNG_AbilitySet
---@field MulticastOnItemEquipped FNG_PlayerStateMulticastOnItemEquipped
---@field MulticastOnItemUnEquipped FNG_PlayerStateMulticastOnItemUnEquipped
---@field AbilitySystemComponent UNG_AbilitySystemComponent
---@field RunStats FNG_RunStats
---@field LevelUps int32
---@field LevelUpsChanged FNG_PlayerStateLevelUpsChanged
---@field MainAbilityMap TMap<FGameplayTag, UNG_GameplayAbility>
---@field DefaultClass UNG_ClassAsset
---@field DefaultWeapon UNG_TreeItemAsset
---@field DefaultMushroom UNG_ItemAsset
---@field ProgressionTagMap TMap<FGameplayTag, int32>
---@field DisconnectInfo FNG_DisconnectInfo
---@field FastArray_EquippedItems FNG_FastArray_InventoryItems
---@field ProgressionInitialized boolean
---@field OnProgressionInitializedChanged FNG_PlayerStateOnProgressionInitializedChanged
---@field OnProgressionChanged FNG_PlayerStateOnProgressionChanged
---@field PlayerAttributeSet UNG_PlayerAttributeSet
---@field SharedAttributeSet UNG_SharedAttributeSet
---@field OnTeamChangedDelegate FNG_PlayerStateOnTeamChangedDelegate
---@field MyTeamID FNG_TeamId
---@field GrantedAbilitySetHandles TArray<FNG_AbilitySet_GrantedHandles>
---@field Target UNG_TargetComponent
local ANG_PlayerState = {}

---@param Items TArray<UNG_ItemAsset>
---@param StacksToRemove int32
function ANG_PlayerState:UnEquipItems(Items, StacksToRemove) end
---@param ItemTag FGameplayTag
---@param StacksToRemove int32
---@param ExactMatch boolean
function ANG_PlayerState:UnEquipItemByTag(ItemTag, StacksToRemove, ExactMatch) end
---@param ItemAsset UNG_ItemAsset
---@param StacksToRemove int32
function ANG_PlayerState:UnEquipItem(ItemAsset, StacksToRemove) end
function ANG_PlayerState:UnEquipAllItems() end
---@param NewLevelUps int32
function ANG_PlayerState:SetLevelUps(NewLevelUps) end
---@param Actor AActor
---@param EventTag FGameplayTag
---@param Payload FGameplayEventData
function ANG_PlayerState:ServerSendGameplayEventToActor(Actor, EventTag, Payload) end
function ANG_PlayerState:ServerResetProgression() end
---@param WeaponHitData FGameplayAbilityTargetData_WeaponHit
function ANG_PlayerState:ServerReceiveWeaponHitData(WeaponHitData) end
---@param AbilityHit FNG_AbilityHit
function ANG_PlayerState:ServerReceiveAbilityHitData(AbilityHit) end
---@param ProgressionTags TArray<FGameplayTag>
---@param ProgressionCounts TArray<int32>
function ANG_PlayerState:ServerInitProgression(ProgressionTags, ProgressionCounts) end
---@param Rewards TArray<FNG_RewardDefinition>
---@param IgnoreConditions boolean
function ANG_PlayerState:ServerGiveReward(Rewards, IgnoreConditions) end
---@param NewProgressionTags TArray<FNG_AddProgressionInfo>
function ANG_PlayerState:ServerAddProgressionTags(NewProgressionTags) end
---@param NewProgressionTag FGameplayTag
---@param Count int32
---@param Limit int32
---@param WriteSave boolean
function ANG_PlayerState:ServerAddProgressionTag(NewProgressionTag, Count, Limit, WriteSave) end
---@param InPlayerColor ENG_PlayerColor
function ANG_PlayerState:Server_SetPlayerColor(InPlayerColor) end
---@param TargetActor AActor
function ANG_PlayerState:RemoveAllWeaponSwingCues(TargetActor) end
function ANG_PlayerState:PawnIsLocallyControlled() end
function ANG_PlayerState:OnRep_PlayerColor() end
---@param OldTeamID FNG_TeamId
function ANG_PlayerState:OnRep_MyTeamID(OldTeamID) end
---@param PreviousLevelUps int32
function ANG_PlayerState:OnRep_LevelUps(PreviousLevelUps) end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function ANG_PlayerState:OnDeathStateChanged(OldState, NewState) end
---@param Color ENG_PlayerColor
function ANG_PlayerState:NG_OnPlayerColorChanged__DelegateSignature(Color) end
---@param NewProgressionTags TArray<FNG_AddProgressionInfo>
function ANG_PlayerState:InternalServerAddProgressionTags(NewProgressionTags) end
---@param NewProgressionTags TArray<FNG_AddProgressionInfo>
function ANG_PlayerState:InternalClientAddProgressionTags(NewProgressionTags) end
---@param Blood int32
function ANG_PlayerState:GiveBlood(Blood) end
---@param OutGameplayCues TArray<FGameplayTag>
function ANG_PlayerState:GetWeaponSwingGameplayCues(OutGameplayCues) end
function ANG_PlayerState:GetTarget() end
function ANG_PlayerState:GetPendingUnlocks() end
function ANG_PlayerState:GetNGPlayerController() end
function ANG_PlayerState:GetNGPlayerCharacter() end
function ANG_PlayerState:GetNGHUD() end
function ANG_PlayerState:GetEquippedWeapon() end
function ANG_PlayerState:GetEquippedUtility() end
---@param RequireTags FGameplayTagContainer
---@param IgnoreTags FGameplayTagContainer
function ANG_PlayerState:GetEquippedItems(RequireTags, IgnoreTags) end
---@param ItemTag FGameplayTag
---@param HaveItem boolean
function ANG_PlayerState:GetEquippedItemLevelFromTag(ItemTag, HaveItem) end
---@param Item UNG_ItemAsset
---@param HaveItem boolean
function ANG_PlayerState:GetEquippedItemLevel(Item, HaveItem) end
function ANG_PlayerState:GetEquippedClass() end
---@param ItemAsset UNG_ItemAsset
---@param Level int32
---@param OverrideLevel boolean
function ANG_PlayerState:EquipItem(ItemAsset, Level, OverrideLevel) end
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ANG_PlayerState:EquipDefaultCalling(ItemAsset, Level) end
---@param AbilityHit FNG_AbilityHit
function ANG_PlayerState:ClientSendAbilityHit(AbilityHit) end
function ANG_PlayerState:ClientResetProgression() end
---@param Rewards FNG_Rewards
function ANG_PlayerState:ClientReceiveReward(Rewards) end
---@param Level int32
---@param Domain ENG_Domain
function ANG_PlayerState:Client_RegisterAwarenessAchieved(Level, Domain) end
function ANG_PlayerState:ClearPendingUnlocks() end
---@param NewLevelUps int32
function ANG_PlayerState:AddLevelUps(NewLevelUps) end
---@param Blood int32
function ANG_PlayerState:AddBloodFromEnemyDeath(Blood) end


---@class ANG_Player_Character : ANG_Character
---@field CameraArmComponent UNG_CameraArmComponent
---@field CameraComponent UCameraComponent
---@field AttributeComponent UNG_PlayerAttributeComponent
---@field LastInputLookAtRotation FRotator
---@field PreviouslyValidPosition FVector
---@field TimeBetweenNavProjection float
---@field WindComponent UNG_GlobalWindComponent
---@field OnBuffAdded FNG_Player_CharacterOnBuffAdded
---@field OnBuffRemoved FNG_Player_CharacterOnBuffRemoved
---@field PostProcessEffects TArray<FNG_PostProcessEffect>
---@field ShouldCorrectCameraPitch boolean
---@field CameraPitchAutoCorrectionSpeed float
---@field WeaponHitStopDuration float
---@field WeaponHitStopCurve UCurveFloat
---@field CameraRootComponent USceneComponent
---@field OnColorChanged FNG_Player_CharacterOnColorChanged
---@field EndAbilityLocationCorrectionDelay float
---@field EquippedTreeInstance UNG_TreeInstanceBase
---@field FluidDrivenLandscapeComps TArray<ULandscapeComponent>
---@field NinjaFluidTraceRadius float
---@field EnvironmentSimulationComponent UNG_EnvironmentSimulationComponent
---@field PostProcessComponent UPostProcessComponent
local ANG_Player_Character = {}

function ANG_Player_Character:StopIgnoringServerLocationCorrection() end
function ANG_Player_Character:StartWeaponHitStop() end
function ANG_Player_Character:StartIgnoringServerLocationCorrection() end
---@param PlayerColor ENG_PlayerColor
function ANG_Player_Character:SetPlayerColor(PlayerColor) end
function ANG_Player_Character:Revive() end
function ANG_Player_Character:Restore() end
---@param Effect FActiveGameplayEffect
function ANG_Player_Character:OnGameplayEffectRemoved(Effect) end
---@param ASC UAbilitySystemComponent
---@param EffectSpec FGameplayEffectSpec
---@param Handle FActiveGameplayEffectHandle
function ANG_Player_Character:OnDurationGameplayEffectGained(ASC, EffectSpec, Handle) end
---@param Hit FHitResult
function ANG_Player_Character:HandleOnLanded(Hit) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ANG_Player_Character:HandleLevelPreLoad(CurrentLevel, NextLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function ANG_Player_Character:HandleLevelPostLoad(CurrentLevel) end
---@param Tag FGameplayTag
---@param StackCount int32
function ANG_Player_Character:HandleGainedOrLostIsMoving(Tag, StackCount) end
---@param Tag FGameplayTag
---@param StackCount int32
function ANG_Player_Character:HandleGainedOrLostCannotBeHit(Tag, StackCount) end
---@param Tag FGameplayTag
---@param StackCount int32
function ANG_Player_Character:HandleGainedOrLostAbilityTypeActive(Tag, StackCount) end
---@param StatTag FGameplayTag
function ANG_Player_Character:GetStatFromTag(StatTag) end
function ANG_Player_Character:GetNGPlayerState() end
function ANG_Player_Character:GetNGPlayerController() end
function ANG_Player_Character:GetCurrentWeapons() end
---@param Player AActor
function ANG_Player_Character:GetCharacterFromPlayer(Player) end
---@param Target ANG_Character
---@param DamageEvent FNG_DamageEvent
function ANG_Player_Character:Cosmetic_Client_HandleHitDamageDealt(Target, DamageEvent) end
---@param SourceLocation FVector_NetQuantize
---@param FatigueReceived float
function ANG_Player_Character:Client_HandleFullFatigue(SourceLocation, FatigueReceived) end


---@class ANG_PooledFieldSystemActor : AFieldSystemActor
local ANG_PooledFieldSystemActor = {}

function ANG_PooledFieldSystemActor:ManuallyTrigger() end


---@class ANG_Portal : AActor
---@field GameplayTags FGameplayTagContainer
---@field IsEnabled boolean
local ANG_Portal = {}

---@param InIsEnabled boolean
function ANG_Portal:SetIsEnabled(InIsEnabled) end
---@param OldIsEnabled boolean
function ANG_Portal:OnRep_IsEnabled(OldIsEnabled) end
---@param NewIsEnabled boolean
function ANG_Portal:OnIsEnabledChanged(NewIsEnabled) end


---@class ANG_PortalSpawner : AActor
---@field AppearanceConditions TArray<UNG_PortalCondition>
---@field SpawnedPortals TArray<ANG_Portal>
---@field Portals TArray<FNG_PortalInfo>
local ANG_PortalSpawner = {}

function ANG_PortalSpawner:ForceShowPortals() end
function ANG_PortalSpawner:ForceHidePortals() end


---@class ANG_Projectile : AActor
---@field IgnoreOwnerNetworkRelevancy boolean
local ANG_Projectile = {}



---@class ANG_RevolvingStaircase : AActor
---@field InstancedStaticMeshComponent UInstancedStaticMeshComponent
---@field StepCubeScale FVector
---@field NumberOfSteps int32
---@field Radius float
---@field GoalZLocation float
---@field GoalRotation float
---@field TimeBetweenTicks float
---@field DelayPerStepStart float
---@field DelayBeforeGoingOut float
---@field DelayBeforeGoingIn float
---@field TravelTimePerStep float
---@field bIsEnabled boolean
local ANG_RevolvingStaircase = {}

---@param StepIndex int32
function ANG_RevolvingStaircase:StepCompleted(StepIndex) end
function ANG_RevolvingStaircase:MulticastStartGoingOut() end
function ANG_RevolvingStaircase:MulticastStartGoingIn() end
---@param InIsGoingOut boolean
---@param InTimeSinceStart float
function ANG_RevolvingStaircase:MulticastSetStartPosition(InIsGoingOut, InTimeSinceStart) end
function ANG_RevolvingStaircase:GoingOutCompleted() end
function ANG_RevolvingStaircase:GoingInCompleted() end


---@class ANG_Run_GameMode : ANG_GameMode
---@field QueuedSpecialLevels TArray<FName>
---@field LevelIndex int32
---@field HasTriggeredBlacksmithEvent boolean
---@field ExitRunTimerHandle FTimerHandle
---@field ExitDuration float
---@field AppliedAwareness TMap<UNG_AwarenessAsset, UNG_CorruptionCard>
---@field FromTutorial boolean
---@field Run_GameState ANG_Run_GameState
local ANG_Run_GameMode = {}

function ANG_Run_GameMode:LevelCompleted() end
---@param NPC ANG_NonPlayable_Character
function ANG_Run_GameMode:HandleNPCDeath(NPC) end
function ANG_Run_GameMode:HandleLevelHidden() end
---@param VictoryState ENG_VictoryState
function ANG_Run_GameMode:EndRun(VictoryState) end
function ANG_Run_GameMode:CheckIfReadyToStart() end


---@class ANG_Run_GameState : ANG_GameState
---@field IsLoadingLevel boolean
---@field OnRunInfoChanged FNG_Run_GameStateOnRunInfoChanged
---@field RunInfo FNG_RunInfo
---@field NiagaraChaosInterfaceActor ANiagaraActor
---@field NiagaraChaosInterfaceSystem UNiagaraSystem
local ANG_Run_GameState = {}

---@param OldRunInfo FNG_RunInfo
function ANG_Run_GameState:OnRep_OnRunInfoChanged(OldRunInfo) end
function ANG_Run_GameState:OnLevelShown() end
function ANG_Run_GameState:OnLevelHidden() end
---@param VictoryState ENG_VictoryState
function ANG_Run_GameState:Multicast_RunEnded(VictoryState) end
---@param OldRunInfo FNG_RunInfo
---@param NewRunInfo FNG_RunInfo
function ANG_Run_GameState:K2_HandleRunInfoChanged(OldRunInfo, NewRunInfo) end


---@class ANG_Spectator : ASpectatorPawn
local ANG_Spectator = {}

---@param CineCamera UCineCameraComponent
function ANG_Spectator:ToggleFilmGrain(CineCamera) end
function ANG_Spectator:TakeScreenshotSpectator() end
function ANG_Spectator:StartScreenshotSession() end
---@param BlurIntensity float
---@param CineCamera UCineCameraComponent
function ANG_Spectator:SetMotionBlur(BlurIntensity, CineCamera) end
---@param InIsHidden boolean
function ANG_Spectator:SetHideHUD(InIsHidden) end
---@param GrainIntensity float
---@param CineCamera UCineCameraComponent
function ANG_Spectator:SetFilmGrain(GrainIntensity, CineCamera) end
---@param Radius float
---@param CineCamera UCineCameraComponent
function ANG_Spectator:SetDoFRadius(Radius, CineCamera) end
---@param Distance float
---@param CineCamera UCineCameraComponent
function ANG_Spectator:SetDoFDistance(Distance, CineCamera) end


---@class ANG_Spline_Actor : AActor
---@field SplineComponent UNG_SplineComponent
local ANG_Spline_Actor = {}



---@class ANG_StaticEnemySpawn : AActor
---@field SceneRootComponent UNG_SceneComponent
---@field SpawnConditions TArray<UNG_Condition>
---@field Rewards TArray<FNG_RewardDefinition>
---@field AddedTags FGameplayTagContainer
---@field PlayerCountActivation int32
---@field SoftEnemyRef TSoftClassPtr<ANG_Enemy_Character>
---@field SpawnTags FGameplayTagContainer
---@field SpawnerComponent UNG_EnemySpawnerComponent
local ANG_StaticEnemySpawn = {}



---@class ANG_TreeWeaponActor : AActor
---@field SceneRootComponent USceneComponent
---@field Mesh USkeletalMeshComponent
local ANG_TreeWeaponActor = {}



---@class ANG_Tutorial_GameMode : ANG_GameMode
---@field FirstTime boolean
local ANG_Tutorial_GameMode = {}

function ANG_Tutorial_GameMode:ExitTutorial() end


---@class ANG_Tutorial_GameState : ANG_GameState
local ANG_Tutorial_GameState = {}


---@class ANG_VideoPlayer : AActor
---@field MediaURL FString
---@field VideoWidgetClass TSubclassOf<UNG_VideoPlayerWidget>
---@field VideoPlayerWidget UNG_VideoPlayerWidget
---@field ReadyUpGate FNG_ReadyUpGateHandle
---@field VideoAborted boolean
---@field Player TWeakObjectPtr<ULocalPlayer>
---@field WidgetLayer FGameplayTag
local ANG_VideoPlayer = {}

---@param InPlayer ULocalPlayer
---@param InWidgetLayer FGameplayTag
---@param InReadyUpGate FNG_ReadyUpGateHandle
function ANG_VideoPlayer:StartVideo(InPlayer, InWidgetLayer, InReadyUpGate) end
function ANG_VideoPlayer:OnRep_Aborted() end
function ANG_VideoPlayer:K2_OnVideoStarted() end
function ANG_VideoPlayer:K2_OnVideoCompleted() end
function ANG_VideoPlayer:HandleVideoReachedEnd() end
function ANG_VideoPlayer:HandleVideoPlaybackSuspended() end
---@param OpenedUrl FString
function ANG_VideoPlayer:HandleVideoOpened(OpenedUrl) end
function ANG_VideoPlayer:HandleVideoClosed() end
---@param Gate FNG_ReadyUpGateHandle
function ANG_VideoPlayer:HandleGateFinished(Gate) end
function ANG_VideoPlayer:DeInitialize() end


---@class FActorOwnedGameplayTagMatchConditionInstanceData
---@field TagContainer FGameplayTagContainer
local FActorOwnedGameplayTagMatchConditionInstanceData = {}



---@class FBlueprintJoinSessionResult
local FBlueprintJoinSessionResult = {}


---@class FBlueprintLoginStatus
local FBlueprintLoginStatus = {}


---@class FBreakable : FFastArraySerializerItem
---@field OwnerActor ANG_Breakable
---@field BreakLocation FVector_NetQuantize
---@field BreakAngularVelocity FVector_NetQuantize
---@field IsBroken boolean
local FBreakable = {}



---@class FBreakableContainer : FFastArraySerializer
---@field Items TArray<FBreakable>
local FBreakableContainer = {}



---@class FCapsuleData
---@field SocketName FName
---@field RelativeTransform FTransform
---@field Radius float
---@field HalfHeight float
local FCapsuleData = {}



---@class FDamageNumber
local FDamageNumber = {}


---@class FEnemyData : FTableRowBase
---@field MaxHealth float
---@field MaxEnergy float
---@field EnergyRegen float
---@field MaxFatigue float
---@field FatigueRegen float
---@field FatigueArmorGainedWhenFocused float
---@field BaseFatigueDamage float
---@field MovementSpeed float
---@field Blood float
---@field HitReactChargesList TArray<int32>
---@field SoftClassRef TSoftClassPtr<ANG_NonPlayable_Character>
---@field TeamID ENG_TeamId
---@field TagContainer FGameplayTagContainer
---@field BasePhysicalDamage float
---@field BaseBlightDamage float
---@field BaseSoulDamage float
---@field BaseSanguineDamage float
---@field BaseFireDamage float
---@field BaseLightningDamage float
---@field PhysicalResistance float
---@field BlightResistance float
---@field SoulResistance float
---@field SanguineResistance float
---@field FireResistance float
---@field LightningResistance float
---@field ScalingOverride FNG_CharacterScaling
local FEnemyData = {}



---@class FEnemySpawnData
---@field Enemy ANG_NonPlayable_Character
local FEnemySpawnData = {}



---@class FEventData : FTableRowBase
---@field SoftClassRef TSoftClassPtr<AActor>
---@field LevelNameRef FName
---@field TagRequirements FNG_EventDataTagRequirements
---@field Weight float
local FEventData = {}



---@class FGameplayAbilityTargetData_WeaponHit : FGameplayAbilityTargetData
---@field HitResult FHitResult
---@field InitialHit boolean
---@field bHitReplaced boolean
local FGameplayAbilityTargetData_WeaponHit = {}



---@class FGetActorInfoInstanceData
---@field Actor ANG_NonPlayable_Character
---@field Health float
---@field HealthNormalized float
---@field Fatigue float
---@field FatigueNormalized float
---@field Energy float
---@field EnergyNormalized float
---@field TickTime float
---@field Owner AActor
---@field Instigator APawn
local FGetActorInfoInstanceData = {}



---@class FGetTargetInfoInstanceData
---@field Actor ANG_NonPlayable_Character
---@field Target AActor
---@field bTargetIsInLineOfSight boolean
---@field TargetTags FGameplayTagContainer
---@field DistanceToTarget float
---@field LocalDirectionAngleToTarget float
---@field LocalTargetHeadingDirection float
---@field NearbyEnemies TArray<AActor>
---@field NearbyFriendlies TArray<AActor>
---@field TargetAcquisitionInterval float
---@field InfoUpdateInterval float
local FGetTargetInfoInstanceData = {}



---@class FNG_AIDynamicParam
---@field ParamName FName
---@field ParamType EAIParamType
---@field Value float
local FNG_AIDynamicParam = {}



---@class FNG_AbilityDamageEvent
---@field TargetData FGameplayAbilityTargetDataHandle
---@field AbilityCDO TWeakObjectPtr<UGameplayAbility>
---@field Instigator TWeakObjectPtr<AActor>
---@field BaseDamageMultiplier float
---@field BaseFatigueDamageMultiplier float
---@field FatigueDamage float
---@field PhysicalDamage float
---@field BlightDamage float
---@field SoulDamage float
---@field SanguineDamage float
---@field FireDamage float
---@field LightningDamage float
---@field AbilityType ENG_AbilityType
---@field DamageModifierTags FGameplayTagContainer
---@field TargetBitmask uint8
---@field RegisterAsHit boolean
---@field HostileTargets boolean
---@field FriendlyTargets boolean
---@field NeutralTargets boolean
---@field SelfFilter ETargetDataFilterSelf::Type
---@field AbilityLevel int32
---@field InternalAbilityLevel uint8
local FNG_AbilityDamageEvent = {}



---@class FNG_AbilityHit
---@field TargetData FGameplayAbilityTargetDataHandle
---@field AbilityCDO TWeakObjectPtr<UGameplayAbility>
---@field Instigator TWeakObjectPtr<AActor>
---@field OptionalFloat0 float
---@field OptionalFloat1 float
local FNG_AbilityHit = {}



---@class FNG_AbilitySet_AttributeSet
---@field AttributeSet TSubclassOf<UAttributeSet>
local FNG_AbilitySet_AttributeSet = {}



---@class FNG_AbilitySet_GameplayAbility
---@field Ability TSubclassOf<UNG_GameplayAbility>
---@field InputTag FGameplayTag
local FNG_AbilitySet_GameplayAbility = {}



---@class FNG_AbilitySet_GameplayEffect
---@field GameplayEffect TSubclassOf<UGameplayEffect>
---@field EffectLevel float
local FNG_AbilitySet_GameplayEffect = {}



---@class FNG_AbilitySet_GrantedHandles
---@field AbilitySpecHandles TArray<FGameplayAbilitySpecHandle>
---@field GameplayEffectHandles TArray<FActiveGameplayEffectHandle>
---@field GrantedAttributeSets TArray<UAttributeSet>
local FNG_AbilitySet_GrantedHandles = {}



---@class FNG_ActiveCameraShakeInfo
---@field ShakeInstance UCameraShakeBase
local FNG_ActiveCameraShakeInfo = {}



---@class FNG_ActorOwnedGameplayTagMatchCondition : FStateTreeConditionCommonBase
---@field MatchType EGameplayContainerMatchType
---@field bInvert boolean
local FNG_ActorOwnedGameplayTagMatchCondition = {}



---@class FNG_AddCooldownInstanceData
---@field Actor ANG_NonPlayable_Character
---@field Duration float
---@field CooldownTag FGameplayTag
---@field ReportCompleted boolean
local FNG_AddCooldownInstanceData = {}



---@class FNG_AddProgressionInfo
---@field Tag FGameplayTag
---@field Count int32
---@field Limit int32
---@field WriteSave boolean
local FNG_AddProgressionInfo = {}



---@class FNG_AggroScoreData
---@field Distance float
---@field Damage float
---@field Swap float
---@field Dynamic float
---@field LastLoSAt double
---@field IsValidTarget boolean
---@field CurrentScore float
local FNG_AggroScoreData = {}



---@class FNG_AggroStruct
---@field Set TSet<TWeakObjectPtr<ANG_NonPlayable_Character>>
local FNG_AggroStruct = {}



---@class FNG_AvailableBlessings
---@field Blessings TArray<FPrimaryAssetId>
---@field StrongerCursesBlessings TArray<FPrimaryAssetId>
---@field Enabled boolean
local FNG_AvailableBlessings = {}



---@class FNG_ChallengeRoomData : FTableRowBase
---@field LevelSoftRef TSoftObjectPtr<UWorld>
---@field Size ENG_ChallengeRoomSize
---@field OptionalLogic TSoftClassPtr<AActor>
---@field Weight float
local FNG_ChallengeRoomData = {}



---@class FNG_CharacterGroundInfo
---@field GroundHitResult FHitResult
---@field GroundDistance float
local FNG_CharacterGroundInfo = {}



---@class FNG_CharacterScaling
---@field MaxHealth TSoftObjectPtr<UCurveFloat>
---@field MaxFatigue TSoftObjectPtr<UCurveFloat>
---@field FatigueArmorGained TSoftObjectPtr<UCurveFloat>
---@field Damage TSoftObjectPtr<UCurveFloat>
---@field MovementSpeed TSoftObjectPtr<UCurveFloat>
local FNG_CharacterScaling = {}



---@class FNG_CheckLineOfSightInstanceData
---@field Source AActor
---@field Target AActor
---@field Interval float
local FNG_CheckLineOfSightInstanceData = {}



---@class FNG_ConfirmationDialogAction
---@field Result ENG_DialogResult
---@field OptionalDisplayText FText
local FNG_ConfirmationDialogAction = {}



---@class FNG_CurseConditions
---@field MinNumPlayers int32
---@field MaxNumPlayers int32
---@field MinLevelIndex int32
---@field MaxLevelIndex int32
---@field RequiredProgressionTag FGameplayTag
---@field LevelRequireTags FGameplayTagContainer
---@field LevelIgnoreTags FGameplayTagContainer
local FNG_CurseConditions = {}



---@class FNG_DamageEvent
---@field DamageTags FGameplayTagContainer
---@field DamageMap TMap<FGameplayTag, float>
---@field IsHit boolean
---@field Location FVector
---@field Normal FVector
---@field RepLocation FVector_NetQuantize10
---@field RepNormal FVector_NetQuantizeNormal
local FNG_DamageEvent = {}



---@class FNG_DamageExecutionOutput
local FNG_DamageExecutionOutput = {}


---@class FNG_DeathStateStruct
---@field DeathState ENG_DeathState
---@field DeathImpulse FVector_NetQuantize
---@field MeshDeathState ENG_MeshDeathState
local FNG_DeathStateStruct = {}



---@class FNG_DelegateHandleStruct
local FNG_DelegateHandleStruct = {}


---@class FNG_DisconnectInfo
---@field PawnLocation FVector
---@field PawnRotator FRotator
---@field UsePawnTransform boolean
---@field IsReconnecting boolean
local FNG_DisconnectInfo = {}



---@class FNG_EquippedItemHandles
local FNG_EquippedItemHandles = {}


---@class FNG_EventDataTagRequirements
---@field Run FGameplayTagContainer
---@field PlayerOwned FGameplayTagContainer
---@field RequireAllPlayersHaveOwnedTags boolean
---@field PlayerProgression FGameplayTagContainer
---@field RequireAllPlayersHaveProgression boolean
local FNG_EventDataTagRequirements = {}



---@class FNG_FGameplayTargetTeamFilter : FGameplayTargetDataFilter
---@field TeamFilter TArray<ETeamAttitude::Type>
local FNG_FGameplayTargetTeamFilter = {}



---@class FNG_FastArray_InventoryItems : FFastArraySerializer
---@field Items TArray<FNG_InventoryItem>
---@field Owner ANG_PlayerState
local FNG_FastArray_InventoryItems = {}



---@class FNG_GameplayEffectContainer
---@field TargetGameplayEffectClasses TArray<TSubclassOf<UGameplayEffect>>
local FNG_GameplayEffectContainer = {}



---@class FNG_GameplayEffectContext : FGameplayEffectContext
---@field TargetData FGameplayAbilityTargetDataHandle
---@field PhysicalDamage float
---@field BlightDamage float
---@field SoulDamage float
---@field SanguineDamage float
---@field FireDamage float
---@field LightningDamage float
---@field FatigueDamage float
---@field Healing float
---@field IsAbilityHit boolean
---@field bIsCrit boolean
---@field CritMultiplier float
---@field CritDamage float
---@field TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
---@field CalculatedDamageOutputs TMap<FGameplayTag, float>
---@field CalculatedDamageOutputsWithoutCrit TMap<FGameplayTag, float>
---@field CalculatedSourceTags FGameplayTagContainer
local FNG_GameplayEffectContext = {}



---@class FNG_GetSummonInfoInstanceData
---@field Actor ANG_NonPlayable_Character
---@field Instigator ANG_Character
---@field DistanceToInstigator float
---@field InstigatorIsAlive boolean
---@field TickTime float
local FNG_GetSummonInfoInstanceData = {}



---@class FNG_HasIncapacitatedTagsData
---@field Actor ANG_NonPlayable_Character
local FNG_HasIncapacitatedTagsData = {}



---@class FNG_InitRunInfo
---@field LevelIndex int32
---@field Domain ENG_Domain
---@field Awareness int32
---@field LoadLastRun boolean
---@field IsStarting boolean
---@field FromTutorial boolean
local FNG_InitRunInfo = {}



---@class FNG_InputAction
---@field InputAction UInputAction
---@field InputTag FGameplayTag
local FNG_InputAction = {}



---@class FNG_InventoryItem : FFastArraySerializerItem
---@field ItemAsset UNG_ItemAsset
---@field Level int32
---@field EquippedHandles FNG_EquippedItemHandles
local FNG_InventoryItem = {}



---@class FNG_LevelDataStruct : FTableRowBase
---@field Title FText
---@field Description FText
---@field LevelSoftRef TSoftObjectPtr<UWorld>
---@field Type ENG_LevelType
---@field Domain ENG_Domain
---@field TagContainer FGameplayTagContainer
---@field PlayerTagContainer FGameplayTagContainer
---@field DomainIndex int32
---@field bIsFinalLevel boolean
---@field Weight float
---@field FluidSimPreset UDataTable
---@field WindData FNG_WindData
local FNG_LevelDataStruct = {}



---@class FNG_LevelLoadingData
---@field LevelName FName
---@field LevelData FNG_LevelDataStruct
---@field Curses TArray<UNG_CurseAsset>
---@field LevelNameOverride FString
---@field LevelIndex int32
---@field GameplayTags FGameplayTagContainer
---@field OptionsString FString
local FNG_LevelLoadingData = {}



---@class FNG_LoadingScreenTipItem
---@field Title FText
---@field Description FText
---@field LevelRequiredTags FGameplayTagContainer
---@field IsEnabled boolean
local FNG_LoadingScreenTipItem = {}



---@class FNG_LootData : FTableRowBase
---@field RequiredTags FGameplayTagContainer
---@field IgnoreTags FGameplayTagContainer
---@field Utility float
---@field Weed float
---@field Seed float
local FNG_LootData = {}



---@class FNG_MeshNotifyStateNiagaraEffect
---@field Effect UNiagaraSystem
---@field SpawnTime float
---@field Socket FName
---@field Offset FTransform
---@field SpawnedEffect TWeakObjectPtr<UNiagaraComponent>
local FNG_MeshNotifyStateNiagaraEffect = {}



---@class FNG_MessageListenerData
local FNG_MessageListenerData = {}


---@class FNG_MessageListenerHandle
---@field Subsystem TWeakObjectPtr<UNG_MessageSubsystem>
---@field Channel FGameplayTag
---@field ID int32
local FNG_MessageListenerHandle = {}



---@class FNG_MoveToEQSLocationInstanceData
---@field Actor ANG_NonPlayable_Character
---@field QueryTemplate UEnvQuery
---@field QueryConfig TArray<FAIDynamicParam>
---@field QueryInterval float
---@field StopMovementOnFinish boolean
---@field MovementSpeedOverride float
---@field MaxDuration float
---@field MaxDurationRandomDeviation float
---@field AcceptableRadius float
---@field FilterClass TSubclassOf<UNavigationQueryFilter>
---@field bAllowStrafe boolean
---@field bRequireNavigableEndLocation boolean
---@field bProjectGoalLocation boolean
---@field bReachTestIncludesAgentRadius boolean
---@field bRunForever boolean
---@field MoveToTask UNG_AITask_MoveTo
---@field FailureReason ENG_MoveToFailure
local FNG_MoveToEQSLocationInstanceData = {}



---@class FNG_MoveToTargetInstanceData
---@field Actor ANG_NonPlayable_Character
---@field TargetOverride AActor
---@field AcceptanceRadius float
---@field MovementSpeedOverride float
---@field MaxDuration float
---@field MaxDurationRandomDeviation float
---@field FocusDistance float
---@field UseLineOfSight boolean
---@field ExitOnReachingTarget boolean
---@field FailureReason ENG_MoveToFailure
---@field MovingTarget ANG_AI_MovingTarget
---@field MoveToTask UNG_AITask_MoveTo
local FNG_MoveToTargetInstanceData = {}



---@class FNG_MovementSpeedOverrides
---@field Speed float
---@field Weight float
local FNG_MovementSpeedOverrides = {}



---@class FNG_NinjaBoneTracingInfo
---@field BrushSize float
---@field DistanceFromFloorToTrace float
local FNG_NinjaBoneTracingInfo = {}



---@class FNG_PatrolInstanceData
---@field Actor ANG_NonPlayable_Character
---@field Speed float
local FNG_PatrolInstanceData = {}



---@class FNG_PlayerBloodPouch
---@field LevelName FName
---@field Location FVector
---@field Blood float
local FNG_PlayerBloodPouch = {}



---@class FNG_PlayerColorSetup
---@field Color ENG_PlayerColor
---@field Name FText
---@field Material UMaterialInterface
---@field LinearColor FLinearColor
local FNG_PlayerColorSetup = {}



---@class FNG_PlayerStats
---@field Strength int32
---@field Faith int32
---@field Intelligence int32
---@field Resilience int32
---@field Stamina int32
---@field Swiftness int32
---@field Finesse int32
---@field Luck int32
---@field EnergyRegen float
---@field CritChance float
---@field ProcChanceMultiplier float
---@field PhysicalResistance float
---@field BlightResistance float
---@field SoulResistance float
---@field SanguineResistance float
---@field FireResistance float
---@field LightningResistance float
local FNG_PlayerStats = {}



---@class FNG_PortalInfo
---@field Class TSoftClassPtr<ANG_Portal>
---@field UseActorTransform boolean
---@field Transform FTransform
---@field GameplayTags FGameplayTagContainer
local FNG_PortalInfo = {}



---@class FNG_PostProcessEffect
---@field Duration float
---@field AlphaFunc EAlphaBlendOption
---@field AlphaCurve UCurveFloat
---@field Blur float
---@field Bloom float
---@field Chromatic_Intensity float
---@field Chromatic_StartOffset float
---@field VignetteTexture TSoftObjectPtr<UTexture2D>
---@field Blendable FWeightedBlendable
local FNG_PostProcessEffect = {}



---@class FNG_QuestEventData : FTableRowBase
---@field QuestTag FGameplayTag
---@field RequiredValue int32
---@field EventName FDataTableRowHandle
---@field EligibleDomains TArray<ENG_Domain>
---@field MinLevelIndex int32
---@field MaxLevelIndex int32
---@field bTriggerOnMissingProgressionTag boolean
---@field ProgressionTagToCheck FGameplayTag
---@field Weight float
local FNG_QuestEventData = {}



---@class FNG_QuestPart
---@field KeyTag FGameplayTag
---@field Description FText
---@field OptionalQuestLogic TSoftClassPtr<UNG_QuestLogic>
---@field TrackedInventoryItems FGameplayTagContainer
local FNG_QuestPart = {}



---@class FNG_RandomStateHistory
local FNG_RandomStateHistory = {}


---@class FNG_ReadyUpGate
---@field Handle FNG_ReadyUpGateHandle
---@field MaxWaitDuration double
---@field MaxWaitDurationAfterFirstReady double
---@field IsActive boolean
---@field EndsAt double
---@field ReadyPlayers TArray<FUniqueNetIdRepl>
local FNG_ReadyUpGate = {}



---@class FNG_ReadyUpGateHandle
---@field Handle int32
local FNG_ReadyUpGateHandle = {}



---@class FNG_ReplicatedGameplayEventData
---@field EventTag FGameplayTag
---@field Instigator AActor
---@field Target AActor
---@field OptionalObject UObject
---@field OptionalObject2 UObject
---@field EventMagnitude float
local FNG_ReplicatedGameplayEventData = {}



---@class FNG_ReplicatedStackCount
---@field Tag FGameplayTag
---@field Count int32
---@field Instigator UNG_AbilitySystemComponent
local FNG_ReplicatedStackCount = {}



---@class FNG_RewardData
---@field RewardClass TSubclassOf<UNG_Reward>
---@field Tags FGameplayTagContainer
---@field Text FText
---@field OrderedTextFormatArguments TArray<FText>
local FNG_RewardData = {}



---@class FNG_RewardDefinition
---@field Reward UNG_Reward
---@field Conditions TArray<UNG_RewardCondition>
---@field Tags FGameplayTagContainer
---@field Text FText
---@field OrderedTextFormatArguments TArray<FText>
local FNG_RewardDefinition = {}



---@class FNG_Rewards
---@field Rewards TArray<FNG_RewardData>
local FNG_Rewards = {}



---@class FNG_RewardsGained
---@field Player ANG_Player_Character
---@field RewardsGained TArray<int32>
local FNG_RewardsGained = {}



---@class FNG_RootViewportLayoutInfo
---@field LocalPlayer ULocalPlayer
---@field RootLayout UNG_PrimaryUILayout
---@field bAddedToViewport boolean
local FNG_RootViewportLayoutInfo = {}



---@class FNG_RunInfo
---@field RunState ENG_RunState
---@field VictoryState ENG_VictoryState
---@field Domain ENG_Domain
---@field Tags FGameplayTagContainer
---@field StartedAt double
---@field EndedAt double
---@field SavedAt double
---@field Gate FNG_ReadyUpGateHandle
local FNG_RunInfo = {}



---@class FNG_RunSave_PlayerInfo
---@field Name FString
---@field Stats FNG_RunStats
---@field HealingCooldowns int32
---@field Blood float
---@field TotalBlood float
---@field Health float
---@field LevelUps int32
---@field Items TArray<FNG_RunSave_PlayerItem>
local FNG_RunSave_PlayerInfo = {}



---@class FNG_RunSave_PlayerItem
---@field ItemAssetId FPrimaryAssetId
---@field Level int32
local FNG_RunSave_PlayerItem = {}



---@class FNG_RunStats
---@field MonstersKilled int32
---@field BloodGainedFromEnemies int32
---@field PlayerDeaths int32
---@field PhysicalDamageDealt float
---@field BlightDamageDealt float
---@field SoulDamageDealt float
---@field SanguineDamageDealt float
---@field FireDamageDealt float
---@field LightningDamageDealt float
---@field SummonDamageDealt float
---@field FatigueDamageDealt float
---@field BiggestDamageInstance float
---@field BiggestDamageInstanceWithOverkill float
---@field PhysicalDamageReceived float
---@field BlightDamageReceived float
---@field SoulDamageReceived float
---@field SanguineDamageReceived float
---@field FireDamageReceived float
---@field LightningDamageReceived float
---@field FatigueDamageReceived float
---@field OverkillDamageDealt float
---@field HealingApplied float
---@field OverHealingApplied float
---@field HealingReceived float
local FNG_RunStats = {}



---@class FNG_SelectRandomStateTaskInstanceData
---@field Actor ANG_NonPlayable_Character
---@field bPseudoRandom boolean
---@field HistoryLength int32
---@field PerPreviousActivationScalar float
---@field Weights TArray<float>
---@field WeightParams TArray<FNG_StateSelectParams>
---@field SelectedState int32
local FNG_SelectRandomStateTaskInstanceData = {}



---@class FNG_SelectRandomState_Task : FStateTreeTaskCommonBase
local FNG_SelectRandomState_Task = {}


---@class FNG_ShopItem
---@field Item UNG_ItemAsset
---@field Level int32
---@field Cost int32
local FNG_ShopItem = {}



---@class FNG_SpawnBucket : FTableRowBase
---@field EnemyWeightMap TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float>
local FNG_SpawnBucket = {}



---@class FNG_StateSelectParams
---@field Weight float
---@field MinPhase int32
---@field MaxPhase int32
---@field MinRange float
---@field MaxRange float
---@field LineOfSightCheck ENG_StateSelectVisibility
---@field DirectionForward float
---@field DirectionRange float
---@field CooldownTag FGameplayTag
local FNG_StateSelectParams = {}



---@class FNG_StateTreeCondition_HasIncapacitatedTags : FStateTreeConditionCommonBase
---@field IncapacitatedTags FGameplayTagContainer
---@field Invert boolean
local FNG_StateTreeCondition_HasIncapacitatedTags = {}



---@class FNG_StateTreeRunEQSQueryTask : FStateTreeTaskCommonBase
local FNG_StateTreeRunEQSQueryTask = {}


---@class FNG_StateTreeRunEQSQueryTaskInstanceData
---@field QueryTemplate UEnvQuery
---@field QueryConfig TArray<FNG_AIDynamicParam>
---@field RunMode EEnvQueryRunMode::Type
---@field bHasFinished boolean
---@field QueryLocations FStateTreeEQSQueryLocations
local FNG_StateTreeRunEQSQueryTaskInstanceData = {}



---@class FNG_StateTreeTask_AddCooldownTag : FStateTreeTaskCommonBase
local FNG_StateTreeTask_AddCooldownTag = {}


---@class FNG_StateTreeTask_CheckLineOfSight : FStateTreeTaskCommonBase
local FNG_StateTreeTask_CheckLineOfSight = {}


---@class FNG_StateTreeTask_MoveToEQSLocation : FStateTreeTaskCommonBase
local FNG_StateTreeTask_MoveToEQSLocation = {}


---@class FNG_StateTreeTask_MoveToTarget : FStateTreeTaskCommonBase
local FNG_StateTreeTask_MoveToTarget = {}


---@class FNG_StateTreeTask_TargetRefreshOnNextTick : FStateTreeTaskCommonBase
local FNG_StateTreeTask_TargetRefreshOnNextTick = {}


---@class FNG_StateTreeTask_Timer : FStateTreeTaskCommonBase
local FNG_StateTreeTask_Timer = {}


---@class FNG_StateTreeTask_WaitTilNotIncapacitated : FStateTreeTaskCommonBase
---@field IncapacitatedTags FGameplayTagContainer
---@field StopMovementOnEnter boolean
---@field Invert boolean
local FNG_StateTreeTask_WaitTilNotIncapacitated = {}



---@class FNG_StateTree_GetActorInfo : FStateTreeEvaluatorCommonBase
local FNG_StateTree_GetActorInfo = {}


---@class FNG_StateTree_GetSummonInfo : FStateTreeEvaluatorCommonBase
local FNG_StateTree_GetSummonInfo = {}


---@class FNG_StateTree_GetTargetInfo : FStateTreeEvaluatorCommonBase
---@field AggroRange float
---@field DeAggroRange float
---@field IgnoreTags FGameplayTagContainer
---@field LockTargetAbilityTags FGameplayTagContainer
---@field bRequireLineOfSight boolean
---@field StickyLoSDuration float
local FNG_StateTree_GetTargetInfo = {}



---@class FNG_StateTree_Patrol : FStateTreeTaskCommonBase
local FNG_StateTree_Patrol = {}


---@class FNG_TabDescriptor
---@field TabId FName
---@field TabText FText
---@field bHidden boolean
---@field TabButtonType TSubclassOf<UCommonButtonBase>
---@field CreatedTabContentWidget UWidget
local FNG_TabDescriptor = {}



---@class FNG_TargetRefreshInstanceData
---@field Actor ANG_NonPlayable_Character
---@field ReportCompleted boolean
local FNG_TargetRefreshInstanceData = {}



---@class FNG_TeamId
---@field TeamID ENG_TeamId
local FNG_TeamId = {}



---@class FNG_TimerInstanceData
---@field Duration float
---@field RandomDeviation float
---@field ReturnSuccess boolean
local FNG_TimerInstanceData = {}



---@class FNG_TreeActorToSpawn
---@field ActorToSpawn TSubclassOf<ANG_TreeWeaponActor>
---@field AttachSocket FName
---@field AttachTransform FTransform
local FNG_TreeActorToSpawn = {}



---@class FNG_WaitTilNotIncapacitatedData
---@field Actor ANG_NonPlayable_Character
local FNG_WaitTilNotIncapacitatedData = {}



---@class FNG_WeaponDamageScaling
---@field BaseValue float
---@field Scalars TMap<FGameplayTag, float>
---@field AttributeScalars TMap<FGameplayAttribute, float>
local FNG_WeaponDamageScaling = {}



---@class FNG_WeaponDamageStruct
---@field PhysicalScaling FNG_WeaponDamageScaling
---@field BlightScaling FNG_WeaponDamageScaling
---@field SoulScaling FNG_WeaponDamageScaling
---@field SanguineScaling FNG_WeaponDamageScaling
---@field FireScaling FNG_WeaponDamageScaling
---@field LightningScaling FNG_WeaponDamageScaling
---@field FatigueScaling FNG_WeaponDamageScaling
local FNG_WeaponDamageStruct = {}



---@class FNG_WindData
---@field Intensity float
---@field IntensityVariability1 float
---@field IntensityVariability1Interval float
---@field IntensityVariability2 float
---@field IntensityVariability2Interval float
---@field Direction FVector
---@field DirectionVariability float
---@field DirectionVariabilityInterval float
local FNG_WindData = {}



---@class FRootMotionSource_ForceAndRotation : FRootMotionSource
---@field Force FVector
---@field StrengthOverTime UCurveFloat
---@field TargetRotation FQuat
---@field RotationTimeMultiplier float
local FRootMotionSource_ForceAndRotation = {}



---@class FSpawnEnemyId
local FSpawnEnemyId = {}


---@class FSpawnEnemyParams
---@field Class TSoftClassPtr<ANG_NonPlayable_Character>
---@field FromSpawner UNG_EnemySpawnerComponent
---@field SpawnTransform FTransform
---@field bAutoInit boolean
---@field bStartInCombat boolean
---@field BloodValue float
---@field Lifetime float
---@field TeamID FNG_TeamId
---@field SpawnStateTree UStateTree
---@field MaterialOverride UMaterial
---@field Owner AActor
---@field Instigator APawn
---@field IdleAnimation UAnimationAsset
---@field Rewards TArray<FNG_RewardDefinition>
---@field bOverrideRewards boolean
---@field bOverrideIsMirrorSummon boolean
---@field IsMirrorSummon boolean
---@field Callback FSpawnEnemyParamsCallback
local FSpawnEnemyParams = {}



---@class FStateTreeEQSQueryLocations
---@field OutLocations TArray<FVector>
local FStateTreeEQSQueryLocations = {}



---@class ING_AbilitySystemInterface : IAbilitySystemInterface
local ING_AbilitySystemInterface = {}

---@param TeamID FNG_TeamId
function ING_AbilitySystemInterface:SetTeamId(TeamID) end
function ING_AbilitySystemInterface:GetTeamId() end
function ING_AbilitySystemInterface:GetDefaultAttitudeTowardsPlayers() end
---@param Other AActor
function ING_AbilitySystemInterface:GetAttitudeTowards(Other) end
function ING_AbilitySystemInterface:GetAbilitySystemComponent() end


---@class ING_DeathStateEventInterface : IInterface
local ING_DeathStateEventInterface = {}


---@class ING_Interactable_Actor : IInterface
local ING_Interactable_Actor = {}

---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ING_Interactable_Actor:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ING_Interactable_Actor:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:PostInteract(InteractingActor, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:InteractableCancelInteraction(InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ING_Interactable_Actor:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param InteractionComponent UPrimitiveComponent
function ING_Interactable_Actor:CancelInteraction(InteractionComponent) end


---@class ING_LoadingProcessInterface : IInterface
local ING_LoadingProcessInterface = {}

---@param OutReason FString
function ING_LoadingProcessInterface:ShouldShowLoadingScreen(OutReason) end


---@class ING_MappingContextInterface : IInterface
local ING_MappingContextInterface = {}

---@param MappingContext UInputMappingContext
---@param Options FModifyContextOptions
function ING_MappingContextInterface:RemoveMappingContext(MappingContext, Options) end
---@param MappingContext UInputMappingContext
---@param Priority int32
---@param Options FModifyContextOptions
function ING_MappingContextInterface:AddMappingContext(MappingContext, Priority, Options) end


---@class ING_PawnMovementInterface : IInterface
local ING_PawnMovementInterface = {}


---@class ING_ProgressionTagInterface : IInterface
local ING_ProgressionTagInterface = {}

---@param TagToCheck FGameplayTag
---@param Count int32
function ING_ProgressionTagInterface:HasMatchingProgressionTag(TagToCheck, Count) end
---@param TagContainer FGameplayTagContainer
---@param Count int32
function ING_ProgressionTagInterface:HasAnyMatchingProgressionTags(TagContainer, Count) end
---@param TagContainer FGameplayTagContainer
---@param Count int32
function ING_ProgressionTagInterface:HasAllMatchingProgressionTags(TagContainer, Count) end
---@param TagContainer FGameplayTagContainer
function ING_ProgressionTagInterface:GetOwnedProgressionTags(TagContainer) end
---@param TagToCheck FGameplayTag
---@param Count int32
function ING_ProgressionTagInterface:GetOwnedProgressionCount(TagToCheck, Count) end


---@class UNG_AIFunctionLibrary : UBlueprintFunctionLibrary
local UNG_AIFunctionLibrary = {}

---@param QueryingPawn APawn
---@param Point FVector
function UNG_AIFunctionLibrary:IsSpawnPointNavSafe(QueryingPawn, Point) end
---@param Controller AAIController
---@param TargetActor AActor
function UNG_AIFunctionLibrary:GetRemainingPathLength(Controller, TargetActor) end


---@class UNG_AIMovementSubsystem : UGameInstanceSubsystem
---@field TargetPool TArray<ANG_AI_MovingTarget>
local UNG_AIMovementSubsystem = {}

---@param Target ANG_AI_MovingTarget
function UNG_AIMovementSubsystem:ReturnMovingTarget(Target) end
---@param OldWorld UWorld
---@param NewWorld UWorld
function UNG_AIMovementSubsystem:OnWorldChanged(OldWorld, NewWorld) end
---@param Owner AActor
---@param EndPlayReason EEndPlayReason::Type
function UNG_AIMovementSubsystem:OnTargetOwnerDestroyed(Owner, EndPlayReason) end
---@param Owner AActor
function UNG_AIMovementSubsystem:GetMovingTarget(Owner) end


---@class UNG_AITask_MoveTo : UAITask
---@field OnRequestFailed FNG_AITask_MoveToOnRequestFailed
---@field OnMoveFinished FNG_AITask_MoveToOnMoveFinished
---@field MoveRequest FAIMoveRequest
local UNG_AITask_MoveTo = {}

---@param Controller AAIController
---@param GoalLocation FVector
---@param GoalActor AActor
---@param AcceptanceRadius float
---@param StopOnOverlap EAIOptionFlag::Type
---@param AcceptPartialPath EAIOptionFlag::Type
---@param bUsePathfinding boolean
---@param bLockAILogic boolean
---@param bUseContinuousGoalTracking boolean
---@param CanStrafe boolean
---@param ProjectGoalOnNavigation EAIOptionFlag::Type
---@param RequireNavigableEndLocation EAIOptionFlag::Type
function UNG_AITask_MoveTo:NG_AIMoveTo(Controller, GoalLocation, GoalActor, AcceptanceRadius, StopOnOverlap, AcceptPartialPath, bUsePathfinding, bLockAILogic, bUseContinuousGoalTracking, CanStrafe, ProjectGoalOnNavigation, RequireNavigableEndLocation) end
function UNG_AITask_MoveTo:GetMoveResult() end


---@class UNG_AITask_RunEQS : UAITask
---@field OnEQSFinished FNG_AITask_RunEQSOnEQSFinished
local UNG_AITask_RunEQS = {}

---@param Controller AAIController
---@param QueryTemplate UEnvQuery
---@param RunMode EEnvQueryRunMode::Type
function UNG_AITask_RunEQS:RunEQS(Controller, QueryTemplate, RunMode) end


---@class UNG_AbilityAsync_WaitReplicatedGameplayEvent : UAbilityAsync
---@field EventReceived FNG_AbilityAsync_WaitReplicatedGameplayEventEventReceived
local UNG_AbilityAsync_WaitReplicatedGameplayEvent = {}

---@param TargetActor AActor
---@param EventTag FGameplayTag
---@param OnlyTriggerOnce boolean
function UNG_AbilityAsync_WaitReplicatedGameplayEvent:WaitReplicatedGameplayEventToActor(TargetActor, EventTag, OnlyTriggerOnce) end
---@param Payload FNG_ReplicatedGameplayEventData
function UNG_AbilityAsync_WaitReplicatedGameplayEvent:NG_ReplicatedGameplayEventReceivedDelegate__DelegateSignature(Payload) end


---@class UNG_AbilityCost : UObject
---@field bOnlyApplyCostOnHit boolean
local UNG_AbilityCost = {}



---@class UNG_AbilityHitEventData : UObject
---@field DamageEvent FNG_DamageEvent
local UNG_AbilityHitEventData = {}



---@class UNG_AbilityItemWidget : UCommonUserWidget
---@field CooldownText UCommonTextBlock
---@field CurrentChargesText UCommonTextBlock
---@field AbilityTag FGameplayTag
---@field MaxCharges int32
---@field CurrentCharges int32
---@field NormalizedCooldown float
---@field CooldownRemaining float
---@field FullCooldown float
---@field ShowCooldown boolean
---@field AbilityInstance UNG_GameplayAbility
local UNG_AbilityItemWidget = {}

---@param InShowCooldown boolean
function UNG_AbilityItemWidget:UpdateShowCooldown(InShowCooldown) end
---@param eVisibility ESlateVisibility
function UNG_AbilityItemWidget:OnNumericVisibilityChanged(eVisibility) end
---@param Numeric int32
function UNG_AbilityItemWidget:OnNumericChanged(Numeric) end
function UNG_AbilityItemWidget:OnAbilityUpdated() end
function UNG_AbilityItemWidget:Init() end
---@param GameplayTag FGameplayTag
---@param Count int32
function UNG_AbilityItemWidget:HandleCooldownTagChanged(GameplayTag, Count) end
---@param Ability UNG_GameplayAbility
function UNG_AbilityItemWidget:HandleAbilityChanged(Ability) end


---@class UNG_AbilitySet : UPrimaryDataAsset
---@field GrantedGameplayAbilities TArray<FNG_AbilitySet_GameplayAbility>
---@field GrantedGameplayEffects TArray<FNG_AbilitySet_GameplayEffect>
---@field GrantedAttributes TArray<FNG_AbilitySet_AttributeSet>
local UNG_AbilitySet = {}

---@param ASC UNG_AbilitySystemComponent
---@param OutGrantedHandles FNG_AbilitySet_GrantedHandles
---@param SourceObject UObject
function UNG_AbilitySet:GiveToAbilitySystem(ASC, OutGrantedHandles, SourceObject) end


---@class UNG_AbilitySystemComponent : UAbilitySystemComponent
---@field OnDeathStateChangedDelegate FNG_AbilitySystemComponentOnDeathStateChangedDelegate
---@field AbilityQueueLength double
---@field ReplicatedEffectTagMap TArray<FNG_ReplicatedStackCount>
---@field DeathData FNG_DeathStateStruct
---@field SkeletalMeshComponent USkeletalMeshComponent
local UNG_AbilitySystemComponent = {}

---@param AbilityHandle FGameplayAbilitySpecHandle
---@param Event FGameplayEventData
function UNG_AbilitySystemComponent:TryManuallyTriggerAbilityWithEvent(AbilityHandle, Event) end
---@param ActiveHandle FActiveGameplayEffectHandle
---@param NewLevel int32
function UNG_AbilitySystemComponent:SetActiveGameplayEffectAndGrantedAbilityLevel(ActiveHandle, NewLevel) end
---@param DamageEvent FNG_AbilityDamageEvent
function UNG_AbilitySystemComponent:ServerApplyClientAuthorativeDamage(DamageEvent) end
---@param CooldownTag FGameplayTag
---@param NumToRemove int32
function UNG_AbilitySystemComponent:RemoveNumOfCooldowns(CooldownTag, NumToRemove) end
---@param GameplayCueTag FGameplayTag
---@param GameplayCueParameters FGameplayCueParameters
function UNG_AbilitySystemComponent:RemoveGameplayCueLocal(GameplayCueTag, GameplayCueParameters) end
---@param Tag FGameplayTag
---@param InstigatorASC UAbilitySystemComponent
---@param StacksToRemove int32
function UNG_AbilitySystemComponent:RemoveActiveEffectsFromInstigatorByTag(Tag, InstigatorASC, StacksToRemove) end
---@param Seconds float
function UNG_AbilitySystemComponent:ReduceAllActiveAbilityCooldownsBy(Seconds) end
---@param OldState FNG_DeathStateStruct
function UNG_AbilitySystemComponent:OnRep_DeathState(OldState) end
---@param Handle FGameplayAbilitySpecHandle
function UNG_AbilitySystemComponent:LevelUpAbility(Handle) end
---@param AbilitySpecHandle FGameplayAbilitySpecHandle
function UNG_AbilitySystemComponent:IsGameplayAbilityActive(AbilitySpecHandle) end
function UNG_AbilitySystemComponent:IsDeadOrDying() end
---@param EffectClass TSubclassOf<UGameplayEffect>
---@param Attribute FGameplayAttribute
---@param BackingAttribute FGameplayAttribute
---@param SourceTags FGameplayTagContainer
function UNG_AbilitySystemComponent:IsBackedByAttributeInEffect(EffectClass, Attribute, BackingAttribute, SourceTags) end
---@param EffectClass TSubclassOf<UGameplayEffect>
function UNG_AbilitySystemComponent:HasActiveGameplayEffectOfClass(EffectClass) end
function UNG_AbilitySystemComponent:GetWeaponDamageScaling() end
---@param EffectClass TSubclassOf<UGameplayEffect>
function UNG_AbilitySystemComponent:GetTotalStacksOfActiveGameplayEffect(EffectClass) end
---@param AbilityHandle FGameplayAbilitySpecHandle
function UNG_AbilitySystemComponent:GetSourceAbilitySystemComponentOfGrantedAbility(AbilityHandle) end
---@param ProcChance float
---@param SourceTags FGameplayTagContainer
---@param TargetTags FGameplayTagContainer
---@param CountForProcGameplayEvent boolean
function UNG_AbilitySystemComponent:GetProcChanceSuccesses(ProcChance, SourceTags, TargetTags, CountForProcGameplayEvent) end
---@param TagContainer FGameplayTagContainer
function UNG_AbilitySystemComponent:GetCurrentGameplayTags(TagContainer) end
---@param Class TSubclassOf<UGameplayAbility>
---@param Abilities TArray<FGameplayAbilitySpecHandle>
function UNG_AbilitySystemComponent:GetAllAbilitiesOfClass(Class, Abilities) end
---@param EffectClass TSubclassOf<UGameplayEffect>
---@param ActiveEffects TArray<FActiveGameplayEffectHandle>
function UNG_AbilitySystemComponent:GetActiveGameplayEffectsOfClass(EffectClass, ActiveEffects) end
---@param GameplayTagContainer FGameplayTagContainer
---@param ActiveAbilities TArray<UNG_GameplayAbility>
function UNG_AbilitySystemComponent:GetActiveAbilitiesWithTags(GameplayTagContainer, ActiveAbilities) end
---@param Ability UGameplayAbility
function UNG_AbilitySystemComponent:GetAbilitySpecHandleFromAbilityObject(Ability) end
---@param Ability TSubclassOf<UNG_GameplayAbility>
function UNG_AbilitySystemComponent:GetAbilitySpecHandleFromAbilityClass(Ability) end
---@param GameplayCueTag FGameplayTag
---@param GameplayCueParameters FGameplayCueParameters
function UNG_AbilitySystemComponent:ExecuteGameplayCueLocal(GameplayCueTag, GameplayCueParameters) end
---@param AttributeToEvaluate FGameplayAttribute
---@param AttributeThatHasChanged FGameplayAttribute
---@param Delta float
---@param RequiredModifierSourceTags FGameplayTagContainer
---@param EvaluateWithBase boolean
---@param CustomBase float
function UNG_AbilitySystemComponent:EvaluateAttributeWithAttributeDelta(AttributeToEvaluate, AttributeThatHasChanged, Delta, RequiredModifierSourceTags, EvaluateWithBase, CustomBase) end
---@param Payload FNG_ReplicatedGameplayEventData
function UNG_AbilitySystemComponent:ClientHandleReplicatedGameplayEvent(Payload) end
---@param WithTags FGameplayTagContainer
---@param WithoutTags FGameplayTagContainer
function UNG_AbilitySystemComponent:CancelAbilitiesWithTags(WithTags, WithoutTags) end
---@param SpecHandle FGameplayEffectSpecHandle
---@param TargetData FGameplayAbilityTargetDataHandle
function UNG_AbilitySystemComponent:BP_ApplyGameplayEffectSpecToTargetData(SpecHandle, TargetData) end
---@param DamageEvent FNG_AbilityDamageEvent
function UNG_AbilitySystemComponent:ApplyClientAuthorativeDamage(DamageEvent) end
---@param GameplayCueTag FGameplayTag
---@param GameplayCueParameters FGameplayCueParameters
function UNG_AbilitySystemComponent:AddGameplayCueLocal(GameplayCueTag, GameplayCueParameters) end
---@param InAbilityToActivate TSubclassOf<UGameplayAbility>
---@param SpecHandle FGameplayAbilitySpecHandle
---@param bAllowRemoteActivation boolean
function UNG_AbilitySystemComponent:ActivateAbilityByClass(InAbilityToActivate, SpecHandle, bAllowRemoteActivation) end
---@param GameplayTagContainer FGameplayTagContainer
---@param bAllowRemoteActivation boolean
---@param ActivatedSpecHandles TArray<FGameplayAbilitySpecHandle>
function UNG_AbilitySystemComponent:ActivateAbilitiesByTag(GameplayTagContainer, bAllowRemoteActivation, ActivatedSpecHandles) end


---@class UNG_AbilitySystemFunctionLibrary : UBlueprintFunctionLibrary
local UNG_AbilitySystemFunctionLibrary = {}

---@param Attribute FGameplayAttribute
---@param CaptureSource EGameplayEffectAttributeCaptureSource
function UNG_AbilitySystemFunctionLibrary:ValidateAttributeForTransientModifier(Attribute, CaptureSource) end
---@param ContextHandle FGameplayEffectContextHandle
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
function UNG_AbilitySystemFunctionLibrary:SetTransientExecutionModifiersOnContext(ContextHandle, TransientExecutionModifiers) end
---@param Actor AActor
---@param GameplayTag FGameplayTag
---@param NewCount int32
function UNG_AbilitySystemFunctionLibrary:SetLooseGameplayTagCount(Actor, GameplayTag, NewCount) end
---@param Actor AActor
---@param Payload FNG_ReplicatedGameplayEventData
function UNG_AbilitySystemFunctionLibrary:SendReplicatedGameplayEventToActor(Actor, Payload) end
---@param DamagePerTagMap TMap<FGameplayTag, float>
---@param ExcludeFatigue boolean
function UNG_AbilitySystemFunctionLibrary:GetTotalCalculatedDamage(DamagePerTagMap, ExcludeFatigue) end
---@param SpecHandle FGameplayEffectSpecHandle
---@param HasPeriod boolean
function UNG_AbilitySystemFunctionLibrary:GetPeriod(SpecHandle, HasPeriod) end
---@param Actor AActor
---@param IsValid boolean
function UNG_AbilitySystemFunctionLibrary:GetNGAbilitySystemComponent(Actor, IsValid) end
---@param ContextHandle FGameplayEffectContextHandle
function UNG_AbilitySystemFunctionLibrary:GetCalculatedDamageOutputsWithoutCrit(ContextHandle) end
---@param ContextHandle FGameplayEffectContextHandle
function UNG_AbilitySystemFunctionLibrary:GetCalculatedDamageOutputs(ContextHandle) end
---@param A FGameplayEffectContextHandle
---@param B FGameplayEffectContextHandle
function UNG_AbilitySystemFunctionLibrary:GameplayEffectContextsAreEqual(A, B) end
---@param GameplayTags FGameplayTagContainer
---@param TagRequirements FGameplayTagRequirements
function UNG_AbilitySystemFunctionLibrary:FilterByTagRequirements(GameplayTags, TagRequirements) end
---@param GameplayTags FGameplayTagContainer
---@param Query FGameplayTagQuery
function UNG_AbilitySystemFunctionLibrary:FilterByQuery(GameplayTags, Query) end
---@param Attribute FGameplayAttribute
---@param CaptureSource EGameplayEffectAttributeCaptureSource
---@param Snapshot boolean
---@param ModifierType EGameplayModOp::Type
---@param Value float
---@param SourceTags FGameplayTagRequirements
---@param TargetTags FGameplayTagRequirements
function UNG_AbilitySystemFunctionLibrary:CreateScalableFloatTransientModifier(Attribute, CaptureSource, Snapshot, ModifierType, Value, SourceTags, TargetTags) end
---@param ContextHandle FGameplayEffectContextHandle
---@param TransientExecutionModifier FGameplayEffectExecutionScopedModifierInfo
function UNG_AbilitySystemFunctionLibrary:AddTransientExecutionModifierToContext(ContextHandle, TransientExecutionModifier) end
---@param ContextHandle FGameplayEffectContextHandle
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
function UNG_AbilitySystemFunctionLibrary:AddTransientExecutionModifiersToContext(ContextHandle, TransientExecutionModifiers) end


---@class UNG_AbilitySystemGlobals : UAbilitySystemGlobals
local UNG_AbilitySystemGlobals = {}


---@class UNG_AbilityTask_ApplyForceAndRotationRootMotion : UAbilityTask_ApplyRootMotion_Base
---@field OnFinish FNG_AbilityTask_ApplyForceAndRotationRootMotionOnFinish
---@field WorldDirection FVector
---@field Strength float
---@field Duration float
---@field bIsAdditive boolean
---@field StrengthOverTime UCurveFloat
---@field bEnableGravity boolean
---@field RotationTimeMultiplier float
---@field RotateTowardsDirection boolean
local UNG_AbilityTask_ApplyForceAndRotationRootMotion = {}

---@param OwningAbility UGameplayAbility
---@param TaskInstanceName FName
---@param WorldDirection FVector
---@param Strength float
---@param Duration float
---@param bIsAdditive boolean
---@param StrengthOverTime UCurveFloat
---@param VelocityOnFinishMode ERootMotionFinishVelocityMode
---@param SetVelocityOnFinish FVector
---@param ClampVelocityOnFinish float
---@param bEnableGravity boolean
---@param RotationTimeMultiplier float
---@param RotateTowardsDirection boolean
function UNG_AbilityTask_ApplyForceAndRotationRootMotion:ApplyForceAndRotationRootMotion(OwningAbility, TaskInstanceName, WorldDirection, Strength, Duration, bIsAdditive, StrengthOverTime, VelocityOnFinishMode, SetVelocityOnFinish, ClampVelocityOnFinish, bEnableGravity, RotationTimeMultiplier, RotateTowardsDirection) end


---@class UNG_AbilityTask_RunEQSQuery : UAbilityTask
---@field OnQueryCompleted FNG_AbilityTask_RunEQSQueryOnQueryCompleted
---@field QueryTemplate UEnvQuery
local UNG_AbilityTask_RunEQSQuery = {}

---@param OwningAbility UGameplayAbility
---@param QueryTemplate UEnvQuery
---@param RunMode EEnvQueryRunMode::Type
function UNG_AbilityTask_RunEQSQuery:AbilityTask_RunEQSQuery(OwningAbility, QueryTemplate, RunMode) end


---@class UNG_AbilityTask_WaitActiveGameplayEffectAdded : UAbilityAsync
---@field OnAdded FNG_AbilityTask_WaitActiveGameplayEffectAddedOnAdded
local UNG_AbilityTask_WaitActiveGameplayEffectAdded = {}

---@param TargetActor AActor
---@param SourceFilter FGameplayTargetDataFilterHandle
---@param AssetTagRequirements FGameplayTagRequirements
---@param TriggerOnce boolean
function UNG_AbilityTask_WaitActiveGameplayEffectAdded:WaitActiveGameplayEffectAddedToActor(TargetActor, SourceFilter, AssetTagRequirements, TriggerOnce) end
---@param Source AActor
---@param SpecHandle FGameplayEffectSpecHandle
---@param ActiveHandle FActiveGameplayEffectHandle
function UNG_AbilityTask_WaitActiveGameplayEffectAdded:NG_OnActiveEffectAddedDelegate__DelegateSignature(Source, SpecHandle, ActiveHandle) end


---@class UNG_AbilityTask_WaitInputAction : UAbilityTask
---@field OnTrigger FNG_AbilityTask_WaitInputActionOnTrigger
---@field InputAction UInputAction
---@field bTriggerOnce boolean
---@field InputEvent ETriggerEvent
local UNG_AbilityTask_WaitInputAction = {}

function UNG_AbilityTask_WaitInputAction:RemoveInputBinding() end
function UNG_AbilityTask_WaitInputAction:OnTriggerCallback() end
---@param OwningAbility UGameplayAbility
---@param InInputAction UInputAction
---@param bInTriggerOnce boolean
---@param InInputEvent ETriggerEvent
function UNG_AbilityTask_WaitInputAction:AbilityTask_WaitInputAction(OwningAbility, InInputAction, bInTriggerOnce, InInputEvent) end


---@class UNG_AbilityTask_WaitReplicatedClientGameplayEvent : UAbilityTask
---@field EventReceived FNG_AbilityTask_WaitReplicatedClientGameplayEventEventReceived
---@field OptionalExternalTarget UNG_AbilitySystemComponent
local UNG_AbilityTask_WaitReplicatedClientGameplayEvent = {}

---@param OwningAbility UGameplayAbility
---@param EventTag FGameplayTag
---@param OptionalExternalTarget AActor
---@param OnlyTriggerOnce boolean
function UNG_AbilityTask_WaitReplicatedClientGameplayEvent:WaitReplicatedClientGameplayEvent(OwningAbility, EventTag, OptionalExternalTarget, OnlyTriggerOnce) end


---@class UNG_AbilityTask_WaitTargetData : UAbilityTask_WaitTargetData
local UNG_AbilityTask_WaitTargetData = {}

---@param OwningAbility UGameplayAbility
---@param TaskInstanceName FName
---@param ConfirmationType EGameplayTargetingConfirmation::Type
---@param InTargetActor AGameplayAbilityTargetActor
function UNG_AbilityTask_WaitTargetData:NG_WaitTargetDataUsingActor(OwningAbility, TaskInstanceName, ConfirmationType, InTargetActor) end
---@param OwningAbility UGameplayAbility
---@param TaskInstanceName FName
---@param ConfirmationType EGameplayTargetingConfirmation::Type
---@param Class TSubclassOf<AGameplayAbilityTargetActor>
function UNG_AbilityTask_WaitTargetData:NG_WaitTargetData(OwningAbility, TaskInstanceName, ConfirmationType, Class) end
---@param bEndTask boolean
function UNG_AbilityTask_WaitTargetData:ExternalConfirm(bEndTask) end
function UNG_AbilityTask_WaitTargetData:ExternalCancel() end


---@class UNG_AbilityUseEventData : UObject
---@field AbilityTags FGameplayTagContainer
---@field EnergyCost float
---@field IsCrit boolean
---@field TransientModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
local UNG_AbilityUseEventData = {}



---@class UNG_ActiveAbilityFatigueMultiplierEffect : UGameplayEffect
local UNG_ActiveAbilityFatigueMultiplierEffect = {}


---@class UNG_AnimGameplayEvent : UAnimNotify
local UNG_AnimGameplayEvent = {}


---@class UNG_AnimInstance : UAnimInstance
---@field OnFootstep FNG_AnimInstanceOnFootstep
---@field StunStartSequence UAnimSequence
---@field StunLoopSequence UAnimSequence
---@field StunEndSequence UAnimSequence
---@field YawDeltaSpeedLeanAngleScalar float
---@field AimOffsetReferenceBone FName
---@field AimOffsetActorLocationOffset FVector
---@field MontageSlotName FName
---@field AimOffsetTargetOverride AActor
---@field FootPlant_Left_Bone FName
---@field FootPlant_Right_Bone FName
---@field SuspendMesh boolean
---@field HitStop_Alpha float
---@field HitStop_RightHandPosition FVector
---@field HitStop_RightHandRotator FRotator
---@field HitStop_LeftHandPosition FVector
---@field HitStop_LeftHandRotator FRotator
---@field GameplayTagPropertyMap FGameplayTagBlueprintPropertyMap
---@field ShouldUseFullBodySlot boolean
---@field GroundDistance float
---@field Velocity FVector
---@field ActorLocation FVector
---@field ActorRotator FRotator
---@field YawDeltaSpeed float
---@field LeanAngle float
---@field ScaledGroundDistance float
---@field Velocity2D float
---@field ScaledVelocity2D float
---@field MoveDirection float
---@field AimOffset2D float
---@field AimOffsetYaw float
---@field AimOffsetPitch float
---@field GroundHitResult FHitResult
---@field WindForce FVector
---@field InCombat boolean
---@field MontageIsPlaying boolean
---@field Acceleration FVector
---@field NormalizedAcceleration float
---@field VelocityAcceleration FVector
---@field CharacterMovement UNG_CharacterMovementComponent
local UNG_AnimInstance = {}

function UNG_AnimInstance:GetRootMotionMode() end
function UNG_AnimInstance:AnimNotify_AN_FootPlant_Right() end
function UNG_AnimInstance:AnimNotify_AN_FootPlant_Left() end
function UNG_AnimInstance:AnimNotify_AN_FootPlant() end


---@class UNG_AnimInstance_EnvironmentalChar : UAnimInstance
---@field PlayCower boolean
---@field PlayInitToIdle boolean
---@field ReturnToInit boolean
---@field PlayIdleToInit boolean
---@field InitSequence UAnimSequenceBase
---@field InitToIdleSequence UAnimSequenceBase
---@field IdleSequence UAnimSequenceBase
---@field IdleToInitSequence UAnimSequenceBase
---@field CowerSequence UAnimSequenceBase
local UNG_AnimInstance_EnvironmentalChar = {}



---@class UNG_AnimNotify_WeaponSwingersCameraShake : UAnimNotify
---@field CameraShakeClass TSubclassOf<UCameraShakeBase>
local UNG_AnimNotify_WeaponSwingersCameraShake = {}



---@class UNG_AnimWeaponActiveState : UAnimNotifyState
local UNG_AnimWeaponActiveState = {}


---@class UNG_AnimationCancelState : UAnimNotifyState
local UNG_AnimationCancelState = {}


---@class UNG_AssetManager : UAssetManager
---@field Quests TArray<UNG_QuestAsset>
---@field CachedQuestLogicClasses TArray<TSubclassOf<UNG_QuestLogic>>
---@field InventoryItems TMap<FGameplayTag, UNG_InventoryItemAsset>
---@field Concepts TMap<FGameplayTag, UNG_Concept>
---@field AttributeAssets TArray<UNG_AttributeAsset>
---@field ItemMap TMap<FGameplayTag, UNG_ItemAsset>
---@field Items TArray<UNG_ItemAsset>
---@field Curses TArray<UNG_CurseAsset>
---@field Classes TArray<UNG_ClassAsset>
---@field Weapons TArray<UNG_TreeItemAsset>
---@field Mushrooms TArray<UNG_ItemAsset>
---@field AwarenessAssets TArray<UNG_AwarenessAsset>
---@field ItemCurveFloats TArray<UCurveFloat>
---@field ItemCurveTables TArray<UCurveTable>
---@field AI_MoveToTargetQueryTemplate UEnvQuery
---@field LoadedAssets TSet<UObject>
---@field NPCStatsMap TMap<TSoftClassPtr<ANG_NonPlayable_Character>, FEnemyData>
---@field NPCLoot TArray<FNG_LootData>
local UNG_AssetManager = {}



---@class UNG_AsyncAction_GetRandomReachablePoint : UCancellableAsyncAction
---@field Finished FNG_AsyncAction_GetRandomReachablePointFinished
---@field InvokerActor ANG_NavigationInvokerActor
local UNG_AsyncAction_GetRandomReachablePoint = {}

---@param InWorldContextObject UObject
---@param Origin FVector
---@param Radius float
---@param Delay float
function UNG_AsyncAction_GetRandomReachablePoint:GetRandomReachablePointWithAutoNav(InWorldContextObject, Origin, Radius, Delay) end


---@class UNG_AsyncAction_ListenForMessage : UCancellableAsyncAction
---@field OnMessageReceived FNG_AsyncAction_ListenForMessageOnMessageReceived
local UNG_AsyncAction_ListenForMessage = {}

---@param WorldContextObject UObject
---@param Channel FGameplayTag
---@param MatchType ENG_MessageMatch
function UNG_AsyncAction_ListenForMessage:ListenForMessages(WorldContextObject, Channel, MatchType) end


---@class UNG_AsyncAction_PushContentToLayerForPlayer : UCancellableAsyncAction
---@field BeforePush FNG_AsyncAction_PushContentToLayerForPlayerBeforePush
---@field AfterPush FNG_AsyncAction_PushContentToLayerForPlayerAfterPush
---@field Instigator UObject
local UNG_AsyncAction_PushContentToLayerForPlayer = {}

---@param OwningPlayer APlayerController
---@param WidgetClass TSoftClassPtr<UCommonActivatableWidget>
---@param LayerName FGameplayTag
---@param bSuspendInputUntilComplete boolean
---@param Instigator UObject
---@param OnInitTags FGameplayTagContainer
function UNG_AsyncAction_PushContentToLayerForPlayer:PushContentToLayerForPlayer(OwningPlayer, WidgetClass, LayerName, bSuspendInputUntilComplete, Instigator, OnInitTags) end


---@class UNG_AsyncAction_RunEQSAtLocation : UCancellableAsyncAction
---@field OnQuerySuccess FNG_AsyncAction_RunEQSAtLocationOnQuerySuccess
---@field OnQueryFailed FNG_AsyncAction_RunEQSAtLocationOnQueryFailed
---@field QueryTemplate UEnvQuery
local UNG_AsyncAction_RunEQSAtLocation = {}

---@param InWorldContextObject UObject
---@param QueryTemplate UEnvQuery
---@param Location FVector
---@param RunMode EEnvQueryRunMode::Type
function UNG_AsyncAction_RunEQSAtLocation:RunEQSAtLocation(InWorldContextObject, QueryTemplate, Location, RunMode) end


---@class UNG_AsyncAction_ShowConfirmation : UBlueprintAsyncActionBase
---@field OnResult FNG_AsyncAction_ShowConfirmationOnResult
---@field WorldContextObject UObject
---@field TargetLocalPlayer ULocalPlayer
---@field Descriptor UNG_DialogDescriptor
local UNG_AsyncAction_ShowConfirmation = {}

---@param InWorldContextObject UObject
---@param Title FText
---@param Message FText
function UNG_AsyncAction_ShowConfirmation:ShowConfirmationConfirmCancel(InWorldContextObject, Title, Message) end


---@class UNG_AsyncAction_SpawnActor : UCancellableAsyncAction
---@field Success FNG_AsyncAction_SpawnActorSuccess
---@field DidNotSpawn FNG_AsyncAction_SpawnActorDidNotSpawn
---@field Instigator APawn
local UNG_AsyncAction_SpawnActor = {}

---@param InWorldContextObject UObject
---@param Location FVector
---@param Rotation FRotator
---@param Class TSubclassOf<AActor>
---@param Instigator APawn
function UNG_AsyncAction_SpawnActor:SpawnActorAsync(InWorldContextObject, Location, Rotation, Class, Instigator) end


---@class UNG_AsyncAction_WaitUntilAllPlayerStatesReady : UBlueprintAsyncActionBase
---@field OnAllReady FNG_AsyncAction_WaitUntilAllPlayerStatesReadyOnAllReady
---@field WorldContextObject UObject
---@field TriggerOnce boolean
local UNG_AsyncAction_WaitUntilAllPlayerStatesReady = {}

---@param InWorldContextObject UObject
---@param TriggerOnce boolean
function UNG_AsyncAction_WaitUntilAllPlayerStatesReady:WaitUntilAllPlayerStatesReady(InWorldContextObject, TriggerOnce) end
function UNG_AsyncAction_WaitUntilAllPlayerStatesReady:OnAllPlayerStatesReady__DelegateSignature() end
---@param PlayerState ANG_PlayerState
---@param bIsInitialized boolean
function UNG_AsyncAction_WaitUntilAllPlayerStatesReady:HandleProgressionInitialized(PlayerState, bIsInitialized) end
---@param AddedPlayer ANG_PlayerState
---@param Players TArray<ANG_PlayerState>
function UNG_AsyncAction_WaitUntilAllPlayerStatesReady:HandlePlayerStateAdded(AddedPlayer, Players) end
---@param Actor AActor
---@param EndPlayReason EEndPlayReason::Type
function UNG_AsyncAction_WaitUntilAllPlayerStatesReady:HandleOwnerEndPlay(Actor, EndPlayReason) end


---@class UNG_AsyncAction_WaitUntilLayerIsEmpty : UCancellableAsyncAction
---@field OnComplete FNG_AsyncAction_WaitUntilLayerIsEmptyOnComplete
local UNG_AsyncAction_WaitUntilLayerIsEmpty = {}

---@param OwningPlayer APlayerController
---@param LayerName FGameplayTag
---@param InOnlyTriggerOnce boolean
function UNG_AsyncAction_WaitUntilLayerIsEmpty:WaitUntilLayerIsEmpty(OwningPlayer, LayerName, InOnlyTriggerOnce) end


---@class UNG_AsyncAction_WaitUntilPlayerStateIsReady : UCancellableAsyncAction
---@field OnPlayerStateReady FNG_AsyncAction_WaitUntilPlayerStateIsReadyOnPlayerStateReady
---@field WorldContextObject UObject
---@field PlayerController ANG_PlayerController
---@field CachedPlayerState TWeakObjectPtr<ANG_PlayerState>
---@field TriggerOnce boolean
local UNG_AsyncAction_WaitUntilPlayerStateIsReady = {}

---@param InWorldContextObject UObject
---@param PlayerController APlayerController
---@param TriggerOnce boolean
function UNG_AsyncAction_WaitUntilPlayerStateIsReady:WaitUntilPlayerStateIsReady(InWorldContextObject, PlayerController, TriggerOnce) end
---@param PlayerState ANG_PlayerState
---@param IsInitalized boolean
function UNG_AsyncAction_WaitUntilPlayerStateIsReady:HandleProgressionInitialized(PlayerState, IsInitalized) end
---@param Widget UUserWidget
function UNG_AsyncAction_WaitUntilPlayerStateIsReady:HandleOwningWidgetDestruct(Widget) end
---@param ColliderOwner AActor
---@param EndPlayReason EEndPlayReason::Type
function UNG_AsyncAction_WaitUntilPlayerStateIsReady:HandleOwnerEndPlay(ColliderOwner, EndPlayReason) end
---@param PlayerState ANG_PlayerState
function UNG_AsyncAction_WaitUntilPlayerStateIsReady:HandleOnPlayerStateChanged(PlayerState) end


---@class UNG_AttributeAsset : UPrimaryDataAsset
---@field Tag FGameplayTag
---@field Attribute FGameplayAttribute
---@field TagContainer FGameplayTagContainer
---@field Name FText
---@field Description FText
---@field SoftIconRef TSoftObjectPtr<UTexture2D>
local UNG_AttributeAsset = {}



---@class UNG_AttributeSet : UAttributeSet
local UNG_AttributeSet = {}


---@class UNG_AudioFunctionLibrary : UBlueprintFunctionLibrary
local UNG_AudioFunctionLibrary = {}

---@param WorldContextObject UObject
---@param Sound USoundBase
---@param Location FVector
---@param Rotation FRotator
---@param InitialParams TArray<FAudioParameter>
---@param VolumeMultiplier float
---@param PitchMultiplier float
---@param StartTime float
---@param AttenuationSettings USoundAttenuation
---@param ConcurrencySettings USoundConcurrency
---@param OwningActor AActor
function UNG_AudioFunctionLibrary:PlaySoundAtLocationWithParameters(WorldContextObject, Sound, Location, Rotation, InitialParams, VolumeMultiplier, PitchMultiplier, StartTime, AttenuationSettings, ConcurrencySettings, OwningActor) end
---@param SoftObjectPath FString
function UNG_AudioFunctionLibrary:GetSoftSoundRefFromPath(SoftObjectPath) end
function UNG_AudioFunctionLibrary:GetRemotelyControlledAudioParameterName() end


---@class UNG_AudioInstanceSubsystem : UGameInstanceSubsystem
---@field WaveAudioComponent UAudioComponent
---@field MetaSoundAudioComponents TArray<UAudioComponent>
---@field PlayingAudioComponent UAudioComponent
---@field CurrentMusic USoundWave
local UNG_AudioInstanceSubsystem = {}

---@param WorldContextObject UObject
---@param Music USoundWave
---@param InitialParams TArray<FAudioParameter>
---@param VolumeMultiplier float
---@param CrossfadeDuration float
---@param ForceRestart boolean
function UNG_AudioInstanceSubsystem:PlayMusic(WorldContextObject, Music, InitialParams, VolumeMultiplier, CrossfadeDuration, ForceRestart) end


---@class UNG_AudioSettings : UDeveloperSettings
---@field DefaultControlBusMix FSoftObjectPath
---@field UserSettingsControlBusMix FSoftObjectPath
---@field OverallVolumeControlBus FSoftObjectPath
---@field MusicVolumeControlBus FSoftObjectPath
---@field SoundFXVolumeControlBus FSoftObjectPath
---@field DialogueVolumeControlBus FSoftObjectPath
---@field AmbienceVolumeControlBus FSoftObjectPath
---@field MasterMusicSource FSoftObjectPath
---@field StartupMusic FSoftObjectPath
local UNG_AudioSettings = {}



---@class UNG_AudioSubsystem : UWorldSubsystem
---@field DefaultBaseMix USoundControlBusMix
---@field UserMix USoundControlBusMix
local UNG_AudioSubsystem = {}



---@class UNG_AwarenessAsset : UPrimaryDataAsset
---@field ItemType FPrimaryAssetType
---@field TagContainer FGameplayTagContainer
---@field Name FText
---@field Description FText
---@field Icon TSoftObjectPtr<UTexture2D>
---@field Class TSoftClassPtr<UNG_CorruptionCard>
local UNG_AwarenessAsset = {}



---@class UNG_AwarenessSubsystem : UGameInstanceSubsystem
---@field Awareness_Always TArray<UNG_AwarenessAsset>
---@field Awareness_Majin TArray<UNG_AwarenessAsset>
---@field Awareness_Attaresh TArray<UNG_AwarenessAsset>
---@field Awareness_Keeper TArray<UNG_AwarenessAsset>
---@field Awareness_ExtraCurse UNG_AwarenessAsset
local UNG_AwarenessSubsystem = {}

---@param WorldContextObject UObject
---@param Awareness UNG_AwarenessAsset
function UNG_AwarenessSubsystem:AwarenessIsActive(WorldContextObject, Awareness) end


---@class UNG_BaseGameMenuWidget : UNG_CommonActivatableWidget
---@field EscapeMenuClass TSoftClassPtr<UCommonActivatableWidget>
---@field EscapeInputAction UInputAction
local UNG_BaseGameMenuWidget = {}



---@class UNG_BaseItemAsset : UPrimaryDataAsset
---@field ItemTag FGameplayTag
---@field ItemTagContainer FGameplayTagContainer
---@field ItemName FText
---@field ItemDescription FText
---@field ItemFlavor FText
---@field ItemTexts TArray<FText>
---@field SoftItemIcon TSoftObjectPtr<UTexture2D>
---@field ScalingCurveTable UCurveTable
local UNG_BaseItemAsset = {}



---@class UNG_BasicDamageExecution : UGameplayEffectExecutionCalculation
local UNG_BasicDamageExecution = {}


---@class UNG_BasicHealingCalculation : UGameplayEffectExecutionCalculation
local UNG_BasicHealingCalculation = {}


---@class UNG_BlueprintFunctionLibrary_Attributes : UBlueprintFunctionLibrary
local UNG_BlueprintFunctionLibrary_Attributes = {}

---@param Attribute FGameplayAttribute
function UNG_BlueprintFunctionLibrary_Attributes:TryGetGameplayTagFromAttribute(Attribute) end
---@param Tag FGameplayTag
---@param Branches ENG_IsValid
function UNG_BlueprintFunctionLibrary_Attributes:GetSafeAttributeAssetFromTag(Tag, Branches) end
---@param Attribute FGameplayAttribute
---@param Branches ENG_IsValid
function UNG_BlueprintFunctionLibrary_Attributes:GetSafeAttributeAssetFromAttribute(Attribute, Branches) end
---@param Tag FGameplayTag
function UNG_BlueprintFunctionLibrary_Attributes:GetAttributeAssetFromTag(Tag) end
---@param Attribute FGameplayAttribute
function UNG_BlueprintFunctionLibrary_Attributes:GetAttributeAssetFromAttribute(Attribute) end


---@class UNG_BlueprintFunctionLibrary_Concepts : UBlueprintFunctionLibrary
local UNG_BlueprintFunctionLibrary_Concepts = {}

---@param Tag FGameplayTag
---@param Branches ENG_IsValid
function UNG_BlueprintFunctionLibrary_Concepts:GetSafeConceptFromTag(Tag, Branches) end
---@param Tag FGameplayTag
function UNG_BlueprintFunctionLibrary_Concepts:GetConceptFromTag(Tag) end


---@class UNG_BlueprintLibrary : UBlueprintFunctionLibrary
local UNG_BlueprintLibrary = {}

---@param Tags FGameplayTagContainer
---@param Requirements FGameplayTagRequirements
function UNG_BlueprintLibrary:TagsMeetsRequirements(Tags, Requirements) end
---@param WorldContextObject UObject
---@param SpherePos FVector
---@param SphereRadius float
---@param ObjectTypes TArray<EObjectTypeQuery>
---@param ActorsToIgnore TArray<AActor>
---@param ActorClassFilter UClass
---@param OutActors TArray<AActor>
function UNG_BlueprintLibrary:SphereOverlapAbilitySystemActors(WorldContextObject, SpherePos, SphereRadius, ObjectTypes, ActorsToIgnore, ActorClassFilter, OutActors) end
---@param Items TArray<FNG_InventoryItem>
function UNG_BlueprintLibrary:SortInventoryItems(Items) end
---@param Items TArray<UNG_CurseAsset>
function UNG_BlueprintLibrary:SortCurses(Items) end
---@param SpecHandle FGameplayEffectSpecHandle
---@param IsCrit boolean
---@param CritMultiplier float
function UNG_BlueprintLibrary:SetContextCritData(SpecHandle, IsCrit, CritMultiplier) end
---@param SpecHandle FGameplayEffectSpecHandle
---@param InGameplayAbility UGameplayAbility
function UNG_BlueprintLibrary:SetContextAbility(SpecHandle, InGameplayAbility) end
---@param String FString
---@param Success boolean
function UNG_BlueprintLibrary:RequestTagFromString(String, Success) end
---@param EffectHandle FActiveGameplayEffectHandle
---@param StacksToRemove int32
function UNG_BlueprintLibrary:RemoveActiveGameplayEffect(EffectHandle, StacksToRemove) end
---@param Player APlayerController
---@param InScreenLocation FVector2D
---@param ScreenLocation FVector2D
function UNG_BlueprintLibrary:PushScreenSpacePositionToEdge(Player, InScreenLocation, ScreenLocation) end
---@param WorldContextObject UObject
---@param Start FVector
---@param End FVector
---@param Radius float
---@param ObjectTypes TArray<EObjectTypeQuery>
---@param bTraceComplex boolean
---@param ActorsToIgnore TArray<AActor>
---@param DrawDebugType EDrawDebugTrace::Type
---@param OutHits TArray<FHitResult>
---@param bIgnoreSelf boolean
---@param bOneHitPerActor boolean
---@param TraceColor FLinearColor
---@param TraceHitColor FLinearColor
---@param DrawTime float
function UNG_BlueprintLibrary:MultiSphereTraceAbilityActors(WorldContextObject, Start, End, Radius, ObjectTypes, bTraceComplex, ActorsToIgnore, DrawDebugType, OutHits, bIgnoreSelf, bOneHitPerActor, TraceColor, TraceHitColor, DrawTime) end
---@param WorldContextObject UObject
---@param Origin FVector
---@param Direction FVector
---@param Length float
---@param Angle float
---@param ObjectTypes TArray<EObjectTypeQuery>
---@param bTraceComplex boolean
---@param ActorsToIgnore TArray<AActor>
---@param DrawDebugType EDrawDebugTrace::Type
---@param OutHits TArray<FHitResult>
---@param bIgnoreSelf boolean
---@param bOneHitPerActor boolean
---@param TraceColor FLinearColor
---@param TraceHitColor FLinearColor
---@param DrawTime float
function UNG_BlueprintLibrary:MultiConeTraceAbilityActors(WorldContextObject, Origin, Direction, Length, Angle, ObjectTypes, bTraceComplex, ActorsToIgnore, DrawDebugType, OutHits, bIgnoreSelf, bOneHitPerActor, TraceColor, TraceHitColor, DrawTime) end
---@param WorldContextObject UObject
---@param Start FVector
---@param End FVector
---@param HalfSize FVector
---@param Orientation FRotator
---@param ObjectTypes TArray<EObjectTypeQuery>
---@param bTraceComplex boolean
---@param ActorsToIgnore TArray<AActor>
---@param DrawDebugType EDrawDebugTrace::Type
---@param OutHits TArray<FHitResult>
---@param bIgnoreSelf boolean
---@param bOneHitPerActor boolean
---@param TraceColor FLinearColor
---@param TraceHitColor FLinearColor
---@param DrawTime float
function UNG_BlueprintLibrary:MultiBoxTraceAbilityActors(WorldContextObject, Start, End, HalfSize, Orientation, ObjectTypes, bTraceComplex, ActorsToIgnore, DrawDebugType, OutHits, bIgnoreSelf, bOneHitPerActor, TraceColor, TraceHitColor, DrawTime) end
---@param Instigator ANG_Character
---@param EventMagnitude float
function UNG_BlueprintLibrary:MakeWeaponSwingEventData(Instigator, EventMagnitude) end
---@param Instigator AActor
---@param TargetData FGameplayAbilityTargetData_WeaponHit
---@param EventMagnitude float
function UNG_BlueprintLibrary:MakeWeaponHitEventDataFromTargetData(Instigator, TargetData, EventMagnitude) end
---@param Instigator AActor
---@param Target AActor
---@param bInitialHit boolean
---@param EventMagnitude float
---@param HitResult FHitResult
function UNG_BlueprintLibrary:MakeWeaponHitEventData(Instigator, Target, bInitialHit, EventMagnitude, HitResult) end
---@param Filter FNG_FGameplayTargetTeamFilter
---@param FilterActor AActor
function UNG_BlueprintLibrary:MakeTeamFilterHandle(Filter, FilterActor) end
---@param Player ANG_Player_Character
---@param Enemy ANG_Enemy_Character
---@param EventMagnitude float
function UNG_BlueprintLibrary:MakePlayerOnKillEventData(Player, Enemy, EventMagnitude) end
---@param AbilityUseTag FGameplayTag
---@param Instigator AActor
---@param AbilityTags FGameplayTagContainer
---@param EnergyCost float
---@param IsCrit boolean
---@param EventMagnitude float
function UNG_BlueprintLibrary:MakeAbilityUseEventData(AbilityUseTag, Instigator, AbilityTags, EnergyCost, IsCrit, EventMagnitude) end
---@param Actor AActor
---@param Item UNG_ItemAsset
function UNG_BlueprintLibrary:ItemIsEquipped(Actor, Item) end
---@param Name FName
function UNG_BlueprintLibrary:IsValidName(Name) end
---@param Instigator AActor
---@param Target AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param RequiredActorClass TSubclassOf<AActor>
---@param SelfFilter ETargetDataFilterSelf::Type
---@param RemoveUntargetables boolean
function UNG_BlueprintLibrary:IsValidGameplayTeamTarget(Instigator, Target, HostileTargets, FriendlyTargets, NeutralTargets, RequiredActorClass, SelfFilter, RemoveUntargetables) end
---@param A FNG_ShopItem
---@param B FNG_ShopItem
function UNG_BlueprintLibrary:IsShopItemsEqual(A, B) end
---@param WorldContextObject UObject
---@param Handle FNG_ReadyUpGateHandle
function UNG_BlueprintLibrary:IsReadyUpGateActive(WorldContextObject, Handle) end
---@param Source ANG_Character
---@param Target ANG_Character
---@param OutHitResult FHitResult
function UNG_BlueprintLibrary:IsInLineOfSight_MultiCheck(Source, Target, OutHitResult) end
---@param Source AActor
---@param Target AActor
---@param OutHitResult FHitResult
function UNG_BlueprintLibrary:IsInLineOfSight(Source, Target, OutHitResult) end
function UNG_BlueprintLibrary:IsDemo() end
---@param ActiveHandle FActiveGameplayEffectHandle
function UNG_BlueprintLibrary:IsActiveGameplayEffectHandleValid(ActiveHandle) end
---@param Actor AActor
---@param Tag FGameplayTag
function UNG_BlueprintLibrary:HasActiveGameplayEffectWithTag(Actor, Tag) end
---@param Actor AActor
---@param EffectClass TSubclassOf<UGameplayEffect>
function UNG_BlueprintLibrary:HasActiveGameplayEffectOfClass(Actor, EffectClass) end
---@param Player APlayerController
---@param WorldLocation FVector
---@param ScreenLocation FVector2D
---@param bIsMirrored boolean
function UNG_BlueprintLibrary:GetWorldPositionAsScreenPositionWithMirroring(Player, WorldLocation, ScreenLocation, bIsMirrored) end
---@param DamageDealtStruct FNG_DamageEvent
---@param Value float
---@param ExcludeFatigue boolean
function UNG_BlueprintLibrary:GetTotalDamage(DamageDealtStruct, Value, ExcludeFatigue) end
---@param A AActor
---@param B AActor
function UNG_BlueprintLibrary:GetTeamAttitudeBetween(A, B) end
---@param ActiveHandle FActiveGameplayEffectHandle
function UNG_BlueprintLibrary:GetSourceAbilitySystemComponent(ActiveHandle) end
---@param PlayerState ANG_PlayerState
---@param RandomUpgrades TArray<UNG_ItemAsset>
---@param NumberOfUpgrades int32
function UNG_BlueprintLibrary:GetRandomWeaponUpgrades(PlayerState, RandomUpgrades, NumberOfUpgrades) end
---@param ObjectTypes TArray<EObjectTypeQuery>
function UNG_BlueprintLibrary:GetPlayerAndTargetables(ObjectTypes) end
---@param Mesh USkeletalMeshComponent
function UNG_BlueprintLibrary:GetPhysMaterialFromMesh(Mesh) end
---@param Widget UUserWidget
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetOwningAbilitySystemComponent(Widget, Branches) end
---@param Class TSoftClassPtr<ANG_NonPlayable_Character>
function UNG_BlueprintLibrary:GetNPCStatsDataFromSoftClass(Class) end
---@param NPC ANG_NonPlayable_Character
function UNG_BlueprintLibrary:GetNPCStatsDataFromObject(NPC) end
---@param NPC ANG_NonPlayable_Character
function UNG_BlueprintLibrary:GetNPCLootDataFromObject(NPC) end
---@param WorldContextObject UObject
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetNGGameState(WorldContextObject, Branches) end
---@param WorldContextObject UObject
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetNGGameMode(WorldContextObject, Branches) end
---@param WorldContextObject UObject
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetNGGameInstance(WorldContextObject, Branches) end
---@param Domain ENG_Domain
---@param LevelIndex int32
---@param Type ENG_LevelType
---@param LevelDataStruct FNG_LevelDataStruct
function UNG_BlueprintLibrary:GetLevelDataFromDomain(Domain, LevelIndex, Type, LevelDataStruct) end
---@param ItemTag FGameplayTag
function UNG_BlueprintLibrary:GetItemWithTag(ItemTag) end
---@param OutItemList TArray<UNG_ItemAsset>
---@param ItemTag FGameplayTag
---@param IgnoreTags FGameplayTagContainer
---@param CanDropOnly boolean
function UNG_BlueprintLibrary:GetItemsWithTag(OutItemList, ItemTag, IgnoreTags, CanDropOnly) end
---@param WorldContextObject UObject
---@param Domain ENG_Domain
function UNG_BlueprintLibrary:GetHighestLocallyAchievedAwarenessForDomain(WorldContextObject, Domain) end
---@param WorldContextObject UObject
---@param Tag FGameplayTag
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetGlobalVectorParameterValue(WorldContextObject, Tag, Branches) end
---@param WorldContextObject UObject
---@param Tag FGameplayTag
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetGlobalScalarParameterValue(WorldContextObject, Tag, Branches) end
---@param WorldContextObject UObject
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetEventManager(WorldContextObject, Branches) end
---@param Actor AActor
---@param Item UNG_ItemAsset
function UNG_BlueprintLibrary:GetEquippedItemLevel(Actor, Item) end
---@param WorldContextObject UObject
---@param Branches ENG_IsValid
function UNG_BlueprintLibrary:GetEnemyManager(WorldContextObject, Branches) end
---@param Table UDataTable
---@param EnemyData TArray<FEnemyData>
function UNG_BlueprintLibrary:GetEnemyDataRows(Table, EnemyData) end
---@param Scaling FNG_WeaponDamageScaling
---@param ASC UAbilitySystemComponent
---@param Value float
function UNG_BlueprintLibrary:GetCurrentTotalDamage(Scaling, ASC, Value) end
---@param Controller AController
function UNG_BlueprintLibrary:GetCurrentPathLength(Controller) end
---@param Controller AController
---@param AllowStrafe boolean
function UNG_BlueprintLibrary:GetCurrentMoveFocus(Controller, AllowStrafe) end
---@param Weapon UNG_TreeItemAsset
function UNG_BlueprintLibrary:GetBaseWeaponDamage(Weapon) end
---@param ActiveHandle FActiveGameplayEffectHandle
---@param SetByCallerTag FGameplayTag
---@param DefaultIfNotFound float
function UNG_BlueprintLibrary:GetActiveGameplayEffectSetByCallerMagnitude(ActiveHandle, SetByCallerTag, DefaultIfNotFound) end
---@param ActiveHandle FActiveGameplayEffectHandle
function UNG_BlueprintLibrary:GetActiveGameplayEffectLevel(ActiveHandle) end
---@param DamageDealtStruct FNG_DamageEvent
---@param Value float
---@param Found boolean
---@param ExcludeFatigue boolean
function UNG_BlueprintLibrary:FindLargestDamageType(DamageDealtStruct, Value, Found, ExcludeFatigue) end
---@param Instigator AActor
---@param Hits TArray<FHitResult>
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param RequiredActorClass TSubclassOf<AActor>
---@param FilteredHits TArray<FHitResult>
---@param SelfFilter ETargetDataFilterSelf::Type
---@param RemoveUntargetables boolean
function UNG_BlueprintLibrary:FilterValidGameplayTeamTargetsFromHits(Instigator, Hits, HostileTargets, FriendlyTargets, NeutralTargets, RequiredActorClass, FilteredHits, SelfFilter, RemoveUntargetables) end
---@param Instigator AActor
---@param Targets TArray<AActor>
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param RequiredActorClass TSubclassOf<AActor>
---@param FilteredActors TArray<AActor>
---@param SelfFilter ETargetDataFilterSelf::Type
---@param RemoveUntargetables boolean
function UNG_BlueprintLibrary:FilterValidGameplayTeamTargets(Instigator, Targets, HostileTargets, FriendlyTargets, NeutralTargets, RequiredActorClass, FilteredActors, SelfFilter, RemoveUntargetables) end
---@param Target AActor
---@param GameplayCueTag FGameplayTag
---@param GameplayCueParameters FGameplayCueParameters
function UNG_BlueprintLibrary:ExecuteGameplayCueLocal(Target, GameplayCueTag, GameplayCueParameters) end
---@param Action UCancellableAsyncAction
function UNG_BlueprintLibrary:EndIfValid(Action) end
---@param TargetData FGameplayAbilityTargetDataHandle
function UNG_BlueprintLibrary:ClearTargetData(TargetData) end
---@param Actor AActor
---@param Requirements FGameplayTagRequirements
function UNG_BlueprintLibrary:ActorOwnedTagsMeetsRequirements(Actor, Requirements) end
---@param HitResults TArray<FHitResult>
function UNG_BlueprintLibrary:AbilityTargetDataFromHitResults(HitResults) end


---@class UNG_BreakableSettings : UDeveloperSettings
---@field ColliderClass TSubclassOf<ANG_PooledFieldSystemActor>
---@field PoolSize int32
local UNG_BreakableSettings = {}



---@class UNG_CameraArmComponent : USceneComponent
---@field TargetArmLength float
---@field SprintLocationAddedOffset float
---@field SprintCameraLocationInterpSpeed float
---@field SocketOffset FVector
---@field TargetOffset FVector
---@field ProbeSize float
---@field ProbeChannel ECollisionChannel
---@field bDoCollisionTest boolean
---@field bDrawDebugLagMarkers boolean
---@field CameraLagSpeed_Horizontal float
---@field CameraLagSpeed_Vertical float
---@field CameraRotationLagSpeed float
---@field CameraLagMaxTimeStep float
---@field CameraLagMaxDistance float
---@field bClampToMaxPhysicsDeltaTime boolean
local UNG_CameraArmComponent = {}

function UNG_CameraArmComponent:IsCollisionFixApplied() end
function UNG_CameraArmComponent:GetUnfixedCameraPosition() end
---@param DeltaTime float
function UNG_CameraArmComponent:GetTargetRotation(DeltaTime) end


---@class UNG_CharacterMovementComponent : UCharacterMovementComponent
---@field BonesToTrace TMap<FName, FNG_NinjaBoneTracingInfo>
---@field FallingAttackRotationRate FRotator
---@field FallingAttackAirControl float
---@field TurnValue float
---@field TurnValueInterpSpeed float
---@field GroundTraceDistance float
---@field MaxTotalVelocityFromImparted float
local UNG_CharacterMovementComponent = {}

---@param Tag FGameplayTag
---@param StackCount int32
function UNG_CharacterMovementComponent:HandleGainedOrLostFallingAbility(Tag, StackCount) end
---@param Tag FGameplayTag
---@param StackCount int32
function UNG_CharacterMovementComponent:HandleGainedOrLostAbilityTypeActive(Tag, StackCount) end
function UNG_CharacterMovementComponent:GetGroundInfo() end


---@class UNG_CheatManager : UCheatManager
local UNG_CheatManager = {}

function UNG_CheatManager:UnEquipAllItems() end
---@param Tag FGameplayTag
function UNG_CheatManager:ToggleUILayerVisibility(Tag) end
---@param Spectate boolean
function UNG_CheatManager:Spectate(Spectate) end
---@param GameplayTag FName
---@param Count int32
function UNG_CheatManager:SetProgressionTag(GameplayTag, Count) end
---@param PlayerId uint8
---@param TeamID uint8
function UNG_CheatManager:SetPlayerTeamId(PlayerId, TeamID) end
---@param Level int32
---@param Domain ENG_Domain
function UNG_CheatManager:SetAwarenessProgress(Level, Domain) end
---@param TeamID uint8
function UNG_CheatManager:SetAllPlayersTeamId(TeamID) end
function UNG_CheatManager:SaveRun() end
function UNG_CheatManager:ReviveAllPlayers() end
function UNG_CheatManager:ResetProgression() end
---@param Domain ENG_Domain
function UNG_CheatManager:ResetAwarenessProgress(Domain) end
function UNG_CheatManager:RemoveAllCurses() end
function UNG_CheatManager:RemoveAllAwareness() end
function UNG_CheatManager:LoadRun() end
function UNG_CheatManager:ListProgression() end
function UNG_CheatManager:ListActiveCurses() end
function UNG_CheatManager:ListActiveAwareness() end
function UNG_CheatManager:LevelCompleted() end
function UNG_CheatManager:KillAllEnemies() end
---@param InIsHidden boolean
function UNG_CheatManager:HideHUD(InIsHidden) end
function UNG_CheatManager:HellaStrong() end
---@param Amount int32
function UNG_CheatManager:GiveRandomWeeds(Amount) end
function UNG_CheatManager:GiveRandomUtility() end
---@param Amount int32
function UNG_CheatManager:GiveRandomSeeds(Amount) end
---@param Amount int32
function UNG_CheatManager:GiveRandomMushrooms(Amount) end
---@param Weeds int32
---@param Seeds int32
---@param AbilityUpgrades int32
---@param Mushrooms int32
---@param Utility boolean
function UNG_CheatManager:GiveRandomItemSetup(Weeds, Seeds, AbilityUpgrades, Mushrooms, Utility) end
---@param Amount int32
function UNG_CheatManager:GiveRandomBlessings(Amount) end
---@param Amount int32
function UNG_CheatManager:GiveRandomAbilityUpgrade(Amount) end
function UNG_CheatManager:GiveOneOfEveryItem() end
---@param ClassName FString
---@param Level int32
function UNG_CheatManager:GiveItem(ClassName, Level) end
---@param Amount float
function UNG_CheatManager:GiveBlood(Amount) end
function UNG_CheatManager:DebugPSO() end
---@param GameplayTag FName
---@param Count int32
function UNG_CheatManager:AddProgressionTag(GameplayTag, Count) end
---@param GameplayEffectClass FString
function UNG_CheatManager:AddGameplayEffectToAllPawns(GameplayEffectClass) end
---@param CurseClass FString
function UNG_CheatManager:AddCurse(CurseClass) end
---@param AwarenessClass FString
function UNG_CheatManager:AddAwareness(AwarenessClass) end


---@class UNG_CinematicSubsystem : UGameInstanceSubsystem
---@field MediaTexture UBinkMediaTexture
---@field MediaPlayer UBinkMediaPlayer
local UNG_CinematicSubsystem = {}



---@class UNG_ClassAsset : UNG_ItemAsset
---@field UtilityItem UNG_ItemAsset
---@field PassiveText FText
---@field Strength int32
---@field Faith int32
---@field Intelligence int32
---@field Resilience int32
---@field Stamina int32
---@field Swiftness int32
---@field Finesse int32
---@field Luck int32
local UNG_ClassAsset = {}

function UNG_ClassAsset:GetClassStats() end
---@param Attribute FGameplayAttribute
function UNG_ClassAsset:GetAttributeValue(Attribute) end


---@class UNG_CombatSubsystem : UGameInstanceSubsystem
---@field AbilityUseMap TMap<TWeakObjectPtr<ANG_NonPlayable_Character>, FNG_DelegateHandleStruct>
---@field AggroMap TMap<TWeakObjectPtr<ANG_Player_Character>, FNG_AggroStruct>
local UNG_CombatSubsystem = {}

---@param MustHaveTags FGameplayTagContainer
---@param MustNotHaveTags FGameplayTagContainer
function UNG_CombatSubsystem:PlayersInCombatWithEnemyWithTags(MustHaveTags, MustNotHaveTags) end
---@param NPC ANG_NonPlayable_Character
function UNG_CombatSubsystem:HandleNPCSpawned(NPC) end
---@param NPC ANG_NonPlayable_Character
function UNG_CombatSubsystem:HandleNPCDespawned(NPC) end
---@param NPC ANG_NonPlayable_Character
function UNG_CombatSubsystem:HandleNPCDeAggroed(NPC) end
---@param NPC ANG_NonPlayable_Character
---@param Target AActor
function UNG_CombatSubsystem:HandleNPCAggroed(NPC, Target) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function UNG_CombatSubsystem:HandleLevelPreLoad(CurrentLevel, NextLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_CombatSubsystem:HandleLevelPostLoad(CurrentLevel) end
---@param Player ANG_PlayerState
---@param MustHaveTags FGameplayTagContainer
---@param MustNotHaveTags FGameplayTagContainer
function UNG_CombatSubsystem:GetEnemiesPlayerIsInCombatWith(Player, MustHaveTags, MustNotHaveTags) end
---@param TagQuery FGameplayTagQuery
function UNG_CombatSubsystem:GetAllEnemiesInCombat(TagQuery) end


---@class UNG_CommonActionWidget : UCommonActionWidget
---@field ForceHide boolean
---@field OverrideDefaultKeyboardInputFont boolean
---@field OverrideKeyboardInputFont FSlateFontInfo
---@field OverrideKeyboardFontColorAndOpacity FSlateColor
local UNG_CommonActionWidget = {}

function UNG_CommonActionWidget:HandleControlMappingsRebuilt() end
function UNG_CommonActionWidget:GetKeyboardInputFont() end
function UNG_CommonActionWidget:GetKeyboardFontColorAndOpacity() end


---@class UNG_CommonActivatableWidget : UCommonActivatableWidget
---@field Instigator UObject
---@field InputConfig ENG_WidgetInputMode
---@field GameMouseCaptureMode EMouseCaptureMode
---@field bInHideCursorDuringViewportCapture boolean
local UNG_CommonActivatableWidget = {}

---@param Tags FGameplayTagContainer
function UNG_CommonActivatableWidget:OnNativeInitWithTags(Tags) end
function UNG_CommonActivatableWidget:GetActiveDuration() end


---@class UNG_CommonActivatable_FocusInputShield : UUserWidget
---@field IsEnabled boolean
local UNG_CommonActivatable_FocusInputShield = {}



---@class UNG_CommonButtonBase : UCommonButtonBase
---@field bOverride_ButtonText boolean
---@field ButtonText FText
local UNG_CommonButtonBase = {}

---@param InText FText
function UNG_CommonButtonBase:UpdateButtonText(InText) end
function UNG_CommonButtonBase:UpdateButtonStyle() end
---@param InText FText
function UNG_CommonButtonBase:SetButtonText(InText) end


---@class UNG_CommonInputBaseControllerData : UCommonInputBaseControllerData
---@field DefaultBrushToUse FCommonInputKeyBrushConfiguration
---@field KeysToSkipDisplayingKeyName TArray<FKey>
local UNG_CommonInputBaseControllerData = {}



---@class UNG_Concept : UPrimaryDataAsset
---@field Tag FGameplayTag
---@field TagContainer FGameplayTagContainer
---@field Name FText
---@field Description FText
---@field SoftIconRef TSoftObjectPtr<UTexture2D>
---@field Enabled boolean
local UNG_Concept = {}



---@class UNG_Condition : UObject
---@field IsEnabled boolean
local UNG_Condition = {}

---@param DeltaTime float
function UNG_Condition:Tick(DeltaTime) end
---@param bFulfilled boolean
function UNG_Condition:SetFulfilled(bFulfilled) end
function UNG_Condition:RequiresTick() end
function UNG_Condition:IsFulfilled() end
---@param OptionalActor AActor
---@param OptionalObject UObject
function UNG_Condition:Initialize(OptionalActor, OptionalObject) end


---@class UNG_ConfirmWidget : UNG_CommonActivatableWidget
---@field OnConfirmed FNG_ConfirmWidgetOnConfirmed
---@field CollectionName FText
local UNG_ConfirmWidget = {}

---@param InCollectionName FText
function UNG_ConfirmWidget:SetCollectionName(InCollectionName) end
function UNG_ConfirmWidget:BroadcastOnConfirmed() end


---@class UNG_ConversationBlueprintFunctionLibrary : UBlueprintFunctionLibrary
local UNG_ConversationBlueprintFunctionLibrary = {}

---@param Context FConversationContext
function UNG_ConversationBlueprintFunctionLibrary:GetConversationChoices(Context) end


---@class UNG_ConversationInstance : UConversationInstance
local UNG_ConversationInstance = {}


---@class UNG_ConversationParticipantComponent : UConversationParticipantComponent
---@field OnChoiceNodePickedByUser FNG_ConversationParticipantComponentOnChoiceNodePickedByUser
---@field OnActiveConversationAbortedByUser FNG_ConversationParticipantComponentOnActiveConversationAbortedByUser
---@field DefaultTag FGameplayTag
local UNG_ConversationParticipantComponent = {}

function UNG_ConversationParticipantComponent:ServerTryAbortAllConversations() end
function UNG_ConversationParticipantComponent:RequestServerAbortAllConversations() end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
---@param ChoiceTags FGameplayTagContainer
function UNG_ConversationParticipantComponent:NativeOnChoiceNodePickedByUser(Player, EntryTag, ChoiceTags) end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
function UNG_ConversationParticipantComponent:NativeOnActiveConversationAbortedByUser(Player, EntryTag) end
---@param Actor AActor
function UNG_ConversationParticipantComponent:FindConversationComponent(Actor) end


---@class UNG_ConversationWidget : UNG_CommonActivatableWidget
local UNG_ConversationWidget = {}

---@param Message FClientConversationMessagePayload
function UNG_ConversationWidget:OnConversationUpdated(Message) end
---@param Started boolean
function UNG_ConversationWidget:OnConversationStatusChanged(Started) end
function UNG_ConversationWidget:OnConversationEnded() end


---@class UNG_CorruptionCard : UObject
local UNG_CorruptionCard = {}

function UNG_CorruptionCard:OnSpawnsInitialized() end
function UNG_CorruptionCard:OnRemoved() end
---@param Player ANG_PlayerState
function UNG_CorruptionCard:OnPlayerRemoved(Player) end
---@param Player ANG_PlayerState
function UNG_CorruptionCard:OnPlayerAdded(Player) end
---@param NPC ANG_NonPlayable_Character
---@param IsPlayerHostile boolean
function UNG_CorruptionCard:OnNPCSpawned(NPC, IsPlayerHostile) end
---@param NPC ANG_NonPlayable_Character
---@param IsPlayerHostile boolean
function UNG_CorruptionCard:OnNPCDeath(NPC, IsPlayerHostile) end
---@param NPC ANG_NonPlayable_Character
---@param IsPlayerHostile boolean
function UNG_CorruptionCard:OnNPCDeAggroed(NPC, IsPlayerHostile) end
---@param NPC ANG_NonPlayable_Character
---@param IsPlayerHostile boolean
---@param Target AActor
function UNG_CorruptionCard:OnNPCAggroed(NPC, IsPlayerHostile, Target) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_CorruptionCard:OnLevelStarted(CurrentLevel) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function UNG_CorruptionCard:OnLevelPreLoad(CurrentLevel, NextLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_CorruptionCard:OnLevelLoaded(CurrentLevel) end
function UNG_CorruptionCard:OnActivated() end
function UNG_CorruptionCard:HandleSpawnsInitialized() end
---@param Player ANG_PlayerState
function UNG_CorruptionCard:HandlePlayerRemoved(Player) end
---@param Player ANG_PlayerState
function UNG_CorruptionCard:HandlePlayerAdded(Player) end
---@param NPC ANG_NonPlayable_Character
function UNG_CorruptionCard:HandleNPCSpawned(NPC) end
---@param NPC ANG_NonPlayable_Character
function UNG_CorruptionCard:HandleNPCDeath(NPC) end
---@param NPC ANG_NonPlayable_Character
function UNG_CorruptionCard:HandleNPCDeAggroed(NPC) end
---@param NPC ANG_NonPlayable_Character
---@param Target AActor
function UNG_CorruptionCard:HandleNPCAggroed(NPC, Target) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_CorruptionCard:HandleLevelStarted(CurrentLevel) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function UNG_CorruptionCard:HandleLevelPreLoad(CurrentLevel, NextLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_CorruptionCard:HandleLevelLoaded(CurrentLevel) end


---@class UNG_CrowdManager : UCrowdManager
local UNG_CrowdManager = {}


---@class UNG_CurseAsset : UPrimaryDataAsset
---@field ItemType FPrimaryAssetType
---@field TagContainer FGameplayTagContainer
---@field Name FText
---@field Description FText
---@field Icon TSoftObjectPtr<UTexture2D>
---@field Class TSoftClassPtr<UNG_CorruptionCard>
---@field Weight float
---@field Conditions FNG_CurseConditions
local UNG_CurseAsset = {}



---@class UNG_DLCFunctionLibrary : UBlueprintFunctionLibrary
local UNG_DLCFunctionLibrary = {}

---@param Color ENG_PlayerColor
function UNG_DLCFunctionLibrary:IsPlayerColorAllowedLocally(Color) end
---@param Color ENG_PlayerColor
function UNG_DLCFunctionLibrary:IsDLCColor(Color) end
function UNG_DLCFunctionLibrary:HasDay1SupporterPack() end


---@class UNG_DamageEventData : UObject
---@field HealthAfterDamage float
---@field CurrentMaxHealth float
---@field DamageEvent FNG_DamageEvent
local UNG_DamageEventData = {}



---@class UNG_DamageExecution : UGameplayEffectExecutionCalculation
local UNG_DamageExecution = {}


---@class UNG_DamagePipelineEventData : UObject
---@field TransientModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
local UNG_DamagePipelineEventData = {}

---@param GrantedTags FGameplayTagContainer
function UNG_DamagePipelineEventData:GetGrantedTags(GrantedTags) end
function UNG_DamagePipelineEventData:GetContextCopy() end
---@param AssetTags FGameplayTagContainer
function UNG_DamagePipelineEventData:GetAssetTags(AssetTags) end
---@param NewGameplayTags FGameplayTagContainer
function UNG_DamagePipelineEventData:AddGrantedTags(NewGameplayTags) end
---@param NewGameplayTags FGameplayTagContainer
function UNG_DamagePipelineEventData:AddDynamicAssetTags(NewGameplayTags) end


---@class UNG_DebugSettings : UDeveloperSettingsBackedByCVars
---@field DebugEnableDebugOptions boolean
---@field DebugPlayerMaxHealth float
---@field DebugPlayerMaxEnergy float
---@field DebugPlayerMoveSpeed float
---@field DebugPlayerEnergyRegen float
---@field DebugPlayerCritChance float
---@field DebugPlayerCooldownRate float
---@field DebugPlayerDamageImmunity boolean
---@field DebugPlayerFatigueDamageImmunity boolean
---@field DebugNPCDamageImmunity boolean
---@field DebugNPCFatigueDamageImmunity boolean
---@field DebugPlayerOutgoingDamageMultiplier float
---@field DebugPlayerBaseDamageMultiplier float
---@field DebugPlayerBaseFatigueDamageMultiplier float
---@field DebugPlayerBlood int32
---@field DebugNPCBaseDamageMultiplier float
---@field DebugNPCBaseFatigueDamageMultiplier float
---@field DebugNPCForceIdleStateTree boolean
---@field DebugNPCForceABP boolean
---@field DebugNumPlayersOverride int32
---@field DebugIgnoreItemProgressionTags boolean
---@field DebugEnableAllLevels boolean
---@field DebugIsDemo boolean
---@field DebugAwarenessLevel int32
---@field DebugOnlineSessionConnections int32
---@field DebugForceEnableDLCColors boolean
local UNG_DebugSettings = {}

---@param Key FString
---@param Value FString
function UNG_DebugSettings:SetDebugSettingsValue(Key, Value) end
function UNG_DebugSettings:ResetAllDebugSettingsToDefaults() end
function UNG_DebugSettings:GetNumPlayersOverride() end
function UNG_DebugSettings:GetIgnoreItemProgressionTags() end
function UNG_DebugSettings:GetEnableDebugOptions() end
function UNG_DebugSettings:GetEnableAllLevels() end
---@param Items TArray<UNG_DebugSettingsItem>
function UNG_DebugSettings:GetDebugSettingsItems(Items) end


---@class UNG_DebugSettingsItem : UObject
---@field Key FString
---@field Description FString
---@field Type ENG_DebugSettingType
---@field FloatValue float
---@field BoolValue boolean
---@field IntValue float
---@field StringValue FString
local UNG_DebugSettingsItem = {}



---@class UNG_DefaultCooldownEffect : UGameplayEffect
local UNG_DefaultCooldownEffect = {}


---@class UNG_DefaultCostEffect : UGameplayEffect
local UNG_DefaultCostEffect = {}


---@class UNG_DeveloperSettings : UDeveloperSettingsBackedByCVars
local UNG_DeveloperSettings = {}


---@class UNG_DialogDescriptor : UObject
---@field Header FText
---@field Body FText
---@field ButtonActions TArray<FNG_ConfirmationDialogAction>
local UNG_DialogDescriptor = {}



---@class UNG_DialogSubsystem : ULocalPlayerSubsystem
---@field ConfirmationDialogClassPtr TSubclassOf<UNG_DialogWidget>
---@field ErrorDialogClassPtr TSubclassOf<UNG_DialogWidget>
---@field ConfirmationDialogClass TSoftClassPtr<UNG_DialogWidget>
---@field ErrorDialogClass TSoftClassPtr<UNG_DialogWidget>
local UNG_DialogSubsystem = {}



---@class UNG_DialogWidget : UNG_CommonActivatableWidget
---@field Text_Title UCommonTextBlock
---@field RichText_Description UCommonRichTextBlock
---@field EntryBox_Buttons UDynamicEntryBox
---@field EntryBoxButtonClass TSubclassOf<UNG_CommonButtonBase>
local UNG_DialogWidget = {}



---@class UNG_DirectionalLightComponent : UDirectionalLightComponent
local UNG_DirectionalLightComponent = {}


---@class UNG_EditorStaticEnemySpawnWidget : UUserWidget
local UNG_EditorStaticEnemySpawnWidget = {}

---@param NewPlayerActivationCount int32
function UNG_EditorStaticEnemySpawnWidget:SetPlayerActivationCount(NewPlayerActivationCount) end


---@class UNG_EditorStaticEnemySpawnWidgetComponent : UWidgetComponent
---@field PlayerActivationCount int32
local UNG_EditorStaticEnemySpawnWidgetComponent = {}



---@class UNG_EnemyBaseAnimLayer : UNG_AnimInstance
---@field Blendspace_IdleRun UBlendSpace
---@field Blendspace_IdleRun_Combat UBlendSpace
local UNG_EnemyBaseAnimLayer = {}



---@class UNG_EnemySettings : UDeveloperSettings
---@field EnemyManagerSoftPtr TSoftClassPtr<ANG_EnemyManager>
local UNG_EnemySettings = {}



---@class UNG_EnemySpawnerComponent : UActorComponent
---@field SpawnedEnemies TArray<FEnemySpawnData>
---@field OnEnemySpawnedCallback FNG_EnemySpawnerComponentOnEnemySpawnedCallback
---@field OnSpawnDoneCallback FNG_EnemySpawnerComponentOnSpawnDoneCallback
---@field OnSpawnClearedCallback FNG_EnemySpawnerComponentOnSpawnClearedCallback
---@field bAutoDestroyOwnerWhenCleared boolean
local UNG_EnemySpawnerComponent = {}

function UNG_EnemySpawnerComponent:SetSpawnDone() end
---@param SpawnedEnemy ANG_NonPlayable_Character
function UNG_EnemySpawnerComponent:OnEnemySpawned(SpawnedEnemy) end
function UNG_EnemySpawnerComponent:IsSpawnDone() end
function UNG_EnemySpawnerComponent:IsCleared() end


---@class UNG_EnhancedInputLocalPlayerSubsystem : UEnhancedInputLocalPlayerSubsystem
local UNG_EnhancedInputLocalPlayerSubsystem = {}


---@class UNG_EnvQueryContext_Location : UEnvQueryContext
local UNG_EnvQueryContext_Location = {}


---@class UNG_EnvQueryGenerator_NGCharacterOfClass : UEnvQueryGenerator
---@field SearchedActorClass TSubclassOf<ANG_Character>
---@field GenerateOnlyAliveActors FAIDataProviderBoolValue
---@field GenerateOnlyActorsInRadius FAIDataProviderBoolValue
---@field SearchRadius FAIDataProviderFloatValue
---@field SearchCenter TSubclassOf<UEnvQueryContext>
local UNG_EnvQueryGenerator_NGCharacterOfClass = {}



---@class UNG_EnvQueryGenerator_TowardsContext2D : UEnvQueryGenerator
---@field Source TSubclassOf<UEnvQueryContext>
---@field Target TSubclassOf<UEnvQueryContext>
---@field Distance FAIDataProviderFloatValue
local UNG_EnvQueryGenerator_TowardsContext2D = {}



---@class UNG_EnvQueryTest_Group_LineOfSight : UEnvQueryTest
---@field UseFriendlies boolean
local UNG_EnvQueryTest_Group_LineOfSight = {}



---@class UNG_EnvironmentSimulationComponent : UActorComponent
---@field TrackedPositions TArray<FVector2D>
---@field BrushSizes TArray<float>
---@field DefaultBrushSize float
---@field Velocities TArray<FLinearColor>
---@field bIsEnabled boolean
---@field TrackingDistance float
local UNG_EnvironmentSimulationComponent = {}



---@class UNG_ExpressionsView : UCommonUserWidget
---@field Widgets TArray<UUserWidget>
---@field NeedsPositioning boolean
---@field Offset float
local UNG_ExpressionsView = {}



---@class UNG_FloatingDamageWidgetComponent : UWidgetComponent
local UNG_FloatingDamageWidgetComponent = {}

---@param Damage float
---@param Tags FGameplayTagContainer
function UNG_FloatingDamageWidgetComponent:SetDamageText(Damage, Tags) end


---@class UNG_GameInstance : UGameInstance
---@field LevelData UDataTable
---@field OnLevelPreLoad FNG_GameInstanceOnLevelPreLoad
---@field OnLevelHidden FNG_GameInstanceOnLevelHidden
---@field OnLevelPostLoad FNG_GameInstanceOnLevelPostLoad
---@field OnLevelStarted FNG_GameInstanceOnLevelStarted
---@field OnLevelCompleted FNG_GameInstanceOnLevelCompleted
---@field OnNPCSpawned FNG_GameInstanceOnNPCSpawned
---@field OnNPCDespawned FNG_GameInstanceOnNPCDespawned
---@field OnNPCAggroed FNG_GameInstanceOnNPCAggroed
---@field OnNPCDeAggroed FNG_GameInstanceOnNPCDeAggroed
---@field OnNPCDeath FNG_GameInstanceOnNPCDeath
---@field OnPlayerAdded FNG_GameInstanceOnPlayerAdded
---@field OnPlayerRemoved FNG_GameInstanceOnPlayerRemoved
---@field OnSpawnsInitialized FNG_GameInstanceOnSpawnsInitialized
---@field OnSaveRunStarted FNG_GameInstanceOnSaveRunStarted
---@field FromTutorial boolean
---@field OnReadyUpGate_Started FNG_GameInstanceOnReadyUpGate_Started
---@field OnReadyUpGate_Finished FNG_GameInstanceOnReadyUpGate_Finished
---@field OnReadyUpGate_EndTimeChanged FNG_GameInstanceOnReadyUpGate_EndTimeChanged
---@field OnReadyUpGate_PlayerReady FNG_GameInstanceOnReadyUpGate_PlayerReady
---@field RunEndedWidget UCommonActivatableWidget
---@field BuildVersionWidget UCommonActivatableWidget
---@field GlobalColorCollectionMap TMap<FName, FLinearColor>
local UNG_GameInstance = {}

function UNG_GameInstance:ResetRunEndedWidgets() end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function UNG_GameInstance:HandleLevelPreLoad(CurrentLevel, NextLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_GameInstance:HandleLevelPostLoad(CurrentLevel) end
function UNG_GameInstance:HandleInvalidSessionAccepted() end
function UNG_GameInstance:GetPlayers() end
function UNG_GameInstance:ForceCrash() end
function UNG_GameInstance:CreateRunEndedWidget() end


---@class UNG_GameSettingCollection : UGameSettingCollection
local UNG_GameSettingCollection = {}

function UNG_GameSettingCollection:ResetToDefaults() end


---@class UNG_GameSettingKeybind : UGameSetting
local UNG_GameSettingKeybind = {}


---@class UNG_GameSettingListEntrySetting_Discrete : UGameSettingListEntry_Setting
---@field OnRefreshed FNG_GameSettingListEntrySetting_DiscreteOnRefreshed
---@field DiscreteSetting UGameSettingValueDiscrete
---@field Rotator_SettingValue UGameSettingRotator
---@field Options TArray<FText>
local UNG_GameSettingListEntrySetting_Discrete = {}

---@param Index int32
function UNG_GameSettingListEntrySetting_Discrete:SetSelectedOptionIndex(Index) end
function UNG_GameSettingListEntrySetting_Discrete:GetSelectedOptionIndex() end
function UNG_GameSettingListEntrySetting_Discrete:GetOptions() end


---@class UNG_GameSettingListEntrySetting_Keybind : UGameSettingListEntry_Setting
---@field OnReady FNG_GameSettingListEntrySetting_KeybindOnReady
---@field KeySetting UNG_GameSettingKeybind
local UNG_GameSettingListEntrySetting_Keybind = {}

function UNG_GameSettingListEntrySetting_Keybind:GetIsGamepad() end
function UNG_GameSettingListEntrySetting_Keybind:GetInputTag() end
function UNG_GameSettingListEntrySetting_Keybind:GetHelpText() end


---@class UNG_GameSettingRegistry : UGameSettingRegistry
---@field GameplaySettings UGameSettingCollection
---@field VideoSettings UGameSettingCollection
---@field AudioSettings UGameSettingCollection
---@field GamepadSettings UGameSettingCollection
---@field MouseAndKeyboardSettings UGameSettingCollection
---@field AccessibilitySettings UGameSettingCollection
local UNG_GameSettingRegistry = {}



---@class UNG_GameSettingValueDiscreteDynamic_Bool : UGameSettingValueDiscreteDynamic_Bool
local UNG_GameSettingValueDiscreteDynamic_Bool = {}


---@class UNG_GameSettingValueDiscreteDynamic_EnumColor : UGameSettingValueDiscreteDynamic_Enum
local UNG_GameSettingValueDiscreteDynamic_EnumColor = {}


---@class UNG_GameSettingValueWindowMode : UGameSettingValueDiscreteDynamic_Enum
local UNG_GameSettingValueWindowMode = {}


---@class UNG_GameUIManagerSubsystem : UGameInstanceSubsystem
---@field RootViewportLayouts TArray<FNG_RootViewportLayoutInfo>
---@field Settings UNG_UISettings
local UNG_GameUIManagerSubsystem = {}



---@class UNG_GameplayAbility : UGameplayAbility
---@field InputTag FGameplayTag
---@field ShowNumeric boolean
---@field Numeric int32
---@field ActivationPolicy ENG_AbilityActivationPolicy
---@field EnergyCost float
---@field Charges int32
---@field Cooldown float
---@field AbilityFatigueReceivedMultiplier float
---@field TempCooldownTags FGameplayTagContainer
---@field DynamicTagContainer FGameplayTagContainer
---@field ClientActivatedAbilityAt float
---@field ActivatedAbilityAt float
---@field DynamicActivationOwnedTagContainer FGameplayTagContainer
local UNG_GameplayAbility = {}

---@param AbilityHit FNG_AbilityHit
function UNG_GameplayAbility:RegisterAbilityHit(AbilityHit) end
function UNG_GameplayAbility:OnAvatarSet() end
---@param AbilityHit FNG_AbilityHit
function UNG_GameplayAbility:OnAbilityHit(AbilityHit) end
function UNG_GameplayAbility:K2_OnAbilityRemoved() end
function UNG_GameplayAbility:K2_OnAbilityAdded() end
---@param Branches ENG_CommitOrEnd
function UNG_GameplayAbility:K2_CommitOrEndAbility(Branches) end
---@param TargetData FGameplayAbilityTargetDataHandle
---@param GameplayEffectClass TSubclassOf<UGameplayEffect>
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
---@param GameplayEffectLevel int32
---@param Stacks int32
function UNG_GameplayAbility:K2_ApplyGameplayEffectToFilteredTarget(TargetData, GameplayEffectClass, HostileTargets, FriendlyTargets, NeutralTargets, SelfFilter, GameplayEffectLevel, Stacks) end
---@param EffectSpecHandle FGameplayEffectSpecHandle
---@param TargetData FGameplayAbilityTargetDataHandle
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
function UNG_GameplayAbility:K2_ApplyGameplayEffectSpecToFilteredTarget(EffectSpecHandle, TargetData, HostileTargets, FriendlyTargets, NeutralTargets, SelfFilter) end
---@param Actor AActor
---@param InCooldownTag FGameplayTag
---@param AbilityClass TSubclassOf<UNG_GameplayAbility>
function UNG_GameplayAbility:GetRemainingChargesForActor(Actor, InCooldownTag, AbilityClass) end
function UNG_GameplayAbility:GetNGCharacter() end
---@param Actor AActor
---@param AbilityClass TSubclassOf<UNG_GameplayAbility>
function UNG_GameplayAbility:GetMaxChargesForActor(Actor, AbilityClass) end
function UNG_GameplayAbility:GetGrantedByActiveGameplayEffectHandle() end
function UNG_GameplayAbility:GetCooldown() end
---@param AvatarActor AActor
function UNG_GameplayAbility:GetBaseEnergyCost(AvatarActor) end
---@param Branches ENG_IsValid
function UNG_GameplayAbility:GetAvatarAsCharacter(Branches) end
function UNG_GameplayAbility:GetActivationOwnedTags() end
function UNG_GameplayAbility:GetAbilityTags() end
function UNG_GameplayAbility:GetAbilitySystemComponent() end
function UNG_GameplayAbility:GetAbilityHandle() end
function UNG_GameplayAbility:GetAbilityCDO() end
---@param EffectContext FGameplayEffectContextHandle
function UNG_GameplayAbility:EffectCausedByThisAbilityClass(EffectContext) end
function UNG_GameplayAbility:ClearDynamicTags() end
---@param BaseEnergyCost float
function UNG_GameplayAbility:ApplyAbilityEnergyCost(BaseEnergyCost) end
---@param TagContainer FGameplayTagContainer
function UNG_GameplayAbility:AddSingleActivationOwnedTags(TagContainer) end
function UNG_GameplayAbility:AbilityTargetDataFromOwner() end


---@class UNG_GameplayAbility_Jump : UNG_GameplayAbility
local UNG_GameplayAbility_Jump = {}

function UNG_GameplayAbility_Jump:CharacterJumpStop() end
function UNG_GameplayAbility_Jump:CharacterJumpStart() end


---@class UNG_GameplayCueManager : UGameplayCueManager
local UNG_GameplayCueManager = {}


---@class UNG_GameplayEffectUIData : UGameplayEffectUIData
---@field Description FText
---@field SoftIconPtr TSoftObjectPtr<UTexture2D>
local UNG_GameplayEffectUIData = {}



---@class UNG_GameplayEffect_Death_CharacterReset : UGameplayEffect
local UNG_GameplayEffect_Death_CharacterReset = {}


---@class UNG_GameplayEffect_Disconnected : UGameplayEffect
local UNG_GameplayEffect_Disconnected = {}


---@class UNG_GameplayEffect_EnergyRegenBlock : UGameplayEffect
local UNG_GameplayEffect_EnergyRegenBlock = {}


---@class UNG_GameplayEffect_FatigueArmor : UGameplayEffect
local UNG_GameplayEffect_FatigueArmor = {}


---@class UNG_GameplayEffect_GiveBlood : UGameplayEffect
local UNG_GameplayEffect_GiveBlood = {}


---@class UNG_GameplayEffect_InCombat : UGameplayEffect
local UNG_GameplayEffect_InCombat = {}


---@class UNG_GameplayEffect_LoadingLevel : UGameplayEffect
local UNG_GameplayEffect_LoadingLevel = {}


---@class UNG_GameplayEffect_MovementSpeed : UGameplayEffect
local UNG_GameplayEffect_MovementSpeed = {}


---@class UNG_GameplayEffect_MovementSpeed_Debug : UGameplayEffect
local UNG_GameplayEffect_MovementSpeed_Debug = {}


---@class UNG_GameplayEffect_NPC_Death_Dead : UGameplayEffect
local UNG_GameplayEffect_NPC_Death_Dead = {}


---@class UNG_GameplayEffect_NPC_Death_Dying : UGameplayEffect
local UNG_GameplayEffect_NPC_Death_Dying = {}


---@class UNG_GameplayEffect_NPC_Stats : UGameplayEffect
local UNG_GameplayEffect_NPC_Stats = {}


---@class UNG_GameplayEffect_PlayerLevelReset : UGameplayEffect
local UNG_GameplayEffect_PlayerLevelReset = {}


---@class UNG_GameplayEffect_Revive : UGameplayEffect
local UNG_GameplayEffect_Revive = {}


---@class UNG_GameplayEffect_Revive_GracePeriod : UGameplayEffect
local UNG_GameplayEffect_Revive_GracePeriod = {}


---@class UNG_GameplayEffect_SimpleDamage : UGameplayEffect
local UNG_GameplayEffect_SimpleDamage = {}


---@class UNG_GameplaySettings : UDeveloperSettings
---@field DefaultPortalClass TSoftClassPtr<ANG_Portal>
---@field DefaultDamageEffect TSubclassOf<UGameplayEffect>
---@field BloodRequiredToLevel float
---@field AttributePointsPerLevel int32
---@field EnemyOnEnemyDamageScalar float
---@field EnemyTypeScaling TMap<FGameplayTag, FNG_CharacterScaling>
---@field InCombatSpreadRadius float
---@field SummonAggroMultiplier float
---@field AggroSelectionCutOff float
---@field UseActOfAggressionAsCombatIndicator boolean
---@field EventRoomTags FGameplayTagContainer
---@field LevelData TSoftObjectPtr<UDataTable>
---@field EventData TSoftObjectPtr<UDataTable>
---@field EnemyData TSoftObjectPtr<UDataTable>
---@field LootData TSoftObjectPtr<UDataTable>
---@field QuestEventData TSoftObjectPtr<UDataTable>
---@field PlayerClassEffect TSubclassOf<UGameplayEffect>
---@field PlayerWeaponEffect TSubclassOf<UGameplayEffect>
---@field DefaultWeapon TSoftObjectPtr<UNG_TreeItemAsset>
---@field DefaultClass TSoftObjectPtr<UNG_ClassAsset>
---@field CinematicTexture TSoftObjectPtr<UBinkMediaTexture>
---@field CinematicMediaPlayer TSoftObjectPtr<UBinkMediaPlayer>
---@field DefaultProgressionTags TMap<FGameplayTag, int32>
---@field DefaultDefensiveAbility TSubclassOf<UNG_GameplayAbility>
---@field DefaultBlockAbility TSubclassOf<UNG_GameplayAbility>
---@field GlobalParameterCollection TSoftObjectPtr<UMaterialParameterCollection>
---@field TagToParameterNameMap TMap<FGameplayTag, FName>
---@field AIMovingTargetClass TSubclassOf<ANG_AI_MovingTarget>
---@field AIMovingTargetPoolSize int32
---@field AI_MoveToTargetQueryTemplate TSoftObjectPtr<UEnvQuery>
---@field AvailableBlessings TMap<FGameplayTag, FNG_AvailableBlessings>
---@field BloodPouchClass TSoftClassPtr<ANG_BloodPouch>
---@field Awareness_Always TArray<TSoftObjectPtr<UNG_AwarenessAsset>>
---@field Awareness_Majin TArray<TSoftObjectPtr<UNG_AwarenessAsset>>
---@field Awareness_Attaresh TArray<TSoftObjectPtr<UNG_AwarenessAsset>>
---@field Awareness_Keeper TArray<TSoftObjectPtr<UNG_AwarenessAsset>>
---@field Awareness_ExtraCurse TSoftObjectPtr<UNG_AwarenessAsset>
---@field FallbackPlayerMaterial TSoftObjectPtr<UMaterialInterface>
---@field FallbackPlayerColor FLinearColor
---@field PlayerColorSetups TArray<FNG_PlayerColorSetup>
local UNG_GameplaySettings = {}

---@param PlayerColor ENG_PlayerColor
function UNG_GameplaySettings:GetPlayerColor(PlayerColor) end
function UNG_GameplaySettings:Get() end


---@class UNG_GameplayTask_ApplyRadialRootMotion : UGameplayTask
---@field Location FVector
---@field LocationActor AActor
---@field Strength float
---@field Duration float
---@field Radius float
---@field bIsPush boolean
---@field bIsAdditive boolean
---@field bNoZForce boolean
---@field StrengthDistanceFalloff UCurveFloat
---@field StrengthOverTime UCurveFloat
---@field bUseFixedWorldDirection boolean
---@field FixedWorldDirection FRotator
---@field FinishVelocityMode ERootMotionFinishVelocityMode
---@field FinishSetVelocity FVector
---@field FinishClampVelocity float
---@field TeamFilter TArray<ETeamAttitude::Type>
---@field SelfFilter ETargetDataFilterSelf::Type
---@field IgnoreTags FGameplayTagContainer
---@field CharacterRootMotionIDMap TMap<AActor, uint16>
local UNG_GameplayTask_ApplyRadialRootMotion = {}

---@param TaskOwner TScriptInterface<IGameplayTaskOwnerInterface>
---@param Location FVector
---@param LocationActor AActor
---@param Strength float
---@param Duration float
---@param Radius float
---@param bIsPush boolean
---@param bIsAdditive boolean
---@param bNoZForce boolean
---@param StrengthDistanceFalloff UCurveFloat
---@param StrengthOverTime UCurveFloat
---@param bUseFixedWorldDirection boolean
---@param FixedWorldDirection FRotator
---@param VelocityOnFinishMode ERootMotionFinishVelocityMode
---@param SetVelocityOnFinish FVector
---@param ClampVelocityOnFinish float
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
---@param IgnoreTags FGameplayTagContainer
---@param Priority uint8
function UNG_GameplayTask_ApplyRadialRootMotion:ApplyRadialRootMotion(TaskOwner, Location, LocationActor, Strength, Duration, Radius, bIsPush, bIsAdditive, bNoZForce, StrengthDistanceFalloff, StrengthOverTime, bUseFixedWorldDirection, FixedWorldDirection, VelocityOnFinishMode, SetVelocityOnFinish, ClampVelocityOnFinish, HostileTargets, FriendlyTargets, NeutralTargets, SelfFilter, IgnoreTags, Priority) end


---@class UNG_GlobalWindComponent : UActorComponent
---@field WindMaterialCollection UMaterialParameterCollection
---@field WindData FNG_WindData
---@field WindDataOverride FNG_WindData
local UNG_GlobalWindComponent = {}

---@param NewWindData FNG_WindData
---@param DisableOverride boolean
function UNG_GlobalWindComponent:SetWindData(NewWindData, DisableOverride) end
---@param NewOverrideWindData FNG_WindData
function UNG_GlobalWindComponent:SetOverrideWindData(NewOverrideWindData) end
function UNG_GlobalWindComponent:ResetWindData() end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_GlobalWindComponent:OnLevelLoaded(CurrentLevel) end
function UNG_GlobalWindComponent:GetWindForce() end
function UNG_GlobalWindComponent:GetWindData() end


---@class UNG_HUDLayout : UCommonUserWidget
local UNG_HUDLayout = {}

---@param InteractionDuration float
function UNG_HUDLayout:UpdateInteractionTimer(InteractionDuration) end
function UNG_HUDLayout:StopInteractionTimer() end
---@param InteractionDuration float
function UNG_HUDLayout:StartInteractionTimer(InteractionDuration) end
---@param Reward UNG_RewardWrapper
function UNG_HUDLayout:ShowReward(Reward) end
---@param Message FText
function UNG_HUDLayout:ShowOnScreenMessage(Message) end
---@param InteractionDuration float
---@param Text FText
---@param Description FText
---@param OptionalObject1 UObject
---@param OptionalObject2 UObject
---@param Level int32
function UNG_HUDLayout:ShowInteractionPrompt(InteractionDuration, Text, Description, OptionalObject1, OptionalObject2, Level) end
function UNG_HUDLayout:HideInteractionPrompt() end


---@class UNG_HealingCalculation : UGameplayEffectExecutionCalculation
local UNG_HealingCalculation = {}


---@class UNG_HealingEventData : UObject
---@field HealingAmount float
---@field HealthBefore float
---@field HealthAfter float
---@field OverHealing float
local UNG_HealingEventData = {}



---@class UNG_HealthBarComponent : UWidgetComponent
---@field HealthBarWidget UNG_HealthBarWidget
local UNG_HealthBarComponent = {}

function UNG_HealthBarComponent:TryInitHealthBar() end
---@param InForceShow boolean
function UNG_HealthBarComponent:SetForceShow(InForceShow) end
---@param Owner AActor
---@param TargetedBy AActor
function UNG_HealthBarComponent:OnOwnerTargetedByChanged(Owner, TargetedBy) end
---@param Damage FNG_DamageEvent
function UNG_HealthBarComponent:HandlePlayerDamageReceived(Damage) end


---@class UNG_HealthBarWidget : UCommonUserWidget
---@field AttitudeTowardsPlayer ETeamAttitude::Type
---@field HitDamageEventUpdateFrequency float
---@field DotDamageEventUpdateFrequency float
local UNG_HealthBarWidget = {}

---@param OldAttitude ETeamAttitude::Type
---@param NewAttitude ETeamAttitude::Type
function UNG_HealthBarWidget:OnAttitudeChanged(OldAttitude, NewAttitude) end
---@param Character ANG_Character
function UNG_HealthBarWidget:Init(Character) end
---@param DamageDealt FNG_DamageEvent
function UNG_HealthBarWidget:DamageReceived(DamageDealt) end


---@class UNG_HitboxAnimNotifyState : UAnimNotifyState
---@field DrawDebug boolean
---@field Capsules TArray<FCapsuleData>
---@field OverlapCooldown float
local UNG_HitboxAnimNotifyState = {}

---@param MeshComp UMeshComponent
---@param Tag FName
function UNG_HitboxAnimNotifyState:RemoveAllCollidersWithTag(MeshComp, Tag) end
---@param MeshComp UMeshComponent
---@param MeshComps TArray<UNG_HitboxComponent>
function UNG_HitboxAnimNotifyState:GetSpawnedColliders(MeshComp, MeshComps) end
---@param MeshComp UMeshComponent
---@param Tag FName
---@param MeshComps TArray<UNG_HitboxComponent>
function UNG_HitboxAnimNotifyState:GetCollidersWithTag(MeshComp, Tag, MeshComps) end


---@class UNG_HitboxComponent : UCapsuleComponent
---@field ActorsHit TMap<AActor, double>
---@field OverlapCooldown float
local UNG_HitboxComponent = {}



---@class UNG_HitreactComponent : UPhysicalAnimationComponent
---@field JiggleRootBones TArray<FName>
---@field IgnoreBones TArray<FName>
---@field IsEnabled boolean
---@field SkeletalMesh USkeletalMeshComponent
local UNG_HitreactComponent = {}

---@param DamageReceived FNG_DamageEvent
---@param SourceActor AActor
function UNG_HitreactComponent:Player_HandleDamageReceived(DamageReceived, SourceActor) end
---@param Damage FNG_DamageEvent
function UNG_HitreactComponent:NPC_HandleDamageReceived(Damage) end
---@param Impulse FVector
---@param InDuration float
---@param InBlendWeight float
function UNG_HitreactComponent:HitReact(Impulse, InDuration, InBlendWeight) end
---@param Pawn APawn
---@param OldController AController
---@param NewController AController
function UNG_HitreactComponent:HandlePlayerControllerChanged(Pawn, OldController, NewController) end


---@class UNG_InputActionWidget : UCommonUserWidget
---@field InputTextBlock URichTextBlock
---@field InputAction UInputAction
local UNG_InputActionWidget = {}

---@param Override boolean
---@param IsHoldAction boolean
function UNG_InputActionWidget:SetOverrideIsHoldAction(Override, IsHoldAction) end
---@param InInputAction UInputAction
function UNG_InputActionWidget:SetInputAction(InInputAction) end


---@class UNG_InputComponent : UEnhancedInputComponent
local UNG_InputComponent = {}


---@class UNG_InputConfig : UDataAsset
---@field NativeInputActions TArray<FNG_InputAction>
---@field AbilityInputActions TArray<FNG_InputAction>
local UNG_InputConfig = {}



---@class UNG_InputModifier_GamepadCameraInversion : UInputModifier
local UNG_InputModifier_GamepadCameraInversion = {}


---@class UNG_InputModifier_GamepadSensitivityScalar : UInputModifier
local UNG_InputModifier_GamepadSensitivityScalar = {}


---@class UNG_InputModifier_MouseCameraInversion : UInputModifier
local UNG_InputModifier_MouseCameraInversion = {}


---@class UNG_InputModifier_MouseSensitivityScalar : UInputModifier
local UNG_InputModifier_MouseSensitivityScalar = {}


---@class UNG_InputSettings : UDeveloperSettings
---@field UIMappingContext TSoftObjectPtr<UInputMappingContext>
---@field DefaultMappingContexts TArray<FDefaultContextSetting>
---@field SpectatorMappingContext TSoftObjectPtr<UInputMappingContext>
---@field AdvancedNumbersInputAction TSoftObjectPtr<UInputAction>
local UNG_InputSettings = {}



---@class UNG_InputTrigger_DelayedStartHoldAndRelease : UInputTriggerTimedBase
---@field DelayBeforeStart float
local UNG_InputTrigger_DelayedStartHoldAndRelease = {}



---@class UNG_InventoryItemAsset : UNG_BaseItemAsset
---@field IdentifierTag FGameplayTag
local UNG_InventoryItemAsset = {}



---@class UNG_InverseSourceNormalizedHealthModCalc : UGameplayModMagnitudeCalculation
local UNG_InverseSourceNormalizedHealthModCalc = {}


---@class UNG_ItemAsset : UNG_BaseItemAsset
---@field PrayerTag FGameplayTag
---@field ItemRarity EItemRarity
---@field Price int32
---@field UnlockedTag FGameplayTag
---@field DropRequirements FGameplayTagRequirements
---@field bCanDrop boolean
---@field GameplayEffect TSubclassOf<UNG_Item_GameplayEffect>
---@field BurstGameplayCueTag FGameplayTag
---@field WeaponSwingGameplayCueTag FGameplayTag
local UNG_ItemAsset = {}

function UNG_ItemAsset:GetFirstGrantedAbilityEnergyCost() end
function UNG_ItemAsset:GetFirstGrantedAbilityCooldown() end


---@class UNG_ItemBlueprintFunctionLibrary : UBlueprintFunctionLibrary
local UNG_ItemBlueprintFunctionLibrary = {}

---@param PlayerState ANG_PlayerState
---@param Array TArray<UNG_ItemAsset>
function UNG_ItemBlueprintFunctionLibrary:SortItems(PlayerState, Array) end
---@param Instigator AActor
---@param RequireTags FGameplayTagContainer
---@param IgnoreTags FGameplayTagContainer
---@param CanDropOnly boolean
---@param UseItemRarity boolean
function UNG_ItemBlueprintFunctionLibrary:GetRandomItem(Instigator, RequireTags, IgnoreTags, CanDropOnly, UseItemRarity) end
---@param Instigator AActor
---@param RequireTags FGameplayTagContainer
---@param IgnoreTags FGameplayTagContainer
---@param CanDropOnly boolean
---@param IgnoreDropAndProgressionRequirements boolean
function UNG_ItemBlueprintFunctionLibrary:GetItems(Instigator, RequireTags, IgnoreTags, CanDropOnly, IgnoreDropAndProgressionRequirements) end
---@param Name FName
---@param Branches ENG_IsValid
function UNG_ItemBlueprintFunctionLibrary:GetItemFromName(Name, Branches) end
---@param Tag FGameplayTag
---@param Branches ENG_IsValid
function UNG_ItemBlueprintFunctionLibrary:GetItemAssetFromProgressionTag(Tag, Branches) end
---@param Tag FGameplayTag
---@param Branches ENG_IsValid
function UNG_ItemBlueprintFunctionLibrary:GetInventoryItemAssetFromTag(Tag, Branches) end
---@param Instigator AActor
---@param Items TArray<UNG_ItemAsset>
function UNG_ItemBlueprintFunctionLibrary:FilterItemsByDropRequirements(Instigator, Items) end


---@class UNG_Item_GameplayEffect : UGameplayEffect
local UNG_Item_GameplayEffect = {}


---@class UNG_KeyRebindListenerWidget : UNG_CommonActivatableWidget
---@field Text_Status UCommonRichTextBlock
---@field KeyIcon UNG_KeybindingInputWidget
---@field Button_Confirm UNG_CommonButtonBase
---@field Button_Decline UNG_CommonButtonBase
local UNG_KeyRebindListenerWidget = {}

function UNG_KeyRebindListenerWidget:OnDeclineClicked() end
function UNG_KeyRebindListenerWidget:OnConfirmClicked() end


---@class UNG_KeyRebindListenerWidgetGamepad : UNG_CommonActivatableWidget
---@field ReservedKeys TArray<FKey>
---@field Text_Status UCommonRichTextBlock
---@field KeyIcon UNG_KeybindingInputWidget
---@field Button_Confirm UNG_CommonButtonBase
---@field Button_Decline UNG_CommonButtonBase
local UNG_KeyRebindListenerWidgetGamepad = {}

function UNG_KeyRebindListenerWidgetGamepad:OnDeclineClicked() end
function UNG_KeyRebindListenerWidgetGamepad:OnConfirmClicked() end


---@class UNG_KeybindingInputWidget : UNG_CommonActionWidget
---@field InputMappingContext UInputMappingContext
---@field InputType ECommonInputType
---@field ImageSize FDeprecateSlateVector2D
---@field CurrentKey FKey
local UNG_KeybindingInputWidget = {}

---@param InKey FKey
---@param InAction UInputAction
function UNG_KeybindingInputWidget:SetKey(InKey, InAction) end


---@class UNG_LevelLoadingScreenWidget : UUserWidget
---@field LevelData FNG_LevelDataStruct
local UNG_LevelLoadingScreenWidget = {}

function UNG_LevelLoadingScreenWidget:K2_OnDeactivated() end
function UNG_LevelLoadingScreenWidget:K2_OnActivated() end


---@class UNG_ListView : UListView
local UNG_ListView = {}


---@class UNG_LoadingScreenManager : UGameInstanceSubsystem
---@field LoadingScreenVisibilityChanged FNG_LoadingScreenManagerLoadingScreenVisibilityChanged
---@field bCurrentlyShowingLoadingScreen boolean
---@field Settings UNG_LoadingScreenSettings
---@field LoadingScreenWidget UNG_LoadingScreenWidget
---@field LevelLoadingScreenWidget UNG_LevelLoadingScreenWidget
local UNG_LoadingScreenManager = {}



---@class UNG_LoadingScreenSettings : UDeveloperSettingsBackedByCVars
---@field LoadingScreenWidget FSoftClassPath
---@field LevelLoadingScreenWidget FSoftClassPath
---@field LoadingScreenZOrder int32
---@field HoldLoadingScreenAdditionalSecs float
---@field LoadingScreenHeartbeatHangDuration float
---@field bShowLoadingScreenInEditor boolean
---@field Tips TArray<FNG_LoadingScreenTipItem>
local UNG_LoadingScreenSettings = {}

function UNG_LoadingScreenSettings:GetHoldLoadingScreenAdditionalSecs() end
function UNG_LoadingScreenSettings:GetFilteredLoadingScreenTips() end


---@class UNG_LoadingScreenTip : UNG_CommonActivatableWidget
---@field Text_Title UCommonTextBlock
---@field RichText_Description UCommonRichTextBlock
local UNG_LoadingScreenTip = {}



---@class UNG_LoadingScreenWidget : UUserWidget
---@field CompilingShadersText UCommonTextBlock
---@field NumShadersText UCommonTextBlock
---@field TotalNumShaders int32
---@field NormalizedShaderProgress float
local UNG_LoadingScreenWidget = {}

function UNG_LoadingScreenWidget:K2_OnDeactivated() end
function UNG_LoadingScreenWidget:K2_OnActivated() end


---@class UNG_LocalPlayer : ULocalPlayer
local UNG_LocalPlayer = {}

function UNG_LocalPlayer:GetRootUILayout() end
function UNG_LocalPlayer:GetLocalSettings() end
---@param InPlayerState ANG_PlayerState
function UNG_LocalPlayer:GetLocalPlayerFromState(InPlayerState) end
---@param InPlayerCharacter ANG_Player_Character
function UNG_LocalPlayer:GetLocalPlayerFromCharacter(InPlayerCharacter) end
---@param InPlayerController ANG_PlayerController
function UNG_LocalPlayer:GetLocalPlayer(InPlayerController) end


---@class UNG_LootSettings : UDeveloperSettingsBackedByCVars
---@field Common float
---@field Rare float
---@field Legendary float
local UNG_LootSettings = {}

---@param Rarities TSet<EItemRarity>
function UNG_LootSettings:GetRandomRarityOfSubset(Rarities) end
function UNG_LootSettings:GetRandomRarity() end


---@class UNG_MathBlueprintLibrary : UBlueprintFunctionLibrary
local UNG_MathBlueprintLibrary = {}

---@param FloatArray TArray<float>
---@param Sum float
---@param EntriesToSum int32
function UNG_MathBlueprintLibrary:SumOfFloatArray(FloatArray, Sum, EntriesToSum) end
---@param FloatArray TArray<float>
---@param Index int32
function UNG_MathBlueprintLibrary:GetWeightedRandomIndex(FloatArray, Index) end
---@param FloatArray TArray<float>
---@param Index int32
---@param Value float
function UNG_MathBlueprintLibrary:GetWeightedIndexOfFloatArray(FloatArray, Index, Value) end
---@param Structs TArray<FNG_MovementSpeedOverrides>
---@param Index int32
function UNG_MathBlueprintLibrary:GetRandomIndexOfMovementSpeedOverride(Structs, Index) end
---@param BaseRotation FRotator
---@param Direction FVector
function UNG_MathBlueprintLibrary:Get2DCardinalDirection(BaseRotation, Direction) end
---@param Text FText
---@param Player AActor
---@param Level int32
---@param CurveTable UCurveTable
function UNG_MathBlueprintLibrary:FormatMathText(Text, Player, Level, CurveTable) end
---@param A int32
---@param B int32
---@param Operator ENG_NumericCompare
function UNG_MathBlueprintLibrary:CompareInt(A, B, Operator) end


---@class UNG_MeshSpawnNotify : UAnimNotifyState
---@field StaticMesh UStaticMesh
---@field Socket FName
---@field Offset FTransform
---@field DetachTime float
---@field PrimitiveDataCurves TMap<int32, UCurveFloat>
---@field NiagaraEffects TArray<FNG_MeshNotifyStateNiagaraEffect>
local UNG_MeshSpawnNotify = {}



---@class UNG_MessageSubsystem : UGameInstanceSubsystem
local UNG_MessageSubsystem = {}

---@param Channel FGameplayTag
---@param Attribute FGameplayAttribute
function UNG_MessageSubsystem:BroadcastMessage(Channel, Attribute) end


---@class UNG_ModCalc_TotalAttributes : UGameplayModMagnitudeCalculation
local UNG_ModCalc_TotalAttributes = {}


---@class UNG_MotionWarpingController : UAnimNotifyState_MotionWarping
local UNG_MotionWarpingController = {}


---@class UNG_MultiplayerSessionSubsystem : UGameInstanceSubsystem
---@field MultiplayerOnLoginComplete FNG_MultiplayerSessionSubsystemMultiplayerOnLoginComplete
---@field InvalidSessionInviteAccepted FNG_MultiplayerSessionSubsystemInvalidSessionInviteAccepted
local UNG_MultiplayerSessionSubsystem = {}

function UNG_MultiplayerSessionSubsystem:StartSession() end
function UNG_MultiplayerSessionSubsystem:ShowInviteUI() end
---@param LoginStatus FBlueprintLoginStatus
---@param Status FString
function UNG_MultiplayerSessionSubsystem:LoginStatusToString(LoginStatus, Status) end
---@param SessionResult FBlueprintSessionResult
function UNG_MultiplayerSessionSubsystem:JoinSession(SessionResult) end
---@param PlayerController APlayerController
function UNG_MultiplayerSessionSubsystem:IsLoggedIn(PlayerController) end
function UNG_MultiplayerSessionSubsystem:HasValidSession() end
---@param World UWorld
---@param Driver UNetDriver
---@param State ENetworkLagState::Type
function UNG_MultiplayerSessionSubsystem:HandleNetworkLagStateChanged(World, Driver, State) end
---@param World UWorld
---@param Driver UNetDriver
---@param Failure ENetworkFailure::Type
---@param Error FString
function UNG_MultiplayerSessionSubsystem:HandleNetworkFailureEvent(World, Driver, Failure, Error) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_MultiplayerSessionSubsystem:HandleLevelLoaded(CurrentLevel) end
function UNG_MultiplayerSessionSubsystem:EndSession() end
function UNG_MultiplayerSessionSubsystem:DestroySession() end
---@param NumConnections int32
function UNG_MultiplayerSessionSubsystem:CreateSession(NumConnections) end
function UNG_MultiplayerSessionSubsystem:AutoLogin() end


---@class UNG_NinjaMeshComponent : UStaticMeshComponent
---@field DynamicMaterial UMaterialInstanceDynamic
---@field TraceDistance float
local UNG_NinjaMeshComponent = {}



---@class UNG_PerformanceSettings : UDeveloperSettingsBackedByCVars
---@field PerPlatformSettings FPerPlatformSettings
local UNG_PerformanceSettings = {}



---@class UNG_PeriodicalAdditionalEffectsComponent : UGameplayEffectComponent
---@field bOnApplicationCopyDataFromOriginalSpec boolean
---@field OnPeriodicalExecutionGameplayEffects TArray<FConditionalGameplayEffect>
local UNG_PeriodicalAdditionalEffectsComponent = {}



---@class UNG_PlatformSpecificRenderingSettings : UPlatformSettings
---@field FramePacingMode ENG_FramePacingMode
---@field bSupportsGranularVideoQualitySettings boolean
local UNG_PlatformSpecificRenderingSettings = {}



---@class UNG_PlayMontageAndWaitForEvent : UAbilityTask
---@field OnCompleted FNG_PlayMontageAndWaitForEventOnCompleted
---@field OnBlendOut FNG_PlayMontageAndWaitForEventOnBlendOut
---@field OnInterrupted FNG_PlayMontageAndWaitForEventOnInterrupted
---@field OnCancelled FNG_PlayMontageAndWaitForEventOnCancelled
---@field EventReceived FNG_PlayMontageAndWaitForEventEventReceived
---@field MontageToPlay UAnimMontage
---@field EventTags FGameplayTagContainer
---@field Rate float
---@field StartSection FName
---@field AnimRootMotionTranslationScale float
---@field bStopWhenAbilityEnds boolean
---@field LessBlendOutTime float
---@field NetSyncType EN_AbilityTaskNetSyncType
---@field SyncPoint UAbilityTask_NetworkSyncPoint
---@field CachedEventTag FGameplayTag
---@field CachedPayload FGameplayEventData
local UNG_PlayMontageAndWaitForEvent = {}

---@param OwningAbility UGameplayAbility
---@param TaskInstanceName FName
---@param MontageToPlay UAnimMontage
---@param EventTags FGameplayTagContainer
---@param Rate float
---@param StartSection FName
---@param bStopWhenAbilityEnds boolean
---@param AnimRootMotionTranslationScale float
---@param LessBlendOutTime float
---@param NetSyncType EN_AbilityTaskNetSyncType
function UNG_PlayMontageAndWaitForEvent:PlayMontageAndWaitForEvent(OwningAbility, TaskInstanceName, MontageToPlay, EventTags, Rate, StartSection, bStopWhenAbilityEnds, AnimRootMotionTranslationScale, LessBlendOutTime, NetSyncType) end
function UNG_PlayMontageAndWaitForEvent:OnSyncPoint() end


---@class UNG_PlayerAttributeComponent : UNG_SharedAttributeComponent
---@field OnStatsChanged FNG_PlayerAttributeComponentOnStatsChanged
---@field OnRotationRateChanged FNG_PlayerAttributeComponentOnRotationRateChanged
---@field PlayerAttributeSet UNG_PlayerAttributeSet
local UNG_PlayerAttributeComponent = {}

function UNG_PlayerAttributeComponent:GetUtilityExtraCharges() end
function UNG_PlayerAttributeComponent:GetUtilityBaseLevel() end
function UNG_PlayerAttributeComponent:GetSwiftness() end
function UNG_PlayerAttributeComponent:GetStrength() end
function UNG_PlayerAttributeComponent:GetStamina() end
function UNG_PlayerAttributeComponent:GetSpecialExtraCharges() end
function UNG_PlayerAttributeComponent:GetSecondaryExtraCharges() end
function UNG_PlayerAttributeComponent:GetRotationRate() end
function UNG_PlayerAttributeComponent:GetResilience() end
function UNG_PlayerAttributeComponent:GetPrimaryAttackComboOffset() end
function UNG_PlayerAttributeComponent:GetPlayerStats() end
function UNG_PlayerAttributeComponent:GetMovementExtraCharges() end
function UNG_PlayerAttributeComponent:GetLuck() end
function UNG_PlayerAttributeComponent:GetIntelligence() end
function UNG_PlayerAttributeComponent:GetHealingExtraCharges() end
function UNG_PlayerAttributeComponent:GetFinesse() end
function UNG_PlayerAttributeComponent:GetFaith() end
function UNG_PlayerAttributeComponent:GetBloodReceivedScalar() end
---@param Actor AActor
function UNG_PlayerAttributeComponent:FindPlayerAttributeComponent(Actor) end


---@class UNG_PlayerAttributeSet : UNG_AttributeSet
---@field PrimaryAttackComboOffset FGameplayAttributeData
---@field SecondaryExtraCharges FGameplayAttributeData
---@field UtilityExtraCharges FGameplayAttributeData
---@field SpecialExtraCharges FGameplayAttributeData
---@field MovementExtraCharges FGameplayAttributeData
---@field HealingExtraCharges FGameplayAttributeData
---@field UtilityBaseLevel FGameplayAttributeData
---@field BloodReceivedScalar FGameplayAttributeData
---@field DynamicAttribute FGameplayAttributeData
---@field ProcChanceMultiplier FGameplayAttributeData
---@field Strength FGameplayAttributeData
---@field Faith FGameplayAttributeData
---@field Intelligence FGameplayAttributeData
---@field Resilience FGameplayAttributeData
---@field Stamina FGameplayAttributeData
---@field Swiftness FGameplayAttributeData
---@field Finesse FGameplayAttributeData
---@field Luck FGameplayAttributeData
---@field RotationRate FGameplayAttributeData
local UNG_PlayerAttributeSet = {}

---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_UtilityExtraCharges(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_UtilityBaseLevel(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Swiftness(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Strength(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Stamina(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_SpecialExtraCharges(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_SecondaryExtraCharges(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_RotationRate(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Resilience(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_ProcChanceMultiplier(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_PrimaryAttackComboOffset(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_MovementExtraCharges(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Luck(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Intelligence(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_HealingExtraCharges(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Finesse(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_Faith(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_DynamicAttribute(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_PlayerAttributeSet:OnRep_BloodReceivedScalar(OldValue) end


---@class UNG_PlayerJumpedEventData : UObject
---@field LaunchVelocity float
local UNG_PlayerJumpedEventData = {}



---@class UNG_PlayerLandedEventData : UObject
---@field LandingVelocity float
local UNG_PlayerLandedEventData = {}



---@class UNG_PlayerMappableKeyProfile : UPlayerMappableKeySettings
---@field InputDisplayName ENG_InputDisplayName
---@field InputCategory ENG_InputCategory
local UNG_PlayerMappableKeyProfile = {}



---@class UNG_PlayerNameComponent : UWidgetComponent
local UNG_PlayerNameComponent = {}

---@param ShowPlayerNames boolean
function UNG_PlayerNameComponent:HandleEnablePlayerNamesChanged(ShowPlayerNames) end


---@class UNG_PortalAppearanceCondition_SpawnerCleared : UNG_PortalCondition
---@field SpawnerToClear AActor
local UNG_PortalAppearanceCondition_SpawnerCleared = {}

---@param Spawner UNG_EnemySpawnerComponent
function UNG_PortalAppearanceCondition_SpawnerCleared:OnSpawnerCleared(Spawner) end


---@class UNG_PortalCondition : UNG_Condition
local UNG_PortalCondition = {}

function UNG_PortalCondition:GetPortalSpawner() end


---@class UNG_PrimaryUILayout : UCommonUserWidget
---@field HUD UNG_HUDLayout
---@field Layers TMap<FGameplayTag, UCommonActivatableWidgetContainerBase>
local UNG_PrimaryUILayout = {}

---@param LayerName FGameplayTag
function UNG_PrimaryUILayout:RemoveAllWidgetsFromLayer(LayerName) end
---@param LayerTag FGameplayTag
---@param LayerWidget UCommonActivatableWidgetContainerBase
function UNG_PrimaryUILayout:RegisterLayer(LayerTag, LayerWidget) end
---@param ActivatableWidget UCommonActivatableWidget
function UNG_PrimaryUILayout:FindAndRemoveWidgetFromLayer(ActivatableWidget) end


---@class UNG_ProgressionFunctionLibrary : UBlueprintFunctionLibrary
local UNG_ProgressionFunctionLibrary = {}

---@param WorldContextObject UObject
---@param QuestTag FGameplayTag
---@param RequiredValue int32
function UNG_ProgressionFunctionLibrary:PlayersAtQuestStep(WorldContextObject, QuestTag, RequiredValue) end
---@param WorldContextObject UObject
function UNG_ProgressionFunctionLibrary:PlayerNeedsToVisitBlacksmith(WorldContextObject) end
---@param PlayerState ANG_PlayerState
---@param ProgressionTag FGameplayTag
---@param Pending TMap<FGameplayTag, int32>
---@param PendingCount int32
---@param Unlocked TMap<FGameplayTag, int32>
---@param UnlockedCount int32
function UNG_ProgressionFunctionLibrary:GetProgressionUnlocks(PlayerState, ProgressionTag, Pending, PendingCount, Unlocked, UnlockedCount) end


---@class UNG_ProjectileMovementComponent : UProjectileMovementComponent
local UNG_ProjectileMovementComponent = {}

---@param Force FVector
function UNG_ProjectileMovementComponent:AddPendingForce(Force) end


---@class UNG_QuestAsset : UPrimaryDataAsset
---@field Type FPrimaryAssetType
---@field Name FText
---@field Description FText
---@field TagContainer FGameplayTagContainer
---@field OptionalQuestLogic TSoftClassPtr<UNG_QuestLogic>
---@field Parts TArray<FNG_QuestPart>
---@field IsEnabled boolean
local UNG_QuestAsset = {}



---@class UNG_QuestBlueprintLibrary : UBlueprintFunctionLibrary
local UNG_QuestBlueprintLibrary = {}

---@param PlayerState ANG_PlayerState
---@param Quest UNG_QuestAsset
---@param QuestPartTag FGameplayTag
---@param CurrentPartTagCount int32
---@param QuestIsStarted boolean
---@param QuestIsCompleted boolean
function UNG_QuestBlueprintLibrary:GetCurrentQuestProgress(PlayerState, Quest, QuestPartTag, CurrentPartTagCount, QuestIsStarted, QuestIsCompleted) end
---@param PlayerState ANG_PlayerState
function UNG_QuestBlueprintLibrary:GetActiveQuests(PlayerState) end


---@class UNG_QuestLogic : UObject
local UNG_QuestLogic = {}

---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
---@param PlayerState ANG_PlayerState
---@param Part FGameplayTag
function UNG_QuestLogic:OnPerPlayerLevelStartedForActivePart(GameMode, QuestAsset, CurrentLevel, PlayerState, Part) end
---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
---@param PlayerState ANG_PlayerState
---@param Part FGameplayTag
function UNG_QuestLogic:OnPerPlayerLevelCompletedForActivePart(GameMode, QuestAsset, CurrentLevel, PlayerState, Part) end
---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
function UNG_QuestLogic:OnGlobalLevelStarted(GameMode, QuestAsset, CurrentLevel) end
---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
function UNG_QuestLogic:OnGlobalLevelCompleted(GameMode, QuestAsset, CurrentLevel) end


---@class UNG_QuestSubsystem : UGameInstanceSubsystem
local UNG_QuestSubsystem = {}

---@param CurrentLevel FNG_LevelLoadingData
function UNG_QuestSubsystem:HandleLevelStarted(CurrentLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function UNG_QuestSubsystem:HandleLevelCompleted(CurrentLevel) end


---@class UNG_RagdollingComponent : UActorComponent
---@field bIsEnabled boolean
---@field RagdollDuration float
---@field DeathImpulseForce float
local UNG_RagdollingComponent = {}

function UNG_RagdollingComponent:Suspend() end
function UNG_RagdollingComponent:ForceBoneTransformsTick() end


---@class UNG_ReplicatedEffectStackCountComponent : UGameplayEffectComponent
---@field GameplayTag FGameplayTag
local UNG_ReplicatedEffectStackCountComponent = {}



---@class UNG_Reward : UObject
local UNG_Reward = {}

---@param Player ANG_Player_Character
---@param PendingRewardTags FGameplayTagContainer
---@param PendingRewardText FText
function UNG_Reward:ServerPreGiveRewardToClient(Player, PendingRewardTags, PendingRewardText) end
---@param Player ANG_Player_Character
---@param Tags FGameplayTagContainer
---@param Text FText
function UNG_Reward:ClientOnRewarded(Player, Tags, Text) end


---@class UNG_RewardCondition : UObject
---@field IsEnabled boolean
local UNG_RewardCondition = {}

---@param Player ANG_Player_Character
function UNG_RewardCondition:IsFulfilledBy(Player) end


---@class UNG_RewardWrapper : UObject
---@field Tags FGameplayTagContainer
---@field Text FText
local UNG_RewardWrapper = {}



---@class UNG_RootMotionModifier_MeleeWarp : URootMotionModifier_Warp
---@field bWarpTranslationWithoutTarget boolean
---@field TranslationSpeed float
---@field AdditionalForwardVelocity float
---@field PreferredDistanceToTarget float
---@field TranslationWarpingCutOffAngle float
---@field TranslationDelayMultiplier float
---@field RotationSpeed float
---@field HaltWarpRotationTimeMultiplier float
---@field bUseRotationAlpha boolean
---@field RotationAlphaEasingFunc EAlphaBlendOption
---@field RotationAlphaEasingCurve UCurveFloat
---@field CachedForwardTargetTransform FTransform
local UNG_RootMotionModifier_MeleeWarp = {}

---@param InMotionWarpingComp UMotionWarpingComponent
---@param InAnimation UAnimSequenceBase
---@param InStartTime float
---@param InEndTime float
---@param InWarpTargetName FName
---@param InWarpPointAnimProvider EWarpPointAnimProvider
---@param InWarpPointAnimTransform FTransform
---@param InWarpPointAnimBoneName FName
---@param bInWarpTranslation boolean
---@param bInWarpTranslationWithoutTarget boolean
---@param InTranslationSpeed float
---@param InAdditionalForwardVelocity float
---@param InTranslationDelayMultiplier float
---@param bInIgnoreZAxis boolean
---@param bInWarpRotation boolean
---@param InRotationSpeed float
---@param bInUseRotationAlpha boolean
---@param InHaltWarpRotationTimeMultiplier float
---@param InPreferredDistanceToTarget float
---@param InTranslationWarpingCutOffAngle float
function UNG_RootMotionModifier_MeleeWarp:AddRootMotionModifierMeleeWarp(InMotionWarpingComp, InAnimation, InStartTime, InEndTime, InWarpTargetName, InWarpPointAnimProvider, InWarpPointAnimTransform, InWarpPointAnimBoneName, bInWarpTranslation, bInWarpTranslationWithoutTarget, InTranslationSpeed, InAdditionalForwardVelocity, InTranslationDelayMultiplier, bInIgnoreZAxis, bInWarpRotation, InRotationSpeed, bInUseRotationAlpha, InHaltWarpRotationTimeMultiplier, InPreferredDistanceToTarget, InTranslationWarpingCutOffAngle) end


---@class UNG_RootMotionModifier_MeleeWarp_2 : URootMotionModifier
---@field WarpTargetName FName
---@field bWarpTranslation boolean
---@field bWarpTranslationWithoutTarget boolean
---@field bOnlyWarpTranslationOvershoot boolean
---@field OvershootCorrectionMaxDistance float
---@field bIgnoreZAxis boolean
---@field TranslationSpeed float
---@field AdditionalForwardVelocity float
---@field PreferredDistanceToTarget float
---@field TranslationWarpingCutOffAngle float
---@field TranslationDelayMultiplier float
---@field bWarpRotation boolean
---@field RotationSpeed float
---@field RotationDirectionOffset float
---@field RotationEasingFunc EAlphaBlendOption
---@field RotationEasingCurve UCurveFloat
---@field RotationEasingCurveDelayMultiplier float
---@field CachedTargetTransform FTransform
---@field CachedForwardTargetTransform FTransform
local UNG_RootMotionModifier_MeleeWarp_2 = {}

---@param InMotionWarpingComp UMotionWarpingComponent
---@param InAnimation UAnimSequenceBase
---@param InStartTime float
---@param InEndTime float
---@param InWarpTargetName FName
---@param bInWarpTranslation boolean
---@param bInWarpTranslationWithoutTarget boolean
---@param InTranslationSpeed float
---@param InAdditionalForwardVelocity float
---@param InTranslationDelayMultiplier float
---@param bInIgnoreZAxis boolean
---@param bInWarpRotation boolean
---@param InRotationSpeed float
---@param InRotationDirectionOffset float
---@param InPreferredDistanceToTarget float
---@param InTranslationWarpingCutOffAngle float
function UNG_RootMotionModifier_MeleeWarp_2:AddRootMotionModifierMeleeWarp(InMotionWarpingComp, InAnimation, InStartTime, InEndTime, InWarpTargetName, bInWarpTranslation, bInWarpTranslationWithoutTarget, InTranslationSpeed, InAdditionalForwardVelocity, InTranslationDelayMultiplier, bInIgnoreZAxis, bInWarpRotation, InRotationSpeed, InRotationDirectionOffset, InPreferredDistanceToTarget, InTranslationWarpingCutOffAngle) end


---@class UNG_RunSaveFormat_1 : USaveGame
---@field RunInfo FNG_RunInfo
---@field LevelName FName
---@field LevelIndex int32
---@field LevelOptions FString
---@field Domain ENG_Domain
---@field Difficulty ENG_Difficulty
---@field AwarenessLevel int32
---@field Curses TArray<FPrimaryAssetId>
---@field PlayerInfoMap TMap<FUniqueNetIdRepl, FNG_RunSave_PlayerInfo>
local UNG_RunSaveFormat_1 = {}



---@class UNG_SaveFormat_1 : UNG_SaveFormat_Base
---@field TagMap TMap<FGameplayTag, int32>
local UNG_SaveFormat_1 = {}



---@class UNG_SaveFormat_2 : UNG_SaveFormat_Base
---@field TagMap TMap<FGameplayTag, int32>
---@field DroppedBloodPouch FNG_PlayerBloodPouch
local UNG_SaveFormat_2 = {}



---@class UNG_SaveFormat_3 : UNG_SaveFormat_Base
---@field TagMap TMap<FGameplayTag, int32>
---@field DroppedBloodPouch FNG_PlayerBloodPouch
---@field Class FPrimaryAssetId
---@field Weapon FPrimaryAssetId
---@field Mushroom FPrimaryAssetId
local UNG_SaveFormat_3 = {}



---@class UNG_SaveFormat_4 : UNG_SaveFormat_Base
---@field TagMap TMap<FGameplayTag, int32>
---@field PendingUnlocks TArray<FGameplayTag>
---@field DroppedBloodPouch FNG_PlayerBloodPouch
---@field Class FPrimaryAssetId
---@field Weapon FPrimaryAssetId
---@field Mushroom FPrimaryAssetId
---@field Awareness_Global int32
---@field Awareness_Majin int32
---@field Awareness_Attaresh int32
---@field Awareness_Keeper int32
local UNG_SaveFormat_4 = {}



---@class UNG_SaveFormat_Base : UObject
local UNG_SaveFormat_Base = {}


---@class UNG_SaveGameSubsystem : UGameInstanceSubsystem
---@field PlatformSaveFolder FString
---@field AutoSaveInterval float
---@field ActiveSaves TMap<int32, UNG_SaveFormat_Base>
local UNG_SaveGameSubsystem = {}



---@class UNG_SceneComponent : USceneComponent
---@field BoundsComponent UPrimitiveComponent
local UNG_SceneComponent = {}



---@class UNG_SettingGamepadInput : UGameSettingValue
---@field InputAction UInputAction
local UNG_SettingGamepadInput = {}

function UNG_SettingGamepadInput:IsHoldingAction() end


---@class UNG_SettingGamepadInput_Unmappable : UGameSetting
local UNG_SettingGamepadInput_Unmappable = {}


---@class UNG_SettingKeyboardInput : UGameSettingValue
---@field InputAction UInputAction
local UNG_SettingKeyboardInput = {}

function UNG_SettingKeyboardInput:IsHoldingAction() end


---@class UNG_SettingListEntry_GamepadInput : UGameSettingListEntry_Setting
---@field RebindButton UNG_CommonButtonBase
---@field ResetButton UNG_CommonButtonBase
---@field KeyIcon UNG_KeybindingInputWidget
---@field Text_Helper UCommonRichTextBlock
---@field GamepadInputSetting UNG_SettingGamepadInput
---@field KeyRebindListenerClass TSubclassOf<UNG_KeyRebindListenerWidgetGamepad>
---@field ActiveListenerWidget UNG_KeyRebindListenerWidgetGamepad
local UNG_SettingListEntry_GamepadInput = {}

function UNG_SettingListEntry_GamepadInput:StartKeySelection() end
function UNG_SettingListEntry_GamepadInput:ResetToDefault() end
---@param Settings UEnhancedInputUserSettings
function UNG_SettingListEntry_GamepadInput:OnUserSettingsChanged(Settings) end


---@class UNG_SettingListEntry_Gamepad_Unmappable : UGameSettingListEntry_Setting
---@field KeyIcon UNG_KeybindingInputWidget
---@field GamepadSettingUnmapped UNG_SettingGamepadInput_Unmappable
local UNG_SettingListEntry_Gamepad_Unmappable = {}



---@class UNG_SettingValueDiscrete_Language : UGameSettingValueDiscrete
local UNG_SettingValueDiscrete_Language = {}


---@class UNG_SettingValueDiscrete_Resolution : UGameSettingValueDiscrete
local UNG_SettingValueDiscrete_Resolution = {}


---@class UNG_SettingsListEntry_KeyboardInput : UGameSettingListEntry_Setting
---@field RebindButton UNG_CommonButtonBase
---@field ResetButton UNG_CommonButtonBase
---@field KeyIcon UNG_KeybindingInputWidget
---@field Text_Helper UCommonRichTextBlock
---@field KeyboardInputSetting UNG_SettingKeyboardInput
---@field KeyRebindListenerClass TSubclassOf<UNG_KeyRebindListenerWidget>
---@field ActiveListenerWidget UNG_KeyRebindListenerWidget
local UNG_SettingsListEntry_KeyboardInput = {}

function UNG_SettingsListEntry_KeyboardInput:StartKeySelection() end
function UNG_SettingsListEntry_KeyboardInput:ResetToDefault() end
---@param Settings UEnhancedInputUserSettings
function UNG_SettingsListEntry_KeyboardInput:OnUserSettingsChanged(Settings) end


---@class UNG_SettingsLocal : UGameUserSettings
---@field OnEnableNinjaFluidChanged FNG_SettingsLocalOnEnableNinjaFluidChanged
---@field OnShowInputIconsChanged FNG_SettingsLocalOnShowInputIconsChanged
---@field OnEnablePlayerNamesChanged FNG_SettingsLocalOnEnablePlayerNamesChanged
---@field OnPlayerColorChanged FNG_SettingsLocalOnPlayerColorChanged
---@field Difficulty ENG_Difficulty
---@field Domain ENG_Domain
---@field AntiAliasingMethod ENG_AntiAliasingMethod
---@field OverallVolume float
---@field MusicVolume float
---@field SoundFXVolume float
---@field DialogueVolume float
---@field AmbienceVolume float
---@field bAllowAudioWhenBackgrounded boolean
---@field FrameRateLimit_WhenBackgrounded float
---@field FrameRateLimit_OnBattery float
---@field bInvertGamepadVerticalAxis boolean
---@field bInvertGamepadHorizontalAxis boolean
---@field bInvertMouseVerticalAxis boolean
---@field bInvertMouseHorizontalAxis boolean
---@field GamepadCameraSensitivity float
---@field MouseCameraSensitivity float
---@field CameraAutoRotationSpeed float
---@field bEnableOutOfEnergySound boolean
---@field bEnableOutOfEnergyBarFlash boolean
---@field bEnableMotionBlur boolean
---@field bEnableNinjaFluid boolean
---@field DisplayGamma float
---@field ResolutionQuality int32
---@field EnableCameraShake boolean
---@field EnableWeaponSwingCameraShake boolean
---@field EnableWeaponHitCameraShake boolean
---@field EnableOnHitScreenEffects boolean
---@field EnableCameraPitchAutoCorrection boolean
---@field ControllerVibrationValue float
---@field EnableAutoTargetNextEnemy boolean
---@field EnableFloatingCombatText boolean
---@field EnablePlayerNames boolean
---@field bShowInputIcons boolean
---@field PendingCulture FString
---@field PlayerColor ENG_PlayerColor
---@field bShowAdvancedInfo boolean
---@field AwarenessLevel_Majin int32
---@field AwarenessLevel_Attaresh int32
---@field AwarenessLevel_Keeper int32
---@field ControlBusMap TMap<FName, USoundControlBus>
---@field ControlBusMix USoundControlBusMix
---@field bSoundControlBusMixLoaded boolean
local UNG_SettingsLocal = {}

---@param InVolume float
function UNG_SettingsLocal:SetSoundFXVolume(InVolume) end
---@param InShowInputIcons boolean
function UNG_SettingsLocal:SetShowInputIcons(InShowInputIcons) end
---@param InShowAdvancedInfo boolean
function UNG_SettingsLocal:SetShowAdvancedInfo(InShowAdvancedInfo) end
---@param InResolutionScaleQuality int32
function UNG_SettingsLocal:SetResolutionScaleQuality(InResolutionScaleQuality) end
---@param InPlayerColor ENG_PlayerColor
function UNG_SettingsLocal:SetPlayerColor(InPlayerColor) end
---@param InVolume float
function UNG_SettingsLocal:SetOverallVolume(InVolume) end
---@param InVolume float
function UNG_SettingsLocal:SetMusicVolume(InVolume) end
---@param InMouseCameraSensitivity float
function UNG_SettingsLocal:SetMouseCameraSensitivity(InMouseCameraSensitivity) end
---@param Enable boolean
function UNG_SettingsLocal:SetMotionBlurEnabled(Enable) end
---@param InInvertMouseVerticalAxis boolean
function UNG_SettingsLocal:SetInvertMouseVerticalAxis(InInvertMouseVerticalAxis) end
---@param InInvertMouseHorizontalAxis boolean
function UNG_SettingsLocal:SetInvertMouseHorizontalAxis(InInvertMouseHorizontalAxis) end
---@param InInvertGamepadVerticalAxis boolean
function UNG_SettingsLocal:SetInvertGamepadVerticalAxis(InInvertGamepadVerticalAxis) end
---@param InInvertGamepadHorizontalAxis boolean
function UNG_SettingsLocal:SetInvertGamepadHorizontalAxis(InInvertGamepadHorizontalAxis) end
---@param Value int32
function UNG_SettingsLocal:SetGIQuality(Value) end
---@param InGamepadCameraSensitivity float
function UNG_SettingsLocal:SetGamepadCameraSensitivity(InGamepadCameraSensitivity) end
---@param NewLimitFPS float
function UNG_SettingsLocal:SetFrameRateLimit_WhenBackgrounded(NewLimitFPS) end
---@param NewLimitFPS float
function UNG_SettingsLocal:SetFrameRateLimit_OnBattery(NewLimitFPS) end
---@param NewLimitFPS float
function UNG_SettingsLocal:SetFrameRateLimit_Always(NewLimitFPS) end
---@param InEnableWeaponSwingCameraShake boolean
function UNG_SettingsLocal:SetEnableWeaponSwingCameraShake(InEnableWeaponSwingCameraShake) end
---@param InEnableWeaponHitCameraShake boolean
function UNG_SettingsLocal:SetEnableWeaponHitCameraShake(InEnableWeaponHitCameraShake) end
---@param InEnablePlayerNames boolean
function UNG_SettingsLocal:SetEnablePlayerNames(InEnablePlayerNames) end
---@param InEnableOutOfEnergySound boolean
function UNG_SettingsLocal:SetEnableOutOfEnergySound(InEnableOutOfEnergySound) end
---@param InEnableOutOfEnergyBarFlash boolean
function UNG_SettingsLocal:SetEnableOutOfEnergyBarFlash(InEnableOutOfEnergyBarFlash) end
---@param InEnableOnHitScreenEffects boolean
function UNG_SettingsLocal:SetEnableOnHitScreenEffects(InEnableOnHitScreenEffects) end
---@param InEnableNinjaFluid boolean
function UNG_SettingsLocal:SetEnableNinjaFluid(InEnableNinjaFluid) end
---@param InEnableFloatingCombatText boolean
function UNG_SettingsLocal:SetEnableFloatingCombatText(InEnableFloatingCombatText) end
---@param InEnableCameraShake boolean
function UNG_SettingsLocal:SetEnableCameraShake(InEnableCameraShake) end
---@param InEnableCameraPitchAutoCorrection boolean
function UNG_SettingsLocal:SetEnableCameraPitchAutoCorrection(InEnableCameraPitchAutoCorrection) end
---@param InEnableAutoTargetNextEnemy boolean
function UNG_SettingsLocal:SetEnableAutoTargetNextEnemy(InEnableAutoTargetNextEnemy) end
---@param WorldContextObject UObject
---@param InDomain ENG_Domain
function UNG_SettingsLocal:SetDomain(WorldContextObject, InDomain) end
---@param InBrightness float
function UNG_SettingsLocal:SetDisplayGamma(InBrightness) end
---@param WorldContextObject UObject
---@param InDifficulty ENG_Difficulty
function UNG_SettingsLocal:SetDifficulty(WorldContextObject, InDifficulty) end
---@param InVolume float
function UNG_SettingsLocal:SetDialogueVolume(InVolume) end
---@param InEnableControllerVibration float
function UNG_SettingsLocal:SetControllerVibrationValue(InEnableControllerVibration) end
---@param InCameraAutoRotationSpeed float
function UNG_SettingsLocal:SetCameraAutoRotationSpeed(InCameraAutoRotationSpeed) end
---@param WorldContextObject UObject
---@param InAwarenessLevel int32
---@param InDomain ENG_Domain
function UNG_SettingsLocal:SetAwarenessLevelForDomain(WorldContextObject, InAwarenessLevel, InDomain) end
---@param InAntiAliasingMethod ENG_AntiAliasingMethod
function UNG_SettingsLocal:SetAntiAliasingMethod(InAntiAliasingMethod) end
---@param InVolume float
function UNG_SettingsLocal:SetAmbienceVolume(InVolume) end
---@param InAllowAudioWhenBackgrounded boolean
function UNG_SettingsLocal:SetAllowAudioWhenBackgrounded(InAllowAudioWhenBackgrounded) end
---@param Color ENG_PlayerColor
function UNG_SettingsLocal:NG_OnPlayerColorChanged__DelegateSignature(Color) end
function UNG_SettingsLocal:GetSoundFXVolume() end
function UNG_SettingsLocal:GetShowInputIcons() end
function UNG_SettingsLocal:GetShowAdvancedInfo() end
function UNG_SettingsLocal:GetResolutionScaleQuality() end
function UNG_SettingsLocal:GetPlayerColor() end
function UNG_SettingsLocal:GetOverallVolume() end
function UNG_SettingsLocal:GetMusicVolume() end
function UNG_SettingsLocal:GetMouseCameraSensitivity() end
function UNG_SettingsLocal:GetMotionBlurEnabled() end
function UNG_SettingsLocal:GetInvertMouseVerticalAxis() end
function UNG_SettingsLocal:GetInvertMouseHorizontalAxis() end
function UNG_SettingsLocal:GetInvertGamepadVerticalAxis() end
function UNG_SettingsLocal:GetInvertGamepadHorizontalAxis() end
function UNG_SettingsLocal:GetGIQuality() end
function UNG_SettingsLocal:GetGamepadCameraSensitivity() end
function UNG_SettingsLocal:GetFrameRateLimit_WhenBackgrounded() end
function UNG_SettingsLocal:GetFrameRateLimit_OnBattery() end
function UNG_SettingsLocal:GetFrameRateLimit_Always() end
function UNG_SettingsLocal:GetEnableWeaponSwingCameraShake() end
function UNG_SettingsLocal:GetEnableWeaponHitCameraShake() end
function UNG_SettingsLocal:GetEnablePlayerNames() end
function UNG_SettingsLocal:GetEnableOutOfEnergySound() end
function UNG_SettingsLocal:GetEnableOutOfEnergyBarFlash() end
function UNG_SettingsLocal:GetEnableOnHitScreenEffects() end
function UNG_SettingsLocal:GetEnableNinjaFluid() end
function UNG_SettingsLocal:GetEnableFloatingCombatText() end
function UNG_SettingsLocal:GetEnableCameraShake() end
function UNG_SettingsLocal:GetEnableCameraPitchAutoCorrection() end
function UNG_SettingsLocal:GetEnableAutoTargetNextEnemy() end
function UNG_SettingsLocal:GetDisplayGamma() end
function UNG_SettingsLocal:GetDialogueVolume() end
function UNG_SettingsLocal:GetControllerVibrationValue() end
function UNG_SettingsLocal:GetCameraAutoRotationSpeed() end
---@param WorldContextObject UObject
---@param InDomain ENG_Domain
function UNG_SettingsLocal:GetAwarenessLevelForDomain(WorldContextObject, InDomain) end
function UNG_SettingsLocal:GetAntiAliasingMethod() end
function UNG_SettingsLocal:GetAmbienceVolume() end
function UNG_SettingsLocal:GetAllowAudioWhenBackgrounded() end
function UNG_SettingsLocal:ApplyControllerVibrationValue() end


---@class UNG_SettingsScreen : UNG_CommonActivatableWidget
---@field ResetAction UInputAction
---@field ActiveCollection UNG_GameSettingCollection
---@field Settings_Panel UGameSettingPanel
---@field ConfirmResetWidget UNG_ConfirmWidget
---@field Registry UGameSettingRegistry
---@field TopSettingsTabs UNG_TabListWidgetBase
local UNG_SettingsScreen = {}

---@param TabId FName
function UNG_SettingsScreen:OnTabSelected(TabId) end
---@param bSettingsDirty boolean
function UNG_SettingsScreen:OnSettingsDirtyStateChanged(bSettingsDirty) end
function UNG_SettingsScreen:OnResetConfirmed() end
---@param SettingDevNames TArray<FName>
function UNG_SettingsScreen:NavigateToSettings(SettingDevNames) end
---@param SettingDevName FName
function UNG_SettingsScreen:NavigateToSetting(SettingDevName) end
function UNG_SettingsScreen:HaveSettingsBeenChanged() end
---@param SettingDevName FName
---@param HasAnySettings boolean
function UNG_SettingsScreen:GetSettingCollection(SettingDevName, HasAnySettings) end
function UNG_SettingsScreen:CancelChanges() end
function UNG_SettingsScreen:AttemptToPopNavigation() end
function UNG_SettingsScreen:ApplyChanges() end


---@class UNG_SharedAttributeComponent : UActorComponent
---@field OnDeathStarted FNG_SharedAttributeComponentOnDeathStarted
---@field OnDeathFinished FNG_SharedAttributeComponentOnDeathFinished
---@field OnHealthChanged FNG_SharedAttributeComponentOnHealthChanged
---@field OnMaxHealthChanged FNG_SharedAttributeComponentOnMaxHealthChanged
---@field OnFatigueChanged FNG_SharedAttributeComponentOnFatigueChanged
---@field OnFatigueArmorChanged FNG_SharedAttributeComponentOnFatigueArmorChanged
---@field OnEnergyChanged FNG_SharedAttributeComponentOnEnergyChanged
---@field OnMaxEnergyChanged FNG_SharedAttributeComponentOnMaxEnergyChanged
---@field OnHealthRecoupChanged FNG_SharedAttributeComponentOnHealthRecoupChanged
---@field OnMovementSpeedBaseChanged FNG_SharedAttributeComponentOnMovementSpeedBaseChanged
---@field OnMovementSpeedChanged FNG_SharedAttributeComponentOnMovementSpeedChanged
---@field OnTimeDilationChanged FNG_SharedAttributeComponentOnTimeDilationChanged
---@field OnSizeScaleChanged FNG_SharedAttributeComponentOnSizeScaleChanged
---@field OnBloodChanged FNG_SharedAttributeComponentOnBloodChanged
---@field AbilitySystemComponent UNG_AbilitySystemComponent
---@field SharedAttributeSet UNG_SharedAttributeSet
local UNG_SharedAttributeComponent = {}

function UNG_SharedAttributeComponent:IsDeadOrDying() end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function UNG_SharedAttributeComponent:HandleDeathStateChanged(OldState, NewState) end
function UNG_SharedAttributeComponent:GetTimeDilation() end
function UNG_SharedAttributeComponent:GetSummonLifetimeMultiplier() end
function UNG_SharedAttributeComponent:GetSizeScale() end
function UNG_SharedAttributeComponent:GetMovementSpeed() end
function UNG_SharedAttributeComponent:GetMaxHealth() end
function UNG_SharedAttributeComponent:GetMaxFatigue() end
function UNG_SharedAttributeComponent:GetMaxEnergy() end
function UNG_SharedAttributeComponent:GetHealthRecoup() end
function UNG_SharedAttributeComponent:GetHealthNormalized() end
function UNG_SharedAttributeComponent:GetHealth() end
function UNG_SharedAttributeComponent:GetFatigueNormalized() end
function UNG_SharedAttributeComponent:GetFatigueArmor() end
function UNG_SharedAttributeComponent:GetFatigue() end
function UNG_SharedAttributeComponent:GetEnergyNormalized() end
function UNG_SharedAttributeComponent:GetEnergy() end
function UNG_SharedAttributeComponent:GetCooldownRate() end
function UNG_SharedAttributeComponent:GetBlood() end
---@param Actor AActor
function UNG_SharedAttributeComponent:FindSharedAttributeComponent(Actor) end
function UNG_SharedAttributeComponent:DamageSelfDestruct() end
---@param Damage float
function UNG_SharedAttributeComponent:ApplyDamage(Damage) end


---@class UNG_SharedAttributeSet : UNG_AttributeSet
---@field Health FGameplayAttributeData
---@field MaxHealth FGameplayAttributeData
---@field HealthRecoup FGameplayAttributeData
---@field HealthRecoupDecay FGameplayAttributeData
---@field CritChance FGameplayAttributeData
---@field CritMultiplier FGameplayAttributeData
---@field DamageOverTimeMultiplier FGameplayAttributeData
---@field AttackSpeedMultiplier FGameplayAttributeData
---@field MovementSpeedBase FGameplayAttributeData
---@field MovementSpeed FGameplayAttributeData
---@field Fatigue FGameplayAttributeData
---@field MaxFatigue FGameplayAttributeData
---@field FatigueRegen FGameplayAttributeData
---@field AttackFatigueArmor FGameplayAttributeData
---@field FatigueArmor FGameplayAttributeData
---@field FatigueArmorGained FGameplayAttributeData
---@field Energy FGameplayAttributeData
---@field MaxEnergy FGameplayAttributeData
---@field EnergyRegen FGameplayAttributeData
---@field EnergyCostMultiplier FGameplayAttributeData
---@field CooldownRate FGameplayAttributeData
---@field FlatDamageMitigation FGameplayAttributeData
---@field TimeDilation FGameplayAttributeData
---@field SizeScale FGameplayAttributeData
---@field Blood FGameplayAttributeData
---@field TotalBlood FGameplayAttributeData
---@field SummonLifetimeMultiplier FGameplayAttributeData
---@field SummonDamage FGameplayAttributeData
---@field DamageResistance FGameplayAttributeData
---@field BlockDamageScaling FGameplayAttributeData
---@field Lifetime FGameplayAttributeData
---@field BasePhysicalDamage FGameplayAttributeData
---@field BaseBlightDamage FGameplayAttributeData
---@field BaseSoulDamage FGameplayAttributeData
---@field BaseSanguineDamage FGameplayAttributeData
---@field BaseFireDamage FGameplayAttributeData
---@field BaseLightningDamage FGameplayAttributeData
---@field BaseFatigueDamage FGameplayAttributeData
---@field DamageConversion FGameplayAttributeData
---@field OutgoingDamageScaling FGameplayAttributeData
---@field OutgoingFatigueDamageScaling FGameplayAttributeData
---@field IncomingDamageScaling FGameplayAttributeData
---@field IncomingFatigueDamageScaling FGameplayAttributeData
---@field OutgoingHealing FGameplayAttributeData
---@field IncomingHealing FGameplayAttributeData
---@field META_DONTUSE_DamageOutput FGameplayAttributeData
---@field META_DONTUSE_FatigueDamageOutput FGameplayAttributeData
---@field META_DONTUSE_HealingOutput FGameplayAttributeData
local UNG_SharedAttributeSet = {}

---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_TimeDilation(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_SummonLifetimeMultiplier(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_SummonDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_SizeScale(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_MovementSpeedBase(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_MovementSpeed(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_MaxHealth(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_MaxEnergy(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_HealthRecoup(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_Health(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_FatigueArmor(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_EnergyRegen(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_EnergyCostMultiplier(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_Energy(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_DamageResistance(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_DamageOverTimeMultiplier(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_CritMultiplier(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_CritChance(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_CooldownRate(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_Blood(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BaseSoulDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BaseSanguineDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BasePhysicalDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BaseLightningDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BaseFireDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BaseFatigueDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_BaseBlightDamage(OldValue) end
---@param OldValue FGameplayAttributeData
function UNG_SharedAttributeSet:OnRep_AttackSpeedMultiplier(OldValue) end


---@class UNG_SourceNormalizedHealthModCalc : UGameplayModMagnitudeCalculation
local UNG_SourceNormalizedHealthModCalc = {}


---@class UNG_SpawnEnemySafeAsyncAction : UCancellableAsyncAction
---@field Success FNG_SpawnEnemySafeAsyncActionSuccess
---@field DidNotSpawn FNG_SpawnEnemySafeAsyncActionDidNotSpawn
local UNG_SpawnEnemySafeAsyncAction = {}

---@param WorldContext UObject
---@param InSpawnParams FSpawnEnemyParams
function UNG_SpawnEnemySafeAsyncAction:SpawnEnemySafeWithParams(WorldContext, InSpawnParams) end
---@param WorldContext UObject
---@param Class TSoftClassPtr<ANG_NonPlayable_Character>
---@param SpawnTransform FTransform
---@param Rewards TArray<FNG_RewardDefinition>
---@param bOverrideRewards boolean
---@param bAutoInit boolean
---@param bStartInCombat boolean
---@param BloodValue float
---@param Lifetime float
---@param TeamID ENG_TeamId
---@param SpawnStateTree UStateTree
---@param MaterialOverride UMaterial
---@param Owner AActor
---@param Instigator APawn
---@param FromSpawner UNG_EnemySpawnerComponent
function UNG_SpawnEnemySafeAsyncAction:SpawnEnemySafe(WorldContext, Class, SpawnTransform, Rewards, bOverrideRewards, bAutoInit, bStartInCombat, BloodValue, Lifetime, TeamID, SpawnStateTree, MaterialOverride, Owner, Instigator, FromSpawner) end
---@param SpawnedEnemy ANG_NonPlayable_Character
function UNG_SpawnEnemySafeAsyncAction:SpawnCallback(SpawnedEnemy) end


---@class UNG_SplineComponent : USplineComponent
local UNG_SplineComponent = {}

---@param WorldLocation FVector
---@param Location FVector
---@param InputKey float
---@param CoordinateSpace ESplineCoordinateSpace::Type
---@param DeltaInputKey float
function UNG_SplineComponent:FindLocationAndKeyClosestToWorldLocation(WorldLocation, Location, InputKey, CoordinateSpace, DeltaInputKey) end
---@param WorldLocation FVector
---@param Location FVector
---@param Distance float
---@param CoordinateSpace ESplineCoordinateSpace::Type
function UNG_SplineComponent:FindLocationAndDistanceClosestToWorldLocation(WorldLocation, Location, Distance, CoordinateSpace) end


---@class UNG_StateTreeComponent : UStateTreeComponent
local UNG_StateTreeComponent = {}

---@param NewStateTree FStateTreeReference
---@param bStartAutomatically boolean
function UNG_StateTreeComponent:SetStateTreeRef(NewStateTree, bStartAutomatically) end


---@class UNG_StateTreeEQSBlueprintBaseTask : UStateTreeTaskBlueprintBase
---@field QueryTemplate UEnvQuery
---@field QueryConfig TArray<FNG_AIDynamicParam>
---@field OutLocations TArray<FVector>
---@field OutActors TArray<AActor>
---@field RunMode EEnvQueryRunMode::Type
---@field bHasFinished boolean
---@field bScaleQueryConfigs boolean
local UNG_StateTreeEQSBlueprintBaseTask = {}



---@class UNG_StateTreeTask_SummonHasValidPaths : UStateTreeTaskBlueprintBase
---@field WeakNPC TWeakObjectPtr<ANG_NonPlayable_Character>
---@field TimeBetweenChecks float
local UNG_StateTreeTask_SummonHasValidPaths = {}



---@class UNG_SubtitlesDisplay : UWidget
---@field PreviewText FText
---@field Font FSlateFontInfo
---@field BackgroundColor FLinearColor
---@field GeneratedStyle FTextBlockStyle
---@field GeneratedBackgroundBorder FSlateBrush
local UNG_SubtitlesDisplay = {}

function UNG_SubtitlesDisplay:HasSubtitles() end


---@class UNG_TabListWidgetBase : UCommonTabListWidgetBase
---@field PendingTabLabelInfoMap TMap<FName, FNG_TabDescriptor>
local UNG_TabListWidgetBase = {}

---@param TabDescriptor FNG_TabDescriptor
function UNG_TabListWidgetBase:RegisterDynamicTab(TabDescriptor) end
---@param SuppressClickFeedback boolean
function UNG_TabListWidgetBase:PreviousTab(SuppressClickFeedback) end
---@param SuppressClickFeedback boolean
function UNG_TabListWidgetBase:NextTab(SuppressClickFeedback) end


---@class UNG_TargetComponent : UWidgetComponent
---@field OnTargetableUpdate FNG_TargetComponentOnTargetableUpdate
---@field bIsTargetable boolean
local UNG_TargetComponent = {}

---@param Targetable boolean
function UNG_TargetComponent:SetTargetable(Targetable) end


---@class UNG_TargetComponentWidget : UUserWidget
---@field FlashColor FLinearColor
---@field HitFlashDuration float
---@field Image UImage
local UNG_TargetComponentWidget = {}



---@class UNG_TextDecorator_DamageType : URichTextBlockDecorator
local UNG_TextDecorator_DamageType = {}


---@class UNG_TextDecorator_Math : URichTextBlockDecorator
local UNG_TextDecorator_Math = {}


---@class UNG_TileView : UCommonTileView
---@field SelectOnNavigation boolean
local UNG_TileView = {}



---@class UNG_TimeDilationModCalc : UGameplayModMagnitudeCalculation
local UNG_TimeDilationModCalc = {}


---@class UNG_TreeInstanceBase : UObject
---@field SpawnedWeapons TArray<ANG_TreeWeaponActor>
---@field Item UNG_ItemAsset
---@field OwningPlayer ANG_Player_Character
---@field ActorsToSpawn TArray<FNG_TreeActorToSpawn>
---@field TreeEquipMontage UAnimMontage
---@field TreeUnequipMontage UAnimMontage
---@field HeavyLandingMontage UAnimMontage
---@field TreeEquippedAnimLayer TSubclassOf<UAnimInstance>
---@field DefaultAnimLayer TSubclassOf<UAnimInstance>
local UNG_TreeInstanceBase = {}

function UNG_TreeInstanceBase:K2_OnUnequipped() end
---@param ByCharacter ANG_Player_Character
---@param ItemAsset UNG_TreeItemAsset
function UNG_TreeInstanceBase:K2_OnEquipped(ByCharacter, ItemAsset) end
---@param PawnType TSubclassOf<APawn>
function UNG_TreeInstanceBase:GetTypedPawn(PawnType) end
function UNG_TreeInstanceBase:GetPawn() end


---@class UNG_TreeItemAsset : UNG_ItemAsset
---@field InstanceType TSubclassOf<UNG_TreeInstanceBase>
---@field PrimaryAbility TSubclassOf<UNG_GameplayAbility>
---@field PrimarySprintingAbility TSubclassOf<UNG_GameplayAbility>
---@field PrimaryFallingAbility TSubclassOf<UNG_GameplayAbility>
---@field SecondaryAbility TSubclassOf<UNG_GameplayAbility>
---@field UtilityAbility TSubclassOf<UNG_GameplayAbility>
---@field SpecialAbility TSubclassOf<UNG_GameplayAbility>
---@field DefensiveAbility TSubclassOf<UNG_GameplayAbility>
---@field BlockAbility TSubclassOf<UNG_GameplayAbility>
---@field Strength int32
---@field Faith int32
---@field Intelligence int32
---@field Resilience int32
---@field Stamina int32
---@field Swiftness int32
---@field Finesse int32
---@field Luck int32
---@field Upgrades TArray<UNG_ItemAsset>
---@field BlockDamageScaling_MultiplyAdditive float
---@field FatigueToEnergyBlockEfficiency float
---@field MaxFatigue float
---@field FatigueRegen float
---@field PhysicalDamage FNG_WeaponDamageScaling
---@field BlightDamage FNG_WeaponDamageScaling
---@field SoulDamage FNG_WeaponDamageScaling
---@field SanguineDamage FNG_WeaponDamageScaling
---@field FireDamage FNG_WeaponDamageScaling
---@field LightningDamage FNG_WeaponDamageScaling
---@field FatigueDamage FNG_WeaponDamageScaling
local UNG_TreeItemAsset = {}

function UNG_TreeItemAsset:GetWeaponStats() end
---@param Scalar float
function UNG_TreeItemAsset:GetDamageScaling(Scalar) end


---@class UNG_UIBlueprintLibrary : UBlueprintFunctionLibrary
local UNG_UIBlueprintLibrary = {}

---@param PlayerController APlayerController
---@param SuspendReason FName
function UNG_UIBlueprintLibrary:SuspendInputForPlayer(PlayerController, SuspendReason) end
---@param PlayerController APlayerController
---@param SuspendToken FName
function UNG_UIBlueprintLibrary:ResumeInputForPlayer(PlayerController, SuspendToken) end
---@param LocalPlayer ULocalPlayer
---@param LayerName FGameplayTag
---@param WidgetClass TSubclassOf<UCommonActivatableWidget>
function UNG_UIBlueprintLibrary:PushUniqueContentToLayer_ForPlayer(LocalPlayer, LayerName, WidgetClass) end
---@param LocalPlayer ULocalPlayer
---@param LayerName FGameplayTag
---@param WidgetClass TSoftClassPtr<UNG_CommonActivatableWidget>
---@param InitWithTags FGameplayTagContainer
function UNG_UIBlueprintLibrary:PushStreamedContentToLayerWithTags_ForPlayer(LocalPlayer, LayerName, WidgetClass, InitWithTags) end
---@param LocalPlayer ULocalPlayer
---@param LayerName FGameplayTag
---@param WidgetClass TSoftClassPtr<UCommonActivatableWidget>
function UNG_UIBlueprintLibrary:PushStreamedContentToLayer_ForPlayer(LocalPlayer, LayerName, WidgetClass) end
---@param LocalPlayer ULocalPlayer
---@param LayerName FGameplayTag
---@param WidgetClass TSubclassOf<UCommonActivatableWidget>
function UNG_UIBlueprintLibrary:PushContentToLayer_ForPlayer(LocalPlayer, LayerName, WidgetClass) end
function UNG_UIBlueprintLibrary:GetProjectVersion() end
---@param PlayerController APlayerController
---@param LayerName FGameplayTag
function UNG_UIBlueprintLibrary:GetNumWidgetsInLayer(PlayerController, LayerName) end
---@param InWorldContextObject UObject
---@param RichTextBlock URichTextBlock
function UNG_UIBlueprintLibrary:GetHighlightedMathExpressionsViewportPositions(InWorldContextObject, RichTextBlock) end
---@param PlayerController APlayerController
---@param LayerName FGameplayTag
---@param WidgetClass TSubclassOf<UCommonActivatableWidget>
function UNG_UIBlueprintLibrary:GetFirstWidgetOfClassInLayer(PlayerController, LayerName, WidgetClass) end
---@param PlayerController APlayerController
---@param LayerName FGameplayTag
function UNG_UIBlueprintLibrary:ClearLayer(PlayerController, LayerName) end


---@class UNG_UISettings : UDeveloperSettings
---@field DefaultKeyboardInputFont FSlateFontInfo
---@field DefaultKeyboardHoldInputFont FSlateFontInfo
---@field DefaultActionWidgetTextStyle FTextBlockStyle
---@field DefaultKeyboardColorAndOpacity FSlateColor
---@field LayoutClass TSubclassOf<UNG_PrimaryUILayout>
---@field BaseGameMenuWidget TSubclassOf<UNG_BaseGameMenuWidget>
---@field ConversationWidget TSubclassOf<UNG_CommonActivatableWidget>
---@field InventoryWidget TSubclassOf<UNG_CommonActivatableWidget>
---@field TargetIndicatorClass TSubclassOf<UUserWidget>
---@field BuildVersionWidget TSubclassOf<UUserWidget>
---@field FailedToJoinMultiplayerWidget TSubclassOf<UNG_CommonActivatableWidget>
---@field RunEndedWidget FSoftClassPath
---@field LocalMultiplayerInteractionMode ELocalMultiplayerInteractionMode
local UNG_UISettings = {}



---@class UNG_VideoPlayerWidget : UNG_CommonActivatableWidget
---@field VideoImage UImage
---@field ReadyUpGate FNG_ReadyUpGateHandle
local UNG_VideoPlayerWidget = {}



---@class UNG_WaitAbilityLevelUp : UAbilityTask
---@field OnLevelUp FNG_WaitAbilityLevelUpOnLevelUp
local UNG_WaitAbilityLevelUp = {}

---@param OwningAbility UGameplayAbility
function UNG_WaitAbilityLevelUp:WaitAbilityLevelUp(OwningAbility) end
---@param Handle FGameplayAbilitySpecHandle
---@param NewLevel int32
function UNG_WaitAbilityLevelUp:OnAbilityLeveledUp(Handle, NewLevel) end


---@class UNG_WaitAttributeChangedWithTags : UAbilityAsync
---@field Changed FNG_WaitAttributeChangedWithTagsChanged
local UNG_WaitAttributeChangedWithTags = {}

---@param TargetActor AActor
---@param Attribute FGameplayAttribute
---@param SourceTags FGameplayTagContainer
---@param TargetTags FGameplayTagContainer
---@param OnlyTriggerOnce boolean
---@param TriggerOnceOnActivation boolean
---@param EvaluateWithBase boolean
---@param CustomBase float
function UNG_WaitAttributeChangedWithTags:WaitForAttributeChangedWithTags(TargetActor, Attribute, SourceTags, TargetTags, OnlyTriggerOnce, TriggerOnceOnActivation, EvaluateWithBase, CustomBase) end
---@param Attribute FGameplayAttribute
---@param NewValue float
---@param OldValue float
function UNG_WaitAttributeChangedWithTags:AsyncWaitForAttributeChangedWithTagsDelegate__DelegateSignature(Attribute, NewValue, OldValue) end


---@class UNG_WaitForGameplayEvent : UAbilityTask
---@field EventReceived FNG_WaitForGameplayEventEventReceived
---@field EventTags FGameplayTagContainer
local UNG_WaitForGameplayEvent = {}

---@param OwningAbility UGameplayAbility
---@param TaskInstanceName FName
---@param EventTags FGameplayTagContainer
function UNG_WaitForGameplayEvent:WaitForGameplayEvent(OwningAbility, TaskInstanceName, EventTags) end


---@class UNG_WaitForInteractableTarget : UAbilityTask
---@field FoundNewInteractableTarget FNG_WaitForInteractableTargetFoundNewInteractableTarget
---@field LostInteractableTarget FNG_WaitForInteractableTargetLostInteractableTarget
local UNG_WaitForInteractableTarget = {}

---@param OwningAbility UGameplayAbility
---@param TaskInstanceName FName
---@param TraceProfile FCollisionProfileName
---@param BlockingGameplayTags FGameplayTagContainer
---@param MaxRange float
---@param PitchAdjustmentAngle float
---@param SphereTraceRadius float
---@param UseCharacterBasedTrace boolean
---@param TimerPeriod float
---@param DrawDebugTrace EDrawDebugTrace::Type
---@param DrawTime float
function UNG_WaitForInteractableTarget:WaitForInteractableTarget(OwningAbility, TaskInstanceName, TraceProfile, BlockingGameplayTags, MaxRange, PitchAdjustmentAngle, SphereTraceRadius, UseCharacterBasedTrace, TimerPeriod, DrawDebugTrace, DrawTime) end
---@param InIsPaused boolean
function UNG_WaitForInteractableTarget:SetIsPaused(InIsPaused) end
function UNG_WaitForInteractableTarget:PerformTrace() end


---@class UNG_WaitForReceiveDamage : UAbilityTask
---@field OnDamage FNG_WaitForReceiveDamageOnDamage
local UNG_WaitForReceiveDamage = {}

---@param OwningAbility UGameplayAbility
function UNG_WaitForReceiveDamage:WaitForReceiveDamage(OwningAbility) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UNG_WaitForReceiveDamage:OnHealthChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end


---@class UNG_WaitForReceiveFatigue : UAbilityTask
---@field OnFatigue FNG_WaitForReceiveFatigueOnFatigue
local UNG_WaitForReceiveFatigue = {}

---@param OwningAbility UGameplayAbility
function UNG_WaitForReceiveFatigue:WaitForReceiveFatigue(OwningAbility) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UNG_WaitForReceiveFatigue:OnFatigueChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end


---@class UNG_WeaponTrailGameplayCueComponent : UGameplayEffectComponent
---@field Tag FGameplayTag
---@field RequireTags FGameplayTagContainer
---@field IgnoreTags FGameplayTagContainer
local UNG_WeaponTrailGameplayCueComponent = {}



---@class URichTextInputImageDecorator : URichTextBlockDecorator
---@field OverrideKeyboardInputFont FSlateFontInfo
---@field OverrideKeyboardColorAndOpacity FSlateColor
local URichTextInputImageDecorator = {}

---@param Settings UEnhancedInputUserSettings
function URichTextInputImageDecorator:HandleInputSettingsChanged(Settings) end


