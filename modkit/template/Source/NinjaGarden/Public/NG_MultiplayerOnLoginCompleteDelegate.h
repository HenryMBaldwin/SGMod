#pragma once
#include "CoreMinimal.h"
#include "NG_MultiplayerOnLoginCompleteDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_FourParams(FNG_MultiplayerOnLoginComplete, int32, LocalUserNum, bool, bWasSuccessful, const FString&, UserId, const FString&, Error);

