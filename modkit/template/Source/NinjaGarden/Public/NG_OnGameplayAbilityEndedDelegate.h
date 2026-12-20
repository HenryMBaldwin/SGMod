#pragma once
#include "CoreMinimal.h"
#include "NG_OnGameplayAbilityEndedDelegate.generated.h"

class UNG_GameplayAbility;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnGameplayAbilityEnded, UNG_GameplayAbility*, Ability);

