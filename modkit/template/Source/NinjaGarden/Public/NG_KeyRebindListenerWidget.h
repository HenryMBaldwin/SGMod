#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_KeyRebindListenerWidget.generated.h"

class UCommonRichTextBlock;
class UNG_CommonButtonBase;
class UNG_KeybindingInputWidget;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_KeyRebindListenerWidget : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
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
    UNG_KeyRebindListenerWidget();

private:
    UFUNCTION(BlueprintCallable)
    void OnDeclineClicked();
    
    UFUNCTION(BlueprintCallable)
    void OnConfirmClicked();
    
};

