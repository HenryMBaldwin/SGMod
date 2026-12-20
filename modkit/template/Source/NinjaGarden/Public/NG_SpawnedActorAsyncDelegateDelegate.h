#pragma once
#include "CoreMinimal.h"
#include "NG_SpawnedActorAsyncDelegateDelegate.generated.h"

class AActor;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_SpawnedActorAsyncDelegate, AActor*, Actor);

