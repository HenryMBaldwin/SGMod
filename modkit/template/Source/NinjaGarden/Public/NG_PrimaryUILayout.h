#pragma once
#include "CoreMinimal.h"
#include "CommonUserWidget.h"
#include "GameplayTagContainer.h"
#include "NG_PrimaryUILayout.generated.h"

class UCommonActivatableWidget;
class UCommonActivatableWidgetContainerBase;
class UNG_HUDLayout;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_PrimaryUILayout : public UCommonUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_HUDLayout* HUD;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UCommonActivatableWidgetContainerBase*> Layers;
    
public:
    UNG_PrimaryUILayout();

    UFUNCTION(BlueprintCallable)
    void RemoveAllWidgetsFromLayer(FGameplayTag LayerName);
    
protected:
    UFUNCTION(BlueprintCallable)
    void RegisterLayer(FGameplayTag LayerTag, UCommonActivatableWidgetContainerBase* LayerWidget);
    
public:
    UFUNCTION(BlueprintCallable)
    void FindAndRemoveWidgetFromLayer(UCommonActivatableWidget* ActivatableWidget);
    
};

