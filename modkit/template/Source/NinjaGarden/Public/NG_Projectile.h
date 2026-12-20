#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_Projectile.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Projectile : public AActor {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    bool IgnoreOwnerNetworkRelevancy;
    
public:
    ANG_Projectile(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

};

