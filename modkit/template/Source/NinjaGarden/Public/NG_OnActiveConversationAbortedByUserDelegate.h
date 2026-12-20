#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_OnActiveConversationAbortedByUserDelegate.generated.h"

class ANG_Player_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnActiveConversationAbortedByUser, const ANG_Player_Character*, Player, const FGameplayTag, EntryTag);

