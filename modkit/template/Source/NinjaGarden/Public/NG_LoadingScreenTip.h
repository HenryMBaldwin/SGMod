#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_LoadingScreenTip.generated.h"

class UCommonRichTextBlock;
class UCommonTextBlock;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_LoadingScreenTip : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonTextBlock* Text_Title;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonRichTextBlock* RichText_Description;
    
    UNG_LoadingScreenTip();

};

