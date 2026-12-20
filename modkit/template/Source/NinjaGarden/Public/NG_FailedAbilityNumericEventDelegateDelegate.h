#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_FailedAbilityNumericEventDelegateDelegate.generated.h"

class UNG_GameplayAbility;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_FailedAbilityNumericEventDelegate, FGameplayTag, AbilityTag, const UNG_GameplayAbility*, Ability);

