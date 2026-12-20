#pragma once
#include "CoreMinimal.h"
#include "NG_ItemEquippedDelegate.generated.h"

class ANG_PlayerState;
class UNG_ItemAsset;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FNG_ItemEquipped, ANG_PlayerState*, OwningActor, UNG_ItemAsset*, ItemAsset, int32, NewLevel);

