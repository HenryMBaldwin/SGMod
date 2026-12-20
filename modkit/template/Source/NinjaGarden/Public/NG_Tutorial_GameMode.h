#pragma once
#include "CoreMinimal.h"
#include "NG_GameMode.h"
#include "NG_Tutorial_GameMode.generated.h"

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_Tutorial_GameMode : public ANG_GameMode {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool FirstTime;
    
    ANG_Tutorial_GameMode(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void ExitTutorial();
    
};

