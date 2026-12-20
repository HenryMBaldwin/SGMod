#pragma once
#include "CoreMinimal.h"
#include "NG_OnCurseRemovedDelegate.generated.h"

class UNG_CurseAsset;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnCurseRemoved, UNG_CurseAsset*, RemovedCurse);

