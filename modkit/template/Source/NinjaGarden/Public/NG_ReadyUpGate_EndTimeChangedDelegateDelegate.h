#pragma once
#include "CoreMinimal.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_ReadyUpGate_EndTimeChangedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_ReadyUpGate_EndTimeChangedDelegate, FNG_ReadyUpGateHandle, Gate, float, NewEndTime);

