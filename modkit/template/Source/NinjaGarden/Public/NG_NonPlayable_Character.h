#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "GameplayTagContainer.h"
#include "StateTreeTypes.h"
#include "StateTreeReference.h"
#include "EnemyData.h"
#include "NG_AggroScoreData.h"
#include "NG_Character.h"
#include "NG_DeathStateStruct.h"
#include "NG_NPCDeathEventDelegate.h"
#include "NG_OnNPCAggroedDelegate.h"
#include "NG_OnNPCEventDelegate.h"
#include "NG_RewardDefinition.h"
#include "Templates/SubclassOf.h"
#include "NG_NonPlayable_Character.generated.h"

class AActor;
class ANG_NonPlayable_Character;
class ANG_Spline_Actor;
class UAnimInstance;
class UAnimationAsset;
class UMaterial;
class UNG_AbilitySet;
class UNG_AbilitySystemComponent;
class UNG_EnemySpawnerComponent;
class UNG_HealthBarComponent;
class UNG_ItemAsset;
class UNG_RagdollingComponent;
class UNG_SharedAttributeComponent;
class UNG_StateTreeComponent;
class USkeletalMeshComponent;
class UStateTree;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_NonPlayable_Character : public ANG_Character {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<AActor*, FNG_AggroScoreData> AggroMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAutoInit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bForceAnimationBlueprint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHasAggroed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_AbilitySet* BaseClassAbilitySet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_AbilitySet* DistinctAbilitySet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_SharedAttributeComponent* AttributeComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_ClientShouldInitialize, meta=(AllowPrivateAccess=true))
    bool bClientShouldInitialize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Target, meta=(AllowPrivateAccess=true))
    AActor* Target;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_Spline_Actor* PatrolSpline;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool PatrolForward;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool PatrolBackAndForth;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    FVector InitLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsInitialized;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* AbilitySystemComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_StateTreeComponent* StateTreeComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_HealthBarComponent* HealthBarWidgetComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float StunEndLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_InCombat, meta=(AllowPrivateAccess=true))
    bool bInCombat;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    float BloodValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* ForcedItemDrop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Lifetime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DeathDuration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FEnemyData StartingStats;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    UAnimationAsset* IdleAnimation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_RewardDefinition> RewardsOnDeath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Replicated, meta=(AllowPrivateAccess=true))
    UNG_EnemySpawnerComponent* SpawnerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AActor*> NearbyEnemies;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AActor*> NearbyFriendlies;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AggroRange;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DeAggroRange;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool TargetRefreshedQueued;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    int32 Phase;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FStateTreeReference StateTree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FStateTreeReference DebugIdleStateTree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_MaterialOverride, meta=(AllowPrivateAccess=true))
    UMaterial* MaterialOverride;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* PublicInstigator;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_NPCDeathEvent OnDeathStartedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCAggroed OnNPCAggroed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCEvent OnNPCDeAggroed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AActor* MoveToTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AvoidanceGroup;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UStateTree* SpawnStateTree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UAnimInstance> AnimLayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IgnoreActorRotationDuringHitReact;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_RagdollingComponent* RagdollingComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float OutOfCombatMovementTickInterval;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float OutOfCombatAnimationTickInterval;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ShouldCrowdSimulate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DeathMontageWeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DeathRagdollImpulseWeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    bool IsMirrorSummon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_UseSummonCollisionAndAvoidanceProfile, meta=(AllowPrivateAccess=true))
    bool UseSummonCollisionAndAvoidanceProfile;
    
    ANG_NonPlayable_Character(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void ToggleCrowdSimulation(bool Enable);
    
    UFUNCTION(BlueprintCallable)
    void SuspendMesh(bool UseDeathPose);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void SetTarget(AActor* NewTarget);
    
    UFUNCTION(BlueprintCallable)
    void SetFixedBrakingDistance(float DistanceToEndOfPath);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerSetInCombat(bool InCombat);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ServerOnInitEnemy();
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerInitEnemy();
    
    UFUNCTION(BlueprintCallable)
    void RemoveAfterDeath();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_UseSummonCollisionAndAvoidanceProfile();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Target();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_MaterialOverride();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_InCombat();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_ClientShouldInitialize();
    
    UFUNCTION(BlueprintCallable)
    void OnDeathMontageBlendOut();
    
    UFUNCTION(BlueprintCallable)
    void LinkCharacterAnimLayer(TSubclassOf<UAnimInstance> AnimClass);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnRep_InCombat();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnMeshSuspended(USkeletalMeshComponent* SkeletalMesh);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnDeathStarted(ANG_NonPlayable_Character* NPC, FNG_DeathStateStruct DeathState);
    
    UFUNCTION(BlueprintCallable)
    void HandleUntargetableTagChanged(const FGameplayTag GameplayTag, int32 Count);
    
    UFUNCTION(BlueprintCallable)
    void HandleSpawnTreeRunStatusChange(EStateTreeRunStatus StateTreeRunStatus);
    
    UFUNCTION(BlueprintCallable)
    void HandleDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState);
    
    UFUNCTION(BlueprintCallable)
    void FinishSuspendMesh();
    
    UFUNCTION(BlueprintCallable)
    void ClientInitEnemy();
    
    UFUNCTION(BlueprintCallable)
    void ClearFixedBrakingDistance();
    
};

