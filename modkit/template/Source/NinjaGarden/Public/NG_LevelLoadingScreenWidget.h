#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "NG_LevelDataStruct.h"
#include "NG_LevelLoadingScreenWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_LevelLoadingScreenWidget : public UUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_LevelDataStruct LevelData;
    
    UNG_LevelLoadingScreenWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnDeactivated();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnActivated();
    
};

