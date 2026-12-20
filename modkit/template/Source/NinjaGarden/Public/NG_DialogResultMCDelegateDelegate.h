#pragma once
#include "CoreMinimal.h"
#include "ENG_DialogResult.h"
#include "NG_DialogResultMCDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_DialogResultMCDelegate, ENG_DialogResult, Result);

