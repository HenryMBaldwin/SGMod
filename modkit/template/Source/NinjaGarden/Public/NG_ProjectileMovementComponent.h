#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "GameFramework/ProjectileMovementComponent.h"
#include "NG_ProjectileMovementComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_ProjectileMovementComponent : public UProjectileMovementComponent {
    GENERATED_BODY()
public:
    UNG_ProjectileMovementComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void AddPendingForce(FVector Force);
    
};

