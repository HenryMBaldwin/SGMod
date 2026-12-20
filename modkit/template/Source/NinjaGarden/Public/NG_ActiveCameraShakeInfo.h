#pragma once
#include "CoreMinimal.h"
#include "NG_ActiveCameraShakeInfo.generated.h"

class UCameraShakeBase;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ActiveCameraShakeInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UCameraShakeBase* ShakeInstance;
    
    NINJAGARDEN_API FNG_ActiveCameraShakeInfo();
};

