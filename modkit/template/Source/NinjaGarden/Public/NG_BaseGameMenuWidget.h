#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_BaseGameMenuWidget.generated.h"

class UCommonActivatableWidget;
class UInputAction;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_BaseGameMenuWidget : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<UCommonActivatableWidget> EscapeMenuClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* EscapeInputAction;
    
    UNG_BaseGameMenuWidget();

};

