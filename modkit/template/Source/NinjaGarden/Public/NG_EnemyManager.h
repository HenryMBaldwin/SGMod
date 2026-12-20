#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_LevelLoadingData.h"
#include "SpawnEnemyParams.h"
#include "Templates/SubclassOf.h"
#include "NG_EnemyManager.generated.h"

class ANG_EnemyManager;
class ANG_NonPlayable_Character;
class UDataTable;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_EnemyManager : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Spawner_WaveIntervalMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Spawner_WaveValueMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Spawner_TotalBloodMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_RequestedEnemyClasses, meta=(AllowPrivateAccess=true))
    TArray<TSoftClassPtr<ANG_NonPlayable_Character>> RequestedArbitraryEnemyClasses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_RequestedEnemyClasses, meta=(AllowPrivateAccess=true))
    TArray<TSoftClassPtr<ANG_NonPlayable_Character>> RequestedLevelEnemyClasses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<ANG_NonPlayable_Character*> Enemies;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<ANG_NonPlayable_Character>> LoadedArbitraryEnemyClasses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<ANG_NonPlayable_Character>> LoadedLevelEnemyClasses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SpawnDelay;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UDataTable* EnemyBucketData;
    
public:
    ANG_EnemyManager(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void UnRegisterEnemy(ANG_NonPlayable_Character* Enemy);
    
    UFUNCTION(BlueprintCallable)
    ANG_NonPlayable_Character* SpawnEnemyUnSafe(const FSpawnEnemyParams& SpawnParams);
    
    UFUNCTION(BlueprintCallable)
    void RegisterEnemy(ANG_NonPlayable_Character* Enemy);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnSpawnerParametersChanged();
    
private:
    UFUNCTION(BlueprintCallable)
    void OnRep_RequestedEnemyClasses();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitSpawns();
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable)
    TSoftClassPtr<ANG_NonPlayable_Character> GetRandomEnemyFromSpawnBuckets(TArray<FName> Buckets, bool CumulativeWeights);
    
    UFUNCTION(BlueprintCallable)
    TSoftClassPtr<ANG_NonPlayable_Character> GetRandomEnemyFromSpawnBucket(TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float> Bucket, float BucketTotalWeight);
    
    UFUNCTION(BlueprintCallable)
    void GetMergedSpawnBucket(TArray<FName> Buckets, TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float>& MergedBucket, float& MergedTotalWeight, bool CumulativeWeights);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static ANG_EnemyManager* Get(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable)
    void BroadcastSpawnsInitialized();
    
    UFUNCTION(BlueprintCallable)
    void AddRequestedArbitraryEnemyClass(TSoftClassPtr<ANG_NonPlayable_Character> SoftClassPtr);
    
};

