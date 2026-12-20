#pragma once
#include "CoreMinimal.h"
#include "NG_SharedAttributeChangedDelegate.generated.h"

class AActor;
class UNG_SharedAttributeComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_FourParams(FNG_SharedAttributeChanged, UNG_SharedAttributeComponent*, SharedAttributeComponent, float, OldValue, float, NewValue, AActor*, Instigator);

