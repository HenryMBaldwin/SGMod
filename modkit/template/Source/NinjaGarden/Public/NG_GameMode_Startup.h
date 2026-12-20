#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "NG_GameMode_Startup.generated.h"

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_GameMode_Startup : public AGameModeBase {
    GENERATED_BODY()
public:
    ANG_GameMode_Startup(const FObjectInitializer& ObjectInitializer);

};

