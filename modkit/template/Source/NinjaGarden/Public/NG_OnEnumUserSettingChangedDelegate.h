#pragma once
#include "CoreMinimal.h"
#include "NG_OnEnumUserSettingChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnEnumUserSettingChanged, uint8, NewValue);

