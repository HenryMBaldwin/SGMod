#pragma once
#include "CoreMinimal.h"
#include "GameFramework/HUD.h"
#include "NG_DebugHUD.generated.h"

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_DebugHUD : public AHUD {
    GENERATED_BODY()
public:
    ANG_DebugHUD(const FObjectInitializer& ObjectInitializer);

};

