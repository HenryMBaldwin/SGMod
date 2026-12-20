#pragma once
#include "CoreMinimal.h"
#include "EnhancedInputComponent.h"
#include "NG_InputComponent.generated.h"

UCLASS(Blueprintable, NonTransient, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_InputComponent : public UEnhancedInputComponent {
    GENERATED_BODY()
public:
    UNG_InputComponent(const FObjectInitializer& ObjectInitializer);

};

