#pragma once
#include "CoreMinimal.h"
#include "NG_OnAwarenessChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnAwarenessChanged, int32, NewLevel);

