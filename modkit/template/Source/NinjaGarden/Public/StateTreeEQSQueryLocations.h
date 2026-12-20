#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "StateTreeEQSQueryLocations.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FStateTreeEQSQueryLocations {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FVector> OutLocations;
    
    FStateTreeEQSQueryLocations();
};

