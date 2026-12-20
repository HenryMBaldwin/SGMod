#pragma once
#include "CoreMinimal.h"
#include "NG_NonPlayable_Character.h"
#include "NG_Enemy_Character.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Enemy_Character : public ANG_NonPlayable_Character {
    GENERATED_BODY()
public:
    ANG_Enemy_Character(const FObjectInitializer& ObjectInitializer);

};

