#pragma once
#include "CoreMinimal.h"
#include "NG_CheckLineOfSightInstanceData.generated.h"

class AActor;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_CheckLineOfSightInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* Source;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* Target;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Interval;
    
    NINJAGARDEN_API FNG_CheckLineOfSightInstanceData();
};

