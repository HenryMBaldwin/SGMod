#pragma once
#include "CoreMinimal.h"
#include "Components/WidgetComponent.h"
#include "NG_PlayerNameComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_PlayerNameComponent : public UWidgetComponent {
    GENERATED_BODY()
public:
    UNG_PlayerNameComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void HandleEnablePlayerNamesChanged(bool ShowPlayerNames);
    
};

