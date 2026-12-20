#pragma once
#include "CoreMinimal.h"
#include "Subsystems/LocalPlayerSubsystem.h"
#include "Templates/SubclassOf.h"
#include "NG_DialogSubsystem.generated.h"

class UNG_DialogWidget;

UCLASS(Blueprintable, Config=Game)
class NINJAGARDEN_API UNG_DialogSubsystem : public ULocalPlayerSubsystem {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_DialogWidget> ConfirmationDialogClassPtr;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_DialogWidget> ErrorDialogClassPtr;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<UNG_DialogWidget> ConfirmationDialogClass;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<UNG_DialogWidget> ErrorDialogClass;
    
public:
    UNG_DialogSubsystem();

};

