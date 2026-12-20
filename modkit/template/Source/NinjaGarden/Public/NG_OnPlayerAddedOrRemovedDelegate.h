#pragma once
#include "CoreMinimal.h"
#include "NG_OnPlayerAddedOrRemovedDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnPlayerAddedOrRemoved, ANG_PlayerState*, Player);

