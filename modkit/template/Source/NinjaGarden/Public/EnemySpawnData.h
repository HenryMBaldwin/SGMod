#pragma once
#include "CoreMinimal.h"
#include "EnemySpawnData.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FEnemySpawnData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NonPlayable_Character* Enemy;
    
    NINJAGARDEN_API FEnemySpawnData();
};

