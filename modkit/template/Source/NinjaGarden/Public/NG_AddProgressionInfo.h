#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_AddProgressionInfo.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AddProgressionInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag Tag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Count;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Limit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool WriteSave;
    
    NINJAGARDEN_API FNG_AddProgressionInfo();
};

