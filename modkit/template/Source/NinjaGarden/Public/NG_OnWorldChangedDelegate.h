#pragma once
#include "CoreMinimal.h"
#include "NG_OnWorldChangedDelegate.generated.h"

class UWorld;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnWorldChanged, UWorld*, OldWorld, UWorld*, NewWorld);

