#pragma once
#include "CoreMinimal.h"
#include "NG_GetSummonInfoInstanceData.generated.h"

class ANG_Character;
class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_GetSummonInfoInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NonPlayable_Character* Actor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_Character* Instigator;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DistanceToInstigator;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool InstigatorIsAlive;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TickTime;
    
    FNG_GetSummonInfoInstanceData();
};

