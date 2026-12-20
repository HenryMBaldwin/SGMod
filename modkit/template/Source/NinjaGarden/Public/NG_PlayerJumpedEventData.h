#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_PlayerJumpedEventData.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_PlayerJumpedEventData : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LaunchVelocity;
    
    UNG_PlayerJumpedEventData();

};

