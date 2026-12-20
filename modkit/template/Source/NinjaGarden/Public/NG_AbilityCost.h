#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_AbilityCost.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityCost : public UObject {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bOnlyApplyCostOnHit;
    
public:
    UNG_AbilityCost();

};

