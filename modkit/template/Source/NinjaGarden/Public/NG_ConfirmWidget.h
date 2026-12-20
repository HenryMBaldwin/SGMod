#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "OnConfirmedDelegate.h"
#include "NG_ConfirmWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_ConfirmWidget : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnConfirmed OnConfirmed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText CollectionName;
    
    UNG_ConfirmWidget();

    UFUNCTION(BlueprintCallable)
    void SetCollectionName(FText InCollectionName);
    
    UFUNCTION(BlueprintCallable)
    void BroadcastOnConfirmed();
    
};

