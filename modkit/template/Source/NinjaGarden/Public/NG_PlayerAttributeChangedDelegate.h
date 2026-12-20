#pragma once
#include "CoreMinimal.h"
#include "NG_PlayerAttributeChangedDelegate.generated.h"

class AActor;
class UNG_PlayerAttributeComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_FourParams(FNG_PlayerAttributeChanged, UNG_PlayerAttributeComponent*, AttributeComponent, float, OldValue, float, NewValue, AActor*, Instigator);

