#pragma once
#include "CoreMinimal.h"
#include "GameSettingValue.h"
#include "NG_SettingGamepadInput.generated.h"

class UInputAction;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_SettingGamepadInput : public UGameSettingValue {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* InputAction;
    
public:
    UNG_SettingGamepadInput();

    UFUNCTION(BlueprintCallable)
    bool IsHoldingAction() const;
    
};

