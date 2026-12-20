#pragma once
#include "CoreMinimal.h"
#include "NG_MovementSpeedOverrides.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_MovementSpeedOverrides {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Speed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Weight;
    
    NINJAGARDEN_API FNG_MovementSpeedOverrides();
};

