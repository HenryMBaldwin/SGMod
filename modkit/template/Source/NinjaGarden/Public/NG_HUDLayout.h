#pragma once
#include "CoreMinimal.h"
#include "CommonUserWidget.h"
#include "NG_HUDLayout.generated.h"

class UNG_RewardWrapper;
class UObject;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_HUDLayout : public UCommonUserWidget {
    GENERATED_BODY()
public:
    UNG_HUDLayout();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void UpdateInteractionTimer(float InteractionDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void StopInteractionTimer();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void StartInteractionTimer(float InteractionDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShowReward(const UNG_RewardWrapper* Reward);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShowOnScreenMessage(const FText& Message);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShowInteractionPrompt(float InteractionDuration, const FText& Text, const FText& Description, const UObject* OptionalObject1, const UObject* OptionalObject2, int32 Level);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void HideInteractionPrompt();
    
};

