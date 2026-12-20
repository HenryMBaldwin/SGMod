#pragma once
#include "CoreMinimal.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_ReadyUpGate_StartedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_ReadyUpGate_StartedDelegate, FNG_ReadyUpGateHandle, Gate);

