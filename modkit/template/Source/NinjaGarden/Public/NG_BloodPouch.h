#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_BloodPouch.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_BloodPouch : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    int32 Blood;
    
    ANG_BloodPouch(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

};

