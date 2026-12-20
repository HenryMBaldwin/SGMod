#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "NG_RunEQSTaskCompletedSignatureDelegate.generated.h"

class AAIController;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FNG_RunEQSTaskCompletedSignature, AAIController*, AIController, bool, Success, const TArray<FVector>&, Locations);

