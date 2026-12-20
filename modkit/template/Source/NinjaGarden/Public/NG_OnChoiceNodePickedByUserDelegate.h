#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_OnChoiceNodePickedByUserDelegate.generated.h"

class ANG_Player_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FNG_OnChoiceNodePickedByUser, const ANG_Player_Character*, Player, const FGameplayTag, EntryTag, const FGameplayTagContainer, ChoiceTags);

