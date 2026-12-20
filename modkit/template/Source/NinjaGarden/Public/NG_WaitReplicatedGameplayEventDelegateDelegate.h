#pragma once
#include "CoreMinimal.h"
#include "NG_ReplicatedGameplayEventData.h"
#include "NG_WaitReplicatedGameplayEventDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_WaitReplicatedGameplayEventDelegate, FNG_ReplicatedGameplayEventData, Payload);

