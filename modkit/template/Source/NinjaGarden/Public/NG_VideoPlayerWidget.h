#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_VideoPlayerWidget.generated.h"

class UImage;

UCLASS(Blueprintable, EditInlineNew, HideDropdown)
class NINJAGARDEN_API UNG_VideoPlayerWidget : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UImage* VideoImage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGateHandle ReadyUpGate;
    
    UNG_VideoPlayerWidget();

};

