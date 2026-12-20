#pragma once
#include "CoreMinimal.h"
#include "NG_OnPlayerStateChangedDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnPlayerStateChanged, ANG_PlayerState*, PlayerState);

