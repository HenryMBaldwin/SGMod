#pragma once
#include "CoreMinimal.h"
#include "NG_TimerInstanceData.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_TimerInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Duration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RandomDeviation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ReturnSuccess;
    
    NINJAGARDEN_API FNG_TimerInstanceData();
};

