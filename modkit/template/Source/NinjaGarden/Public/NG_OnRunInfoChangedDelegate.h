#pragma once
#include "CoreMinimal.h"
#include "NG_RunInfo.h"
#include "NG_OnRunInfoChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnRunInfoChanged, FNG_RunInfo, OldRunInfo, FNG_RunInfo, NewRunInfo);

