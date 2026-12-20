#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_ConfirmationDialogAction.h"
#include "NG_DialogDescriptor.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_DialogDescriptor : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Header;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Body;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_ConfirmationDialogAction> ButtonActions;
    
    UNG_DialogDescriptor();

};

