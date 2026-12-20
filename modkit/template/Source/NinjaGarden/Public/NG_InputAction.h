#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_InputAction.generated.h"

class UInputAction;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_InputAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* InputAction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag InputTag;
    
    NINJAGARDEN_API FNG_InputAction();
};

