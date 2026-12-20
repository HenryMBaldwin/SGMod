#pragma once
#include "CoreMinimal.h"
#include "NG_GameMode.h"
#include "NG_Hub_GameMode.generated.h"

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_Hub_GameMode : public ANG_GameMode {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ReviveDelay;
    
    ANG_Hub_GameMode(const FObjectInitializer& ObjectInitializer);

};

