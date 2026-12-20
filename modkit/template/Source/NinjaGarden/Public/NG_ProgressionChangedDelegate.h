#pragma once
#include "CoreMinimal.h"
#include "NG_ProgressionChangedDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_ProgressionChanged, ANG_PlayerState*, PlayerState);

