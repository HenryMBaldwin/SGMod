#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "CapsuleData.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FCapsuleData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName SocketName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FTransform RelativeTransform;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Radius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HalfHeight;
    
    NINJAGARDEN_API FCapsuleData();
};

