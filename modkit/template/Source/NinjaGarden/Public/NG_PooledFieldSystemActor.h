#pragma once
#include "CoreMinimal.h"
#include "Field/FieldSystemActor.h"
#include "NG_PooledFieldSystemActor.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_PooledFieldSystemActor : public AFieldSystemActor {
    GENERATED_BODY()
public:
    ANG_PooledFieldSystemActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void ManuallyTrigger();
    
};

