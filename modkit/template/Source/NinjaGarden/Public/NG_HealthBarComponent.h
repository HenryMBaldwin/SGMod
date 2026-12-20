#pragma once
#include "CoreMinimal.h"
#include "Components/WidgetComponent.h"
#include "NG_DamageEvent.h"
#include "NG_HealthBarComponent.generated.h"

class AActor;
class UNG_HealthBarWidget;

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_HealthBarComponent : public UWidgetComponent {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_HealthBarWidget* HealthBarWidget;
    
public:
    UNG_HealthBarComponent(const FObjectInitializer& ObjectInitializer);

private:
    UFUNCTION(BlueprintCallable)
    void TryInitHealthBar();
    
public:
    UFUNCTION(BlueprintCallable)
    void SetForceShow(bool InForceShow);
    
    UFUNCTION(BlueprintCallable)
    void OnOwnerTargetedByChanged(AActor* Owner, AActor* TargetedBy);
    
    UFUNCTION(BlueprintCallable)
    void HandlePlayerDamageReceived(FNG_DamageEvent& Damage);
    
};

