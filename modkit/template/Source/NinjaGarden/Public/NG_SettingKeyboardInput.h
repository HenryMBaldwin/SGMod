#pragma once
#include "CoreMinimal.h"
#include "GameSettingValue.h"
#include "NG_SettingKeyboardInput.generated.h"

class UInputAction;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_SettingKeyboardInput : public UGameSettingValue {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* InputAction;
    
public:
    UNG_SettingKeyboardInput();

    UFUNCTION(BlueprintCallable)
    bool IsHoldingAction() const;
    
};

