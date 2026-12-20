#pragma once
#include "CoreMinimal.h"
#include "NG_OnShowAdvancedNumbersChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnShowAdvancedNumbersChanged, bool, ShowAdvancedNumbers);

