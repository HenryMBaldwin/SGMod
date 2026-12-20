#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameSession.h"
#include "NG_GameSession.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_GameSession : public AGameSession {
    GENERATED_BODY()
public:
    ANG_GameSession(const FObjectInitializer& ObjectInitializer);

};

