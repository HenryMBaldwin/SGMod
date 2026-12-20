#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "NG_AbilitySet_GameplayEffect.generated.h"

class UGameplayEffect;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AbilitySet_GameplayEffect {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayEffect> GameplayEffect;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EffectLevel;
    
    NINJAGARDEN_API FNG_AbilitySet_GameplayEffect();
};

