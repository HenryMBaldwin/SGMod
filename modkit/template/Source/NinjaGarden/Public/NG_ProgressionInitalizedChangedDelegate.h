#pragma once
#include "CoreMinimal.h"
#include "NG_ProgressionInitalizedChangedDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_ProgressionInitalizedChanged, ANG_PlayerState*, PlayerState, bool, IsInitialized);

