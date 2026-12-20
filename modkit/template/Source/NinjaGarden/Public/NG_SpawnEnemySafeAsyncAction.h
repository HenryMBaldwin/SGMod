#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Engine/CancellableAsyncAction.h"
#include "ENG_TeamId.h"
#include "NG_RewardDefinition.h"
#include "OnEnemySpawnedDelegate.h"
#include "SpawnEnemyParams.h"
#include "NG_SpawnEnemySafeAsyncAction.generated.h"

class AActor;
class ANG_NonPlayable_Character;
class APawn;
class UMaterial;
class UNG_EnemySpawnerComponent;
class UNG_SpawnEnemySafeAsyncAction;
class UObject;
class UStateTree;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_SpawnEnemySafeAsyncAction : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnEnemySpawned Success;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnEnemySpawned DidNotSpawn;
    
public:
    UNG_SpawnEnemySafeAsyncAction();

private:
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static UNG_SpawnEnemySafeAsyncAction* SpawnEnemySafeWithParams(const UObject* WorldContext, FSpawnEnemyParams InSpawnParams);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static UNG_SpawnEnemySafeAsyncAction* SpawnEnemySafe(const UObject* WorldContext, TSoftClassPtr<ANG_NonPlayable_Character> Class, FTransform SpawnTransform, TArray<FNG_RewardDefinition> Rewards, bool bOverrideRewards, bool bAutoInit, bool bStartInCombat, float BloodValue, float Lifetime, ENG_TeamId TeamID, UStateTree* SpawnStateTree, UMaterial* MaterialOverride, AActor* Owner, APawn* Instigator, UNG_EnemySpawnerComponent* FromSpawner);
    
    UFUNCTION(BlueprintCallable)
    void SpawnCallback(ANG_NonPlayable_Character* SpawnedEnemy);
    
};

