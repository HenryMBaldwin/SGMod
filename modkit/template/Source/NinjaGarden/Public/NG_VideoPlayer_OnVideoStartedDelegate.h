#pragma once
#include "CoreMinimal.h"
#include "NG_VideoPlayer_OnVideoStartedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_VideoPlayer_OnVideoStarted, float, VideoDuration);

