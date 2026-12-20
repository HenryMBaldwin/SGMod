#pragma once
#include "CoreMinimal.h"
#include "CommonUserWidget.h"
#include "NG_InputActionWidget.generated.h"

class UInputAction;
class URichTextBlock;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_InputActionWidget : public UCommonUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    URichTextBlock* InputTextBlock;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* InputAction;
    
    UNG_InputActionWidget();

    UFUNCTION(BlueprintCallable)
    void SetOverrideIsHoldAction(bool Override, bool IsHoldAction);
    
    UFUNCTION(BlueprintCallable)
    void SetInputAction(UInputAction* InInputAction);
    
};

