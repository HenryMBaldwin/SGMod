#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_NavigationInvokerActor.generated.h"

class UNavigationInvokerComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_NavigationInvokerActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNavigationInvokerComponent* NavInvokerComponent;
    
    ANG_NavigationInvokerActor(const FObjectInitializer& ObjectInitializer);

};

