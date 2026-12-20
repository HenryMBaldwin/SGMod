#pragma once
#include "CoreMinimal.h"
#include "NG_DeathStateStruct.h"
#include "NG_SharedDeathEventDelegate.generated.h"

class AActor;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_SharedDeathEvent, AActor*, OwningActor, FNG_DeathStateStruct, DeathStateStruct);

