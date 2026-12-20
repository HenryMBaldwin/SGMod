#pragma once
#include "CoreMinimal.h"
#include "NG_DamageEvent.h"
#include "NG_DamageDealtEventDelegateDelegate.generated.h"

class ANG_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_DamageDealtEventDelegate, FNG_DamageEvent, DamageDealt, ANG_Character*, TargetCharacter);

