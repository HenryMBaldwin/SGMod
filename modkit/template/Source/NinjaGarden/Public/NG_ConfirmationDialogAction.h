#pragma once
#include "CoreMinimal.h"
#include "ENG_DialogResult.h"
#include "NG_ConfirmationDialogAction.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ConfirmationDialogAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_DialogResult Result;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText OptionalDisplayText;
    
    NINJAGARDEN_API FNG_ConfirmationDialogAction();
};

