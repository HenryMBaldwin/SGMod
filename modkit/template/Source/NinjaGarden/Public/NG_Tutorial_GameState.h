#pragma once
#include "CoreMinimal.h"
#include "NG_GameState.h"
#include "NG_Tutorial_GameState.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Tutorial_GameState : public ANG_GameState {
    GENERATED_BODY()
public:
    ANG_Tutorial_GameState(const FObjectInitializer& ObjectInitializer);

};

