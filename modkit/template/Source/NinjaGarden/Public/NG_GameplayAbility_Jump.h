#pragma once
#include "CoreMinimal.h"
#include "NG_GameplayAbility.h"
#include "NG_GameplayAbility_Jump.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_GameplayAbility_Jump : public UNG_GameplayAbility {
    GENERATED_BODY()
public:
    UNG_GameplayAbility_Jump();

protected:
    UFUNCTION(BlueprintCallable)
    void CharacterJumpStop();
    
    UFUNCTION(BlueprintCallable)
    void CharacterJumpStart();
    
};

