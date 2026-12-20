#pragma once
#include "CoreMinimal.h"
#include "NG_OnLoadingScreenVisibilityChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnLoadingScreenVisibilityChanged, bool, Visible);

