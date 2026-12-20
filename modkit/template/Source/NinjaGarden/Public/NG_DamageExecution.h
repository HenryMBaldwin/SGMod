#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectExecutionCalculation.h"
#include "NG_DamageExecution.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_DamageExecution : public UGameplayEffectExecutionCalculation {
    GENERATED_BODY()
public:
    UNG_DamageExecution();

};

