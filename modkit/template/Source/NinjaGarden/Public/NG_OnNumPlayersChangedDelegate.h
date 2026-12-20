#pragma once
#include "CoreMinimal.h"
#include "NG_OnNumPlayersChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnNumPlayersChanged, int32, NewNumPlayers);

