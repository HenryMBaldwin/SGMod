#pragma once
#include "CoreMinimal.h"
#include "CommonActivatableWidget.h"
#include "Engine/EngineBaseTypes.h"
#include "GameplayTagContainer.h"
#include "ENG_WidgetInputMode.h"
#include "NG_CommonActivatableWidget.generated.h"

class UObject;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_CommonActivatableWidget : public UCommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UObject* Instigator;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_WidgetInputMode InputConfig;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMouseCaptureMode GameMouseCaptureMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInHideCursorDuringViewportCapture;
    
public:
    UNG_CommonActivatableWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNativeInitWithTags(FGameplayTagContainer Tags);
    
    UFUNCTION(BlueprintCallable)
    float GetActiveDuration();
    
};

