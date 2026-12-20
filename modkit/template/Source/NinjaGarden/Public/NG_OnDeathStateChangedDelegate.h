#pragma once
#include "CoreMinimal.h"
#include "NG_DeathStateStruct.h"
#include "NG_OnDeathStateChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnDeathStateChanged, FNG_DeathStateStruct, OldState, FNG_DeathStateStruct, NewState);

