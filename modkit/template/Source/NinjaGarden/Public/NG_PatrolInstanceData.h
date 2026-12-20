#pragma once
#include "CoreMinimal.h"
#include "NG_PatrolInstanceData.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_PatrolInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NonPlayable_Character* Actor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Speed;
    
    FNG_PatrolInstanceData();
};

