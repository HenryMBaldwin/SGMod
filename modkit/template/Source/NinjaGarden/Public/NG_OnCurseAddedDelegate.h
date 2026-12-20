#pragma once
#include "CoreMinimal.h"
#include "NG_OnCurseAddedDelegate.generated.h"

class UNG_CurseAsset;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnCurseAdded, UNG_CurseAsset*, AddedCurse);

