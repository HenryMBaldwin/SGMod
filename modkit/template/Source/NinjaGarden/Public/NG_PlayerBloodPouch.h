#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "NG_PlayerBloodPouch.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_PlayerBloodPouch {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName LevelName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector Location;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Blood;
    
    NINJAGARDEN_API FNG_PlayerBloodPouch();
};

