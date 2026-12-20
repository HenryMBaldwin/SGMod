#pragma once
#include "CoreMinimal.h"
#include "NG_OnNPCEventDelegate.generated.h"

class ANG_NonPlayable_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnNPCEvent, ANG_NonPlayable_Character*, NPC);

