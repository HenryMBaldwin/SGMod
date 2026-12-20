#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_PlayerLandedEventData.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_PlayerLandedEventData : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LandingVelocity;
    
    UNG_PlayerLandedEventData();

};

