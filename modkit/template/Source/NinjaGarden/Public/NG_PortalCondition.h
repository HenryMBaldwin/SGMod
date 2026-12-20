#pragma once
#include "CoreMinimal.h"
#include "NG_Condition.h"
#include "NG_PortalCondition.generated.h"

class ANG_PortalSpawner;

UCLASS(Abstract, Blueprintable, EditInlineNew, Within=NG_PortalSpawner)
class NINJAGARDEN_API UNG_PortalCondition : public UNG_Condition {
    GENERATED_BODY()
public:
    UNG_PortalCondition();

protected:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_PortalSpawner* GetPortalSpawner() const;
    
};

