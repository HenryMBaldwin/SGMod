#pragma once
#include "CoreMinimal.h"
#include "Engine/HitResult.h"
#include "NG_CharacterGroundInfo.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_CharacterGroundInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FHitResult GroundHitResult;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GroundDistance;
    
    NINJAGARDEN_API FNG_CharacterGroundInfo();
};

