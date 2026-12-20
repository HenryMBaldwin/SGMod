#pragma once
#include "CoreMinimal.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_ReadyUpGate_PlayerReadyDelegateDelegate.generated.h"

class APlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_ReadyUpGate_PlayerReadyDelegate, FNG_ReadyUpGateHandle, Gate, APlayerState*, PlayerState);

