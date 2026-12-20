#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "NG_SpawnBucket.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_SpawnBucket : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float> EnemyWeightMap;
    
    NINJAGARDEN_API FNG_SpawnBucket();
};

