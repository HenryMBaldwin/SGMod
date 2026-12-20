#pragma once
#include "CoreMinimal.h"
#include "CommonUserWidget.h"
#include "NG_ExpressionsView.generated.h"

class UUserWidget;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_ExpressionsView : public UCommonUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UUserWidget*> Widgets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool NeedsPositioning;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Offset;
    
    UNG_ExpressionsView();

};

