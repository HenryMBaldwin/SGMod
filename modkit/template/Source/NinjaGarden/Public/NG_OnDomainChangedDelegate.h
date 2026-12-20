#pragma once
#include "CoreMinimal.h"
#include "ENG_Domain.h"
#include "NG_OnDomainChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnDomainChanged, ENG_Domain, NewDomain);

