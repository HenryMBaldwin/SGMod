#pragma once
#include "CoreMinimal.h"
#include "NG_NinjaBoneTracingInfo.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_NinjaBoneTracingInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BrushSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DistanceFromFloorToTrace;
    
    NINJAGARDEN_API FNG_NinjaBoneTracingInfo();
};

