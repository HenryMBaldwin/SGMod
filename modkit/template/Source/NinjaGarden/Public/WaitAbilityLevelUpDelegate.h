#pragma once
#include "CoreMinimal.h"
#include "WaitAbilityLevelUpDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FWaitAbilityLevelUp, int32, NewLevel);

