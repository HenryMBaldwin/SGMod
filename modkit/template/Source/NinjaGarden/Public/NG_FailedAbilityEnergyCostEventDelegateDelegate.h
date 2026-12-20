#pragma once
#include "CoreMinimal.h"
#include "NG_FailedAbilityEnergyCostEventDelegateDelegate.generated.h"

class UNG_GameplayAbility;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_FailedAbilityEnergyCostEventDelegate, const UNG_GameplayAbility*, Ability, float, EnergyCost);

