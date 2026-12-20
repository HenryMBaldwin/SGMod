#pragma once
#include "CoreMinimal.h"
#include "OnEventSpawnedDelegate.generated.h"

class AActor;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FOnEventSpawned, AActor*, Event);

