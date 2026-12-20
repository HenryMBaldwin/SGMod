#pragma once
#include "CoreMinimal.h"
#include "NG_Target_TargetedByChangedDelegate.generated.h"

class AActor;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_Target_TargetedByChanged, AActor*, OwningActor, AActor*, TargetedBy);

