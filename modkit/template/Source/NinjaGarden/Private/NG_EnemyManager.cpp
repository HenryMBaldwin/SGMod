#include "NG_EnemyManager.h"
#include "Net/UnrealNetwork.h"
#include "NG_NonPlayable_Character.h"
#include "UObject/Object.h"

ANG_EnemyManager::ANG_EnemyManager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->Spawner_WaveIntervalMultiplier = 1.00f;
    this->Spawner_WaveValueMultiplier = 1.40f;
    this->Spawner_TotalBloodMultiplier = 1.00f;
    this->SpawnDelay = 0.50f;
    this->EnemyBucketData = NULL;
}

void ANG_EnemyManager::UnRegisterEnemy(ANG_NonPlayable_Character* Enemy) {
}

ANG_NonPlayable_Character* ANG_EnemyManager::SpawnEnemyUnSafe(const FSpawnEnemyParams& SpawnParams) {
    return NULL;
}

void ANG_EnemyManager::RegisterEnemy(ANG_NonPlayable_Character* Enemy) {
}


void ANG_EnemyManager::OnRep_RequestedEnemyClasses() {
}



void ANG_EnemyManager::HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel) {
}

TSoftClassPtr<ANG_NonPlayable_Character> ANG_EnemyManager::GetRandomEnemyFromSpawnBuckets(TArray<FName> Buckets, bool CumulativeWeights) {
    return NULL;
}

TSoftClassPtr<ANG_NonPlayable_Character> ANG_EnemyManager::GetRandomEnemyFromSpawnBucket(TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float> Bucket, float BucketTotalWeight) {
    return NULL;
}

void ANG_EnemyManager::GetMergedSpawnBucket(TArray<FName> Buckets, TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float>& MergedBucket, float& MergedTotalWeight, bool CumulativeWeights) {
}

ANG_EnemyManager* ANG_EnemyManager::Get(const UObject* WorldContextObject) {
    return NULL;
}

void ANG_EnemyManager::BroadcastSpawnsInitialized() {
}

void ANG_EnemyManager::AddRequestedArbitraryEnemyClass(TSoftClassPtr<ANG_NonPlayable_Character> SoftClassPtr) {
}

void ANG_EnemyManager::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_EnemyManager, RequestedArbitraryEnemyClasses);
    DOREPLIFETIME(ANG_EnemyManager, RequestedLevelEnemyClasses);
}


