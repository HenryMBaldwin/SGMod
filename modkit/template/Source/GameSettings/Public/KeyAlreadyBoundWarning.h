#pragma once
#include "CoreMinimal.h"
#include "GameSettingPressAnyKey.h"
#include "KeyAlreadyBoundWarning.generated.h"

class UTextBlock;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UKeyAlreadyBoundWarning : public UGameSettingPressAnyKey {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UTextBlock* WarningText;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UTextBlock* CancelText;
    
public:
    UKeyAlreadyBoundWarning();

};

