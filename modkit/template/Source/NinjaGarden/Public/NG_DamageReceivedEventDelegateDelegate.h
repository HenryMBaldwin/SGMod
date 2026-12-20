#pragma once
#include "CoreMinimal.h"
#include "NG_DamageEvent.h"
#include "NG_DamageReceivedEventDelegateDelegate.generated.h"

class AActor;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_DamageReceivedEventDelegate, FNG_DamageEvent, DamageReceived, AActor*, SourceActor);

