#pragma once
#include "CoreMinimal.h"
#include "NG_OnPlayerStateReadyDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnPlayerStateReady, ANG_PlayerState*, PlayerState);

