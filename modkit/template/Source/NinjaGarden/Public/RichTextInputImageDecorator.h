#pragma once
#include "CoreMinimal.h"
#include "Styling/SlateColor.h"
#include "Fonts/SlateFontInfo.h"
#include "Components/RichTextBlockDecorator.h"
#include "RichTextInputImageDecorator.generated.h"

class UEnhancedInputUserSettings;

UCLASS(Blueprintable)
class NINJAGARDEN_API URichTextInputImageDecorator : public URichTextBlockDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateFontInfo OverrideKeyboardInputFont;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateColor OverrideKeyboardColorAndOpacity;
    
public:
    URichTextInputImageDecorator();

protected:
    UFUNCTION(BlueprintCallable)
    void HandleInputSettingsChanged(UEnhancedInputUserSettings* Settings);
    
};

