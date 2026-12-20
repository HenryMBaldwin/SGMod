#pragma once
#include "CoreMinimal.h"
#include "NG_OnNPCAggroedDelegate.generated.h"

class AActor;
class ANG_NonPlayable_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnNPCAggroed, ANG_NonPlayable_Character*, NPC, const AActor*, Target);

