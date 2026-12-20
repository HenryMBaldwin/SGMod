#pragma once
#include "CoreMinimal.h"
#include "NG_RewardsGained.generated.h"

class ANG_Player_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_RewardsGained {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_Player_Character* Player;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> RewardsGained;
    
    NINJAGARDEN_API FNG_RewardsGained();
};

