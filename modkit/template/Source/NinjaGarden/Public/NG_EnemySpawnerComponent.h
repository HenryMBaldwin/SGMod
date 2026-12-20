#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "EnemySpawnData.h"
#include "NG_OnSpawnerClearedDelegate.h"
#include "NG_OnSpawnerDoneDelegate.h"
#include "NG_OnSpawnerSpawnedEnemyDelegate.h"
#include "NG_EnemySpawnerComponent.generated.h"

class ANG_NonPlayable_Character;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_EnemySpawnerComponent : public UActorComponent {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FEnemySpawnData> SpawnedEnemies;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnSpawnerSpawnedEnemy OnEnemySpawnedCallback;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnSpawnerDone OnSpawnDoneCallback;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnSpawnerCleared OnSpawnClearedCallback;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAutoDestroyOwnerWhenCleared;
    
public:
    UNG_EnemySpawnerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetSpawnDone();
    
    UFUNCTION(BlueprintCallable)
    void OnEnemySpawned(ANG_NonPlayable_Character* SpawnedEnemy);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSpawnDone() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCleared() const;
    
};

