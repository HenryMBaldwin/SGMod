#pragma once
#include "CoreMinimal.h"
#include "Components/StateTreeComponent.h"
#include "StateTreeTypes.h"
#include "StateTreeReference.h"
#include "NG_StateTreeComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_StateTreeComponent : public UStateTreeComponent {
    GENERATED_BODY()
public:
    UNG_StateTreeComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    EStateTreeRunStatus SetStateTreeRef(FStateTreeReference NewStateTree, bool bStartAutomatically);
    
};

