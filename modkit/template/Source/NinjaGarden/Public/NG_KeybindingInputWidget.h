#pragma once
#include "CoreMinimal.h"
#include "CommonInputTypeEnum.h"
#include "InputCoreTypes.h"
#include "Types/SlateVector2.h"
#include "NG_CommonActionWidget.h"
#include "NG_KeybindingInputWidget.generated.h"

class UInputAction;
class UInputMappingContext;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_KeybindingInputWidget : public UNG_CommonActionWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputMappingContext* InputMappingContext;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ECommonInputType InputType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FDeprecateSlateVector2D ImageSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FKey CurrentKey;
    
    UNG_KeybindingInputWidget();

    UFUNCTION(BlueprintCallable)
    void SetKey(const FKey& InKey, UInputAction* InAction);
    
};

