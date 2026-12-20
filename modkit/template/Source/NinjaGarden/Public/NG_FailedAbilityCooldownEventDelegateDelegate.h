#pragma once
#include "CoreMinimal.h"
#include "NG_FailedAbilityCooldownEventDelegateDelegate.generated.h"

class UNG_GameplayAbility;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_FailedAbilityCooldownEventDelegate, const UNG_GameplayAbility*, Ability);

