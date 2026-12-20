#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectExecutionCalculation.h"
#include "NG_BasicDamageExecution.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_BasicDamageExecution : public UGameplayEffectExecutionCalculation {
    GENERATED_BODY()
public:
    UNG_BasicDamageExecution();

};

