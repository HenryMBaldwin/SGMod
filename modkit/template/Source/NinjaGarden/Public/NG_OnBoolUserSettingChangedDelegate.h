#pragma once
#include "CoreMinimal.h"
#include "NG_OnBoolUserSettingChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnBoolUserSettingChanged, bool, IsEnabled);

