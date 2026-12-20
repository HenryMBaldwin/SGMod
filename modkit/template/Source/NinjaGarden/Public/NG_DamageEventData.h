#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_DamageEvent.h"
#include "NG_DamageEventData.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_DamageEventData : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HealthAfterDamage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CurrentMaxHealth;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_DamageEvent DamageEvent;
    
    UNG_DamageEventData();

};

