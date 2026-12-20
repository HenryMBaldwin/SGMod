#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectExecutionCalculation.h"
#include "NG_BasicHealingCalculation.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_BasicHealingCalculation : public UGameplayEffectExecutionCalculation {
    GENERATED_BODY()
public:
    UNG_BasicHealingCalculation();

};

