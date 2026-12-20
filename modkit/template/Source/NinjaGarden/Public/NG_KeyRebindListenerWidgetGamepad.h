#pragma once
#include "CoreMinimal.h"
#include "InputCoreTypes.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_KeyRebindListenerWidgetGamepad.generated.h"

class UCommonRichTextBlock;
class UNG_CommonButtonBase;
class UNG_KeybindingInputWidget;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_KeyRebindListenerWidgetGamepad : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FKey> ReservedKeys;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonRichTextBlock* Text_Status;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_KeybindingInputWidget* KeyIcon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_CommonButtonBase* Button_Confirm;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_CommonButtonBase* Button_Decline;
    
public:
    UNG_KeyRebindListenerWidgetGamepad();

private:
    UFUNCTION(BlueprintCallable)
    void OnDeclineClicked();
    
    UFUNCTION(BlueprintCallable)
    void OnConfirmClicked();
    
};

