#pragma once
#include "CoreMinimal.h"
#include "NG_OnEnableNinjaFluidChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnEnableNinjaFluidChanged, bool, EnableNinjaFluid);

