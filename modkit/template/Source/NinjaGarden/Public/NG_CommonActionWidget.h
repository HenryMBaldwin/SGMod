#pragma once
#include "CoreMinimal.h"
#include "CommonActionWidget.h"
#include "Styling/SlateColor.h"
#include "Fonts/SlateFontInfo.h"
#include "NG_CommonActionWidget.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_CommonActionWidget : public UCommonActionWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ForceHide;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool OverrideDefaultKeyboardInputFont;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateFontInfo OverrideKeyboardInputFont;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateColor OverrideKeyboardFontColorAndOpacity;
    
    UNG_CommonActionWidget();

    UFUNCTION(BlueprintCallable)
    void HandleControlMappingsRebuilt();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FSlateFontInfo GetKeyboardInputFont() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FSlateColor GetKeyboardFontColorAndOpacity() const;
    
};

