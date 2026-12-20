#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "NG_AbilityTask_RunEQSQuery_ResultDelegate.generated.h"

class AActor;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_AbilityTask_RunEQSQuery_Result, const TArray<FVector>&, Locations, const TArray<AActor*>&, Actors);

