#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "NG_OnGetRandomReachablePointFinishedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnGetRandomReachablePointFinished, FVector, RandomLocation, bool, Success);

