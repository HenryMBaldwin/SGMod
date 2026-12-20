#pragma once
#include "CoreMinimal.h"
#include "NG_ReadyUpGateHandle.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ReadyUpGateHandle {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Handle;
    
    NINJAGARDEN_API FNG_ReadyUpGateHandle();
};

