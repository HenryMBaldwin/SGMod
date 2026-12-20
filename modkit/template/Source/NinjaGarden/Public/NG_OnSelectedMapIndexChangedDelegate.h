#pragma once
#include "CoreMinimal.h"
#include "NG_OnSelectedMapIndexChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnSelectedMapIndexChanged, int32, SelectedIndex);

