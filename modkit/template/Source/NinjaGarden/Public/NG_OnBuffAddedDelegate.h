#pragma once
#include "CoreMinimal.h"
#include "NG_OnBuffAddedDelegate.generated.h"

class UGameplayEffect;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnBuffAdded, const UGameplayEffect*, Effect);

