#pragma once
#include "CoreMinimal.h"
#include "NG_AbilityChangedDelegate.generated.h"

class UNG_GameplayAbility;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_AbilityChanged, UNG_GameplayAbility*, NewAbility);

