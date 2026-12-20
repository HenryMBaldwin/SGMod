#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "NG_CommonActivatable_FocusInputShield.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_CommonActivatable_FocusInputShield : public UUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsEnabled;
    
    UNG_CommonActivatable_FocusInputShield();

};

