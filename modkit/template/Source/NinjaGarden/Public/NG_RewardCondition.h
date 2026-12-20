#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_RewardCondition.generated.h"

class ANG_Player_Character;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_RewardCondition : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsEnabled;
    
    UNG_RewardCondition();

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsFulfilledBy(ANG_Player_Character* Player);
    
};

