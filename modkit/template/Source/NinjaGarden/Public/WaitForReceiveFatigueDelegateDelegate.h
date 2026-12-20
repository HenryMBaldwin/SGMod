#pragma once
#include "CoreMinimal.h"
#include "WaitForReceiveFatigueDelegateDelegate.generated.h"

class AActor;
class UNG_SharedAttributeComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_FourParams(FWaitForReceiveFatigueDelegate, UNG_SharedAttributeComponent*, SharedAttributeComponent, float, OldValue, float, NewValue, AActor*, Instigator);

