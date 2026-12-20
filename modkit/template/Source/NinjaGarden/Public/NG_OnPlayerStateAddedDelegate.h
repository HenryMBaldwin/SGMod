#pragma once
#include "CoreMinimal.h"
#include "NG_OnPlayerStateAddedDelegate.generated.h"

class ANG_PlayerState;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnPlayerStateAdded, const ANG_PlayerState*, AddedPlayer, const TArray<ANG_PlayerState*>&, Players);

