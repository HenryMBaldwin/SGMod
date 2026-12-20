#pragma once
#include "CoreMinimal.h"
#include "NG_OnBuffRemovedDelegate.generated.h"

class UGameplayEffect;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnBuffRemoved, const UGameplayEffect*, Effect);

