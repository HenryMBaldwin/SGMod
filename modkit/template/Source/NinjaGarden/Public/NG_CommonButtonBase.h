#pragma once
#include "CoreMinimal.h"
#include "CommonButtonBase.h"
#include "NG_CommonButtonBase.generated.h"

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_CommonButtonBase : public UCommonButtonBase {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bOverride_ButtonText: 1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText ButtonText;
    
public:
    UNG_CommonButtonBase();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void UpdateButtonText(const FText& InText);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void UpdateButtonStyle();
    
public:
    UFUNCTION(BlueprintCallable)
    void SetButtonText(const FText& InText);
    
};

