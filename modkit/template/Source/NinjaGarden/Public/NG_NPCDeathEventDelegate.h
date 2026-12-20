#pragma once
#include "CoreMinimal.h"
#include "NG_DeathStateStruct.h"
#include "NG_NPCDeathEventDelegate.generated.h"

class ANG_NonPlayable_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_NPCDeathEvent, ANG_NonPlayable_Character*, NPC, FNG_DeathStateStruct, DeathState);

