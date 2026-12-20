#pragma once
#include "CoreMinimal.h"
#include "Components/WidgetComponent.h"
#include "NG_Target_TargetableUpdateDelegate.h"
#include "NG_TargetComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, HideDropdown, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_TargetComponent : public UWidgetComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_Target_TargetableUpdate OnTargetableUpdate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsTargetable;
    
    UNG_TargetComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void SetTargetable(bool Targetable);
    
};

