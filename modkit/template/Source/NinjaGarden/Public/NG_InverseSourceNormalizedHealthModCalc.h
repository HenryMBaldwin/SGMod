#pragma once
#include "CoreMinimal.h"
#include "GameplayModMagnitudeCalculation.h"
#include "NG_InverseSourceNormalizedHealthModCalc.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_InverseSourceNormalizedHealthModCalc : public UGameplayModMagnitudeCalculation {
    GENERATED_BODY()
public:
    UNG_InverseSourceNormalizedHealthModCalc();

};

