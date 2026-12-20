#pragma once
#include "CoreMinimal.h"
#include "Engine/HitResult.h"
#include "NG_HitboxOverlapEventDelegateDelegate.generated.h"

class ANG_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FNG_HitboxOverlapEventDelegate, ANG_Character*, HitCharacter, const FHitResult&, HitResult, bool, bFromSweep);

