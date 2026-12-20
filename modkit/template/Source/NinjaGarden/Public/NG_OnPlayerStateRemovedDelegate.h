#pragma once
#include "CoreMinimal.h"
#include "NG_OnPlayerStateRemovedDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnPlayerStateRemoved, const ANG_PlayerState*, RemovedPlayer, const TArray<ANG_PlayerState*>&, Players);

