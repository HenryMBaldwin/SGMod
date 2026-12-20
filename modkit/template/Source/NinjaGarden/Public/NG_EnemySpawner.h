#pragma once
#include "CoreMinimal.h"
#include "NG_AbilityActor.h"
#include "NG_EnemySpawner.generated.h"

class UNG_EnemySpawnerComponent;

UCLASS(Blueprintable, HideDropdown)
class NINJAGARDEN_API ANG_EnemySpawner : public ANG_AbilityActor {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_EnemySpawnerComponent* SpawnerComponent;
    
public:
    ANG_EnemySpawner(const FObjectInitializer& ObjectInitializer);

};

