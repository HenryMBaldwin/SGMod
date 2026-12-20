#pragma once
#include "CoreMinimal.h"
#include "NG_RewardData.h"
#include "NG_Rewards.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_Rewards {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_RewardData> Rewards;
    
    NINJAGARDEN_API FNG_Rewards();
};

