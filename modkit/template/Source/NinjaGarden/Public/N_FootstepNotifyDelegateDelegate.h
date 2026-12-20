#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "ENG_FootstepType.h"
#include "N_FootstepNotifyDelegateDelegate.generated.h"

class UPhysicalMaterial;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_FourParams(FN_FootstepNotifyDelegate, FVector, Location, FVector, Normal, ENG_FootstepType, Type, UPhysicalMaterial*, PhysMaterial);

