#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectExecutionCalculation.h"
#include "NG_HealingCalculation.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_HealingCalculation : public UGameplayEffectExecutionCalculation {
    GENERATED_BODY()
public:
    UNG_HealingCalculation();

};

