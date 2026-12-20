#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_Event_Base.generated.h"

class ANG_PortalSpawner;

UCLASS(Abstract, Blueprintable)
class NINJAGARDEN_API ANG_Event_Base : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_PortalSpawner* PortalSpawner;
    
    ANG_Event_Base(const FObjectInitializer& ObjectInitializer);

};

