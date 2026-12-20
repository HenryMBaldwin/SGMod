#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "Components/WidgetComponent.h"
#include "NG_FloatingDamageWidgetComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_FloatingDamageWidgetComponent : public UWidgetComponent {
    GENERATED_BODY()
public:
    UNG_FloatingDamageWidgetComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetDamageText(float Damage, const FGameplayTagContainer& Tags);
    
};

