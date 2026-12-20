#pragma once
#include "CoreMinimal.h"
#include "GameplayAbilitySpecHandle.h"
#include "AbilityLeveledUpDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FAbilityLeveledUpDelegate, FGameplayAbilitySpecHandle, Handle, int32, NewLevel);

